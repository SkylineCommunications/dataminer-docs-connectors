---
uid: Connector_help_VIVO_Telefonica_Brazil_OpenSearch_Calicux_Aggregator_Technical
description: "Configure the Calicux Aggregator in DataMiner, route OpenSearch results to it, and verify service, error, channel, and topology data."
---

# VIVO Telefonica Brazil OpenSearch Calicux Aggregator

## About

The **VIVO Telefonica Brazil OpenSearch Calicux Aggregator** receives Calicux OpenSearch query results through DataMiner InterApp messaging. It uses each query name to route the response to the appropriate DataMiner table.

Minimum DataMiner version: **10.4.0/10.4.1**.

## Configuration

### Connections

This connector uses a virtual connection. No IP address, port, bus address, or OpenSearch credentials are required on the aggregator element. Configure the OpenSearch endpoint, authentication, and query schedule in the upstream application.

### Initialization

1. Create a DataMiner element using this connector.
1. If you need topology data, open the **Configuration** page and set **Configured Topology** to the topology you want to monitor.
1. Set up the upstream sender to dispatch the supported queries to the aggregator element.
1. Run a query with known results from the sender.
1. On the **InterApps** page, verify that the result appears in the **Query** table with the expected query name and reaches the *Processed* status.
1. Open the corresponding destination table and verify that it contains the expected rows.

### InterApp Message

Send a `QueryResultMessage` to parameter `9000000` of the aggregator element. Set `QueryName` to a supported query name and `ResponseBody` to the raw OpenSearch JSON response. If supplied, `EndpointUrl`, `QueryIndex`, and `DispatchInfo` are displayed in the **Query** table for reference.

Use the named bucket aggregation for the data you want to populate:

| Query Name | Bucket Aggregation |
|------------|--------------------|
| `Service - Plays`, `Service - Errors` | `services` |
| `Error Code - Live` | `error_codes` |
| `Error Events - Live` | `event_types` |
| `Channel - Plays`, `Channel - Errors`, `Channel - Operation`, `Channel - Metrics` | `channels` |
| `Topology N - Plays`, `Topology N - Errors`, `Topology N - Operation`, `Topology N - Metrics` | `topology_N`, where `N` is the configured topology number |

Channel and topology metrics queries also accept `Metric` in place of `Metrics`. Send the expected bucket and metric subaggregations, not just a list of search hits.

## How to Use

### Configuration Page

Use **Configured Topology** to select *Topology 1* through *Topology 5*. The default, *Not Configured*, hides all five [topology pages](#topology-pages) without preventing service, error, or channel processing. Only results for the selected topology are processed. If you change the selection, send new results for that topology; previously skipped results are not retried.

### Services Page

This page contains two tables:

- **Service Plays**: Review playback by player session name, including unique user, device, and session counts and playtime.
- **Service Errors**: Compare affected users, titles, and counts for specific error codes by error type.

### Errors Page

This page contains two tables:

- **Error Code**: Investigate live playback errors by code, including affected users, titles, and channels.
- **Error Events - Live**: Compare affected users and titles by live error event type.

### Channels Page

This page contains four tables:

- **Channel Plays**: Compare user, device, and session counts by channel.
- **Channel Errors**: Compare counts for supported playback error codes by channel.
- **Channel Operation**: Review events such as signal loss, signal recovery, and channel changes.
- **Channel Metrics**: Review quality indicators such as join time, delay, and packet loss.

### Topology Pages

The selected **Topology 1** through **Topology 5** page shows four tables. The exact columns depend on the selected topology.

- **Plays**: Compare playback activity across the topology groups.
- **Errors**: Compare counts for supported error codes.
- **Operation**: Review events such as signal loss, signal recovery, and channel changes.
- **Metrics**: Review quality indicators such as packet loss and join time.

**Auto Delete Topology N Rows** controls retention for all four tables on that topology page. The default is *24 hours*, based on each row's **Last Update** time.

On the **Topology 3**, **Topology 4**, **Topology 5** page, you can also remove individual rows with the **Delete** option.

### InterApps Page

Use the **Query** table to inspect inbound query names, response bodies, reception times, and processing status. The connector checks for new results every 30 seconds.

- *Received*: The result is waiting to be processed.
- *Processed*: The matching handler finished. This does not guarantee that the response contained usable buckets or that table rows changed.
- *Failed*: The response could not be parsed, no handler matched the query name, or processing raised an error.
- *Skipped*: The result was for a supported topology other than the one selected.

**Auto Delete Query Messages** defaults to *1 hour*, based on reception time. **Clear All Rows** removes all entries from the **Query** table, including any pending results. It does not clear the destination tables.

### Data Updates and Retention

A response adds or updates rows for the buckets it contains. It does not remove rows for buckets missing from that response. Use **Last Update** to distinguish recently refreshed rows from older data.

Automatic cleanup checks the Query and topology tables once an hour, so a row may remain visible after its retention threshold has passed. This cleanup does not apply to tables on the **Services**, **Errors**, and **Channels** pages.

### Troubleshooting

- **No row appears in the Query table**: Check that the sender targets the correct DataMiner element and receiver parameter and uses the expected InterApp message type.
- **The result is *Failed***: Check the **Query Name**, verify that the **Query Response Body** contains valid OpenSearch JSON, and inspect the element log for processing errors.
- **The result is *Processed* but the destination table has not changed**: Verify that the response contains non-empty buckets for the expected aggregation and that the subaggregations match the intended metrics.
- **The result is *Skipped***: Check **Configured Topology**, then resend results for the selected topology.
