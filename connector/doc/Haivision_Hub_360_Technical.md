---
uid: Connector_help_Haivision_Hub_360_Technical
description: "Configure the Haivision Hub 360 connector with an API token, and monitor appliances, connections, streams, telemetry, and the Hub 360 Activity Feed."
---

# Haivision Hub 360

## About

Haivision Hub 360 is a cloud platform used to manage and monitor Haivision video contribution appliances, such as Makito encoders and decoders, StreamHub receivers, and MoJoPro field units, as well as the SRT and SST connections between them.

This connector monitors the appliances of one Hub 360 membership, with their nodes, connections, streams, and telemetry, and the Hub 360 Activity Feed of that membership. It retrieves its data from the Hub 360 REST API (version 3) and from the Hub 360 telemetry WebSocket. Optional production controls allow authorized users to manage connections and appliances.

## Configuration

### Connections

#### Virtual Connection

This connector uses a virtual connection and does not require any input during element creation.

### Initialization

A new element starts with the default Hub 360 Base URL, `https://hub360.haivision.com/devices/external/v1`, and without credentials. As long as no credentials are configured, the **Element Status** and **API Communication Status** on the **General** page show *Not Configured*, and the connector does not send any requests.

To configure the element:

1. In Hub 360, create an API token and copy its tenant ID, client ID, and client secret.

1. In DataMiner Cube, open the **Element Configuration** page of the element.

1. In the **Connection** section, check the **Hub 360 Base URL**, and change it if your tenant uses a different URL.

   An absolute `https://` URL is required. The **Web Interface Host** is derived from this URL.

1. In the **Credentials** section, enter the **Tenant ID**, **Client ID**, and **Client Secret** of the API token.

   The connector will request an Azure access token with the client credentials, exchange it for a Haivision Authentication Token, and retrieve the membership path of the API token. The result will be shown in the **Authentication** section of the **General** page.

1. Optionally, adjust the settings in the **Discovery and Polling**, **Alarm Behavior**, **Feature Security**, and **WebSocket** sections (see [Adjusting Discovery and Polling](#adjusting-discovery-and-polling)).

The tokens are refreshed automatically 5 minutes before they expire, and again when the API reports that a token is no longer valid. To discard the current tokens and authenticate again immediately, click the **Reauthenticate** button in the **Connection** section.

### Web Interface

The **Web Interface** page shows the Hub 360 web interface of the **Web Interface Host** that is derived from the Hub 360 Base URL.

The web interface is only accessible when the client machine has network access to the product.

## How to Use

### Communication Method

The connector sends HTTPS requests to the Microsoft Entra ID (Azure) login endpoint and to the Hub 360 REST API, and it receives telemetry over a Hub 360 telemetry WebSocket. Because the element uses a virtual connection and the communication is handled in the connector code, **no data traffic is visible in the Stream Viewer**. To inspect the communication, use the Communication Log instead (see [Troubleshooting the Communication](#troubleshooting-the-communication)).

The connector polls the following data:

- Every **API Health Check Interval** (default: 30 seconds): the API health check and the token refresh check.

- Every **Inventory Poll Interval** (default: 60 seconds): the groups, appliances, connections, pairing codes, and Activity Feed.

- Every **Details Poll Interval** (default: 60 seconds): the appliance details, i.e., the nodes and the stream status. This requires one request per appliance.

- Every **Telemetry Poll Interval** (default: 10 seconds): the REST telemetry of the online appliances, when the WebSocket telemetry does not cover them. This requires one request per online appliance.

### Monitoring the Integration Health

On the **General** page, you can check whether the integration itself is working correctly:

- The **Element Status** combines the API communication, telemetry channel, and Activity Feed status into one value: *Not Configured*, *OK*, *Degraded*, or *Error*. A stale or unavailable telemetry channel or Activity Feed only degrades the Element Status while the API communication is OK, so that the API communication remains the root cause when the API itself is unavailable.

- The **API Communication Status** becomes *Degraded* after a failed request, and *Unavailable* when the number of consecutive failures reaches the **API Failure Threshold** or the authentication fails. The last HTTP status code and the last error help you find the cause.

- The **Azure Authentication Status** and **Hub Authentication Status** show whether the authentication succeeded. The Hub Authentication Status becomes *Expired* when the token passes its expiration time without being refreshed.

- In the **Real-Time Channels** section, the **Telemetry Channel Status**, **Last Telemetry Update**, and **Telemetry Age** show the freshness of the WebSocket telemetry, and the **Activity Feed Status** and **Last Activity Feed Update** show the freshness of the Activity Feed. These values show *N/A* when there is nothing to monitor, e.g., when no appliance is online or the API communication is unavailable.

### Adjusting Discovery and Polling

On the **Element Configuration** page, you can adapt the element to the size of your tenant:

- By default, the **Membership Mode** is *Auto Discovered*, and the connector uses the membership path of the API token. To limit the element to a sub-group, set the **Membership Mode** to *Manual* and enter the **Manual Membership Path**.

- The appliance details and the REST telemetry require one request per appliance. If the membership contains many appliances, increase the **Details Poll Interval** and **Telemetry Poll Interval** to stay within the API rate limits of Hub 360.

- The **API Failure Threshold** (default: 1) defines after how many consecutive failed polls the API Communication Status becomes *Unavailable*.

### Working with Appliances

The **Appliances** page lists every appliance of the membership in the **All Appliances** table, with its type, family, model, serial number, firmware version, group, status, last seen time, category, number of nodes, and number of active connections. Appliances with status *OK* or *Idle* are counted as online.

The connector derives the category of each appliance from the family and type reported by Hub 360:

- **Sources**: Makito encoders, Pro, Air, Rack, MoJoPro, Falkon, and external sources.

- **Receivers**: StreamHub, Makito decoders, and external destinations.

- **On-Demand**: Cloud StreamHub.

- **Other**: All appliances that cannot be classified.

The **Sources**, **Receivers**, **On-Demand**, and **Other** pages show the appliances of each category. To see the appliances of one family, click the corresponding page button on the Sources, Receivers, or On-Demand page (e.g., **Makito Series**, **Mojopro**, or **Streamhub**). An appliance only appears on a family page when its family is recognized.

The **Nodes** table on the **Appliances** page lists the nodes of each appliance (e.g., stream, encoder, and decoder nodes) with their status.

The **Pairing Codes** page shows the pairing codes of the membership path in use, with their status and whether they have expired. When your tenant does not support pairing codes, this table remains empty.

### Following Connections and Streams

The **Connections** page lists the Hub 360 connections with their source and destination appliance and node, protocol, mode, configured latency, maximum bandwidth, encryption, auto start, and state. A connection is counted as active when its state indicates that it is live, running, started, streaming, active, or connected.

The **Streams and Telemetry** page contains the telemetry of the online appliances:

- The **Streams** table shows the status and the transport metrics of every stream, such as bit rate, latency, packet loss, round-trip time, retransmission rate, and buffers. The **Stream Status** is taken from the appliance details: *Streaming* when the stream node is live, *Online* when it is idle, and *Not Available* when the appliance is offline or the stream node is not present.

- The **System Health**, **Network Links**, **Streamhub Inputs**, and **Field Unit** tables show the health metrics of the appliances, the network links of field units (including cellular signal quality), the inputs of StreamHub receivers, and the encoder status of field units.

Metrics that are not reported for a node type, appliance family, or firmware version are shown as *N/A*.

To indicate which feeds should be on air, set the **Expected Live** column of a connection or stream to *Yes*. This is a local DataMiner setting, which is kept when the data is refreshed. You can use it in alarm template conditions (see [Configuring Alarms](#configuring-alarms)).

### Using WebSocket Telemetry

By default, **Enable WebSocket** is set to *Enabled* in the **WebSocket** section of the **Element Configuration** page. The connector then opens a telemetry WebSocket for the online appliances (at most 100 appliances) and updates the telemetry tables as soon as a message arrives.

- If no data or heartbeat is received within the **Stale Timeout** (default: 60 seconds), the Telemetry Channel Status will become *Stale*, and the channel will be reconnected automatically.

- If the channel cannot be opened, the Telemetry Channel Status will become *Unavailable*, and the connector will retry with an increasing delay, from 5 seconds up to 5 minutes.

- The channel is reopened automatically whenever the authentication token is refreshed. To reopen it immediately, click the **Reconnect** button.

The REST telemetry remains active as a fallback. While the WebSocket is connected and covers all online appliances, the REST telemetry is only polled at the **Details Poll Interval**, to remove nodes that no longer exist and to complete metrics that the WebSocket does not send. Otherwise, the REST telemetry is polled at the **Telemetry Poll Interval**.

### Reviewing the Activity Feed

The **Activity Feed** page shows the Hub 360 audit events of the membership, such as connections that were started or stopped, appliance reboots, and configuration changes, with the actor, the target appliance, and the result of each event.

- The feed is polled at the Inventory Poll Interval. After the first load, only new events are retrieved.

- The table keeps the newest 1,000 events and is not saved when the element restarts.

- The **Activity Feed Initial Load Period** (default: 1 day, maximum 90 days) defines how far back the first load goes. The first load is repeated when the element starts, when the membership path changes, and when you change this setting. On a tenant with few events, increase this period (e.g., to 30 days) to see older events.

The Activity Feed Status becomes *Stale* when no request has succeeded within three times the Inventory Poll Interval (or three times the API Health Check Interval, if that is longer), and *Unavailable* when the last request failed.

### Using the Production Controls

The production controls in the **Connections** and **All Appliances** tables change the live production. They are disabled by default. While **Enable Production Controls** is set to *Disabled*, the menu items and editable cells remain visible, but every action is rejected without any request to Hub 360, and you get a message that the production controls are disabled.

To enable the production controls, on the **Element Configuration** page, in the **Feature Security** section, set **Enable Production Controls** to *Enabled*.

The following actions are available:

- **Connections table**: Right-click one or more connections and select **Start Connection**, **Stop Connection**, or **Delete Connection**, and confirm.

- **Creating a connection**: Right-click the Connections table and select **Create Connection**. Then enter the source appliance (name or ID), source node, destination appliance, destination node, and protocol (*SRT* or *SST*), and optionally the configured latency, maximum bandwidth, and auto start. The latency and bandwidth cannot be set when you create an SST connection.

- **Editing a connection**: Edit the **Configured Latency**, **Maximum Bandwidth**, or **SRT Passphrase** cell of a connection. The SRT passphrase is write-only: it is never retrieved, stored, or displayed. The **Encryption Enabled** column shows whether a passphrase is configured.

- **All Appliances table**: Right-click an appliance and select **Rename Appliance**, **Reboot Appliance**, or **Remove Appliance**.

When an action fails or is rejected, you get a message with the reason, including the HTTP status code and the error returned by Hub 360, and the failure is written to the element log. Successful actions do not show a message. After a successful action, the connector refreshes the appliances, connections, and Activity Feed immediately.

Each action is recorded in the DataMiner information events, with the user who executed it, and in the Hub 360 Activity Feed, where the actor is the identity of the API token.

### Configuring Alarms

The connector package includes a default alarm template, **Alarm_Default**, with the default alarm limits of the connector. Assign this template, or a copy of it, to the element to generate alarms. Among others, it contains the following limits:

- **API Communication Status**: *Degraded* is a warning, *Unavailable* is critical.

- **Azure Authentication Status** and **Hub Authentication Status**: *Failed* is critical. *Expired* is a major alarm.

- **Telemetry Channel Status**: *Stale* and *Unavailable* are major alarms.

- **Appliance status**: *Disconnected* is critical.

- **Streams**: Packet loss above 1 %, round-trip time above 500 ms, and retransmission rate above 5 are major alarms.

- **System Health**: CPU and memory above 85 %, storage above 90 %, and temperature above 70 °C are warnings. A battery level below 20 % is a warning, and below 10 % a major alarm.

These values are starting points. Adjust them in the alarm template to match your installation. Values shown as *N/A* do not trigger alarms.

Combined rules are not built into the connector. Examples are an alarm when a stream or connection is not live while **Expected Live** is *Yes* (with a grace period), root cause rules between related tables, the suppression of appliance alarms while the API is unavailable or the appliance is offline, and a delay before an appliance disconnection is alarmed. Configure such rules with alarm template conditions on the monitored parameters, such as Stream Status, Expected Live, Connection State, Network Link State, the live state of StreamHub inputs, and Video Input Present.

### Troubleshooting the Communication

The **Debug** page is hidden by default. To show it, on the **General** page, in the **Troubleshooting** section, set **Debug Page** to *Shown*.

The **Communication Log** table on the Debug page lists the HTTP requests sent to Azure and Hub 360 and the telemetry WebSocket connections, with their request and response headers and bodies, status code, duration, result, and error. You can configure the logging with the following settings:

- **Communication Logging**: Enables or disables the logging (default: *Enabled*).

- **Communication Log Filter**: Logs *All Requests* (default) or *Errors Only*.

- **Max Communication Log Entries** (default: 100) and **Max Logged Body Length** (default: 4,096 characters).

To remove all entries, click **Clear Communication Log**.

## Notes

### Security

- The client secret is stored in a password parameter. The client secret, access tokens, authorization headers, passwords, and pairing codes are always masked before they are written to the Communication Log.

- The SRT passphrase of a connection is write-only and is never shown in DataMiner. Secrets that Hub 360 includes in an Activity Feed event and email addresses in the event metadata are not stored.

- The **Pairing Codes** table shows the pairing code values. Anyone who knows a pairing code can pair appliances with the Hub 360 membership. Restrict access to the element with DataMiner security, e.g., by placing it in a view that is only accessible to authorized user groups.

- The connector cannot limit the production controls to specific users. Any user who can set parameters on the element can enable the production controls and execute the actions. Only grant these rights to authorized user groups.

### Known Limitations

- Some appliance families could not yet be verified with live data. The classification of Pro, Air, Rack, Falkon, external sources and destinations, StreamHub, and Cloud StreamHub is based on the expected family and type names. SRT Gateway appliances are listed under **Other**, so the SRT Gateway family pages remain empty.

- Hub 360 does not document every status value. Unknown appliance and node status values are shown as *Unknown*, and connection and network link states are shown as reported. The stream status values *Alert* and *Inactive* are not yet provided by the API.

- The WebSocket telemetry covers at most 100 online appliances. Additional appliances are monitored with the REST telemetry.

- The Hub 360 Activity Feed does not show which DataMiner user executed a production control action.

- Node configuration, family-specific columns, group creation, and pairing code changes are not supported.

- The total number of active critical and major alarms of the element is not calculated by the connector. This information is available in DataMiner itself, e.g., in the Alarm Console.
