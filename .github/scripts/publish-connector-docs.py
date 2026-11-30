import os
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory


def changed_files(base_sha):
    if not re.fullmatch(r"[a-fA-F0-9]{40}", base_sha):
        raise SystemExit("Enter a full commit SHA for base_sha.")
    subprocess.run(["git", "merge-base", "--is-ancestor", base_sha, "HEAD"], check=True)
    paths = subprocess.check_output(
        ["git", "diff", "--no-renames", "--name-only", "-z", base_sha, "HEAD", "--",
         "connector/doc", "connector/images"]
    )
    for raw_path in paths.split(b"\0"):
        if not raw_path:
            continue
        path = Path(raw_path.decode("utf-8"))
        if len(path.parts) != 3 or path.is_symlink():
            raise SystemExit(f"Unsupported publish path: {path}")
        if path.parts[1] == "images":
            yield "images", path
        elif path.suffix == ".md":
            yield "docs", path


def publish():
    environment = os.environ["TARGET_ENVIRONMENT"]
    account = os.environ["STORAGE_ACCOUNT"]
    if environment not in {"dev", "qa"} or not re.fullmatch(
        rf"stcatalogapi{environment}weu[a-z0-9]+", account
    ):
        raise SystemExit("Storage account does not match the selected Catalog environment.")

    def blob(operation, container, name, *options):
        return subprocess.check_output(
            ["az", "storage", "blob", operation, "--account-name", account, "--auth-mode", "login",
             "--container-name", container, "--name", name, "--only-show-errors", *options],
            text=True,
        ).strip()

    changes = list(changed_files(os.environ["BASE_SHA"]))
    if not changes:
        raise SystemExit("No connector docs or images changed between base_sha and HEAD.")
    image_url = f"https://api-{environment}.dataminer.services/api/public-catalog/v2-0/catalogs/images/"
    with TemporaryDirectory() as temporary:
        for container, path in changes:
            if not path.is_file():
                continue
            upload_path = path
            options = []
            if container == "docs":
                source = path.read_text(encoding="utf-8")
                source = re.sub(
                    r"xref:Connector_help_([^)]*)\)",
                    r"https://docs.dataminer.services/connector/doc/\1.html)",
                    source,
                )
                upload_path = Path(temporary) / path.name
                upload_path.write_text(source.replace("~/connector/images/", image_url), encoding="utf-8")
                options = ["--content-type", "text/plain"]
            blob("upload", container, path.name, "--file", str(upload_path), "--overwrite", "true",
                 "--output", "none", *options)
            print(f"Uploaded {container}/{path.name}")

    for container, path in changes:
        if not path.exists() and blob("exists", container, path.name, "--query", "exists",
                                      "--output", "tsv") == "true":
            blob("delete", container, path.name, "--output", "none")
            print(f"Deleted {container}/{path.name}")


if __name__ == "__main__":
    publish()
