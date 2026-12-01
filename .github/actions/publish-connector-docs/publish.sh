#!/usr/bin/env bash
set -euo pipefail

fail() { echo "$*" >&2; exit 1; }

case "$TARGET_ENVIRONMENT" in
  dev|qa) api_host="api-${TARGET_ENVIRONMENT}.dataminer.services" ;;
  prod) api_host="api.dataminer.services" ;;
  *) fail "Unsupported Catalog environment: $TARGET_ENVIRONMENT" ;;
esac
[[ "$STORAGE_ACCOUNT" =~ ^stcatalogapi${TARGET_ENVIRONMENT}weu[a-z0-9]+$ ]] ||
  fail "Storage account does not match the selected Catalog environment."

blob() {
  local operation=$1 container=$2 name=$3
  shift 3
  az storage blob "$operation" --account-name "$STORAGE_ACCOUNT" --auth-mode login \
    --container-name "$container" --name "$name" --only-show-errors "$@"
}

temp=$(mktemp -d)
smoke_doc=''
smoke_image=''
cleanup() {
  local status=$?
  if [[ -n "$smoke_doc" ]]; then blob delete docs "$smoke_doc" --output none || status=1; fi
  if [[ -n "$smoke_image" ]]; then blob delete images "$smoke_image" --output none || status=1; fi
  rm -r -- "$temp" || status=1
  exit "$status"
}
trap cleanup EXIT

upload() {
  local container=$1 name=$2 file=$3 overwrite=$4
  local -a options=()
  if [[ "$container" == docs ]]; then
    sed -E \
      -e 's|xref:Connector_help_([^)]*)\)|https://docs.dataminer.services/connector/doc/\1.html)|g' \
      -e "s|~/connector/images/|https://${api_host}/api/public-catalog/v2-0/catalogs/images/|g" \
      "$file" > "$temp/rendered.md"
    file="$temp/rendered.md"
    options=(--content-type text/plain)
  fi
  blob upload "$container" "$name" --file "$file" --overwrite "$overwrite" --output none "${options[@]}"
  printf 'Uploaded %s/%s\n' "$container" "$name"
}

if [[ "$TARGET_ENVIRONMENT" == prod ]]; then
  [[ -z "$BASE_SHA" ]] || fail "Prod only supports a smoke test; leave base_sha blank."
  prefix="_publish-smoke/${GITHUB_RUN_ID:?}/${GITHUB_RUN_ATTEMPT:?}"
  printf '![Smoke](~/connector/images/%s/image.png)\n' "$prefix" > "$temp/doc.md"
  printf '%s' 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+aOSsAAAAASUVORK5CYII=' \
    | base64 --decode > "$temp/image.png"
  upload images "$prefix/image.png" "$temp/image.png" false
  smoke_image="$prefix/image.png"
  upload docs "$prefix/doc.md" "$temp/doc.md" false
  smoke_doc="$prefix/doc.md"
  blob download docs "$smoke_doc" --file "$temp/download.md" --output none
  blob download images "$smoke_image" --file "$temp/download.png" --output none
  cmp "$temp/rendered.md" "$temp/download.md"
  cmp "$temp/image.png" "$temp/download.png"
  echo "Prod smoke test verified both uploads."
  exit 0
fi

[[ "$BASE_SHA" =~ ^[a-fA-F0-9]{40}$ ]] || fail "Enter a full commit SHA for base_sha."
git merge-base --is-ancestor "$BASE_SHA" HEAD || fail "base_sha must be an ancestor of HEAD."
git diff --no-renames --name-only -z "$BASE_SHA" HEAD -- connector/doc connector/images > "$temp/changes"
declare -a paths=() containers=()
while IFS= read -r -d '' path; do
  case "$path" in
    connector/doc/*.md) container=docs ;;
    connector/images/*) container=images ;;
    *) continue ;;
  esac
  name=${path##*/}
  [[ "$path" == "connector/doc/$name" || "$path" == "connector/images/$name" ]] ||
    fail "Unsupported publish path: $path"
  [[ ! -L "$path" ]] || fail "Unsupported publish path: $path"
  paths+=("$path")
  containers+=("$container")
done < "$temp/changes"
(( ${#paths[@]} > 0 )) || fail "No connector docs or images changed between base_sha and HEAD."

for i in "${!paths[@]}"; do
  path=${paths[i]}
  if [[ -f "$path" ]]; then upload "${containers[i]}" "${path##*/}" "$path" true; fi
done
for i in "${!paths[@]}"; do
  path=${paths[i]}
  container=${containers[i]}
  name=${path##*/}
  if [[ ! -e "$path" ]]; then
    exists=$(blob exists "$container" "$name" --query exists --output tsv)
    if [[ "$exists" == true ]]; then
      blob delete "$container" "$name" --output none
      printf 'Deleted %s/%s\n' "$container" "$name"
    fi
  fi
done
