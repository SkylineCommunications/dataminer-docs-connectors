---
uid: Connector_help_Peplink_InControl_Technical
description: "Configure the Peplink InControl connector: OAuth2 client credentials, HTTPS connection, polling per data set, event log filters, and default templates."
---

# Peplink InControl

## About

The **Peplink InControl** connector monitors Peplink devices through the REST API of InControl2 or of a customer-hosted InControl Appliance. It authenticates as an InControl client application using the OAuth 2.0 client credentials flow. One element covers every organization that the client application can access.

The connector does not communicate with the devices directly. The data in DataMiner is the data InControl has received from the devices, so it can be older than the polling interval. The connector is read-only: it does not change device or InControl settings.

## Prerequisites

- DataMiner 10.4.0/10.4.1 or higher.
- An InControl client application with access to the organizations you want to monitor. Note its client ID and client secret.
- HTTPS access from the DataMiner Agent to the InControl API.

## Configuration

### Connections

#### HTTP Connection

This connector uses an HTTP connection and requires the following input during element creation:

- **IP address/host**: The URL of the InControl API, i.e., `https://api.ic.peplink.com` for public InControl2, or the URL of your InControl Appliance.
- **IP port**: The IP port of the API (default: *443*).
- **Bus address**: Default: *ByPassProxy*. Change this only if the DataMiner Agent must use a proxy server.

The default timeout of a single command is *15000* ms, because some InControl requests take several seconds to complete.

### Initialization

After you create the element:

1. On the **Settings** page, enter the **Client ID** and **Client Secret** of the InControl client application.

   The **Authentication State** will change to *Valid* once the connector has obtained an access token. The client secret is masked after you enter it.

1. Check the **Organizations** page and set **Enabled** to *Disabled* for any organization you do not want to monitor.

   New organizations are enabled by default.

1. On the **Settings** page, select **Polling Manager** and enable the optional data sets you need. See [Polling Manager](#polling-manager).

1. If you connect to an InControl Appliance, consider raising the **Request Budget**. See [Settings Page](#settings-page).

## How to Use

### General Page

This page shows an overview of the monitored fleet: the number of organizations, groups, and devices, the number of online, offline, and not reported devices, the number of connected and disconnected WAN interfaces, the number of Starlink terminals, and the number of SpeedFusion peers that are up or down.

### Settings Page

The **Authentication** section contains the client credentials. The **Connection / API Status** section shows the **Authentication State**, the **Token Expiry Time**, the **Last Authentication Error**, and the **Last HTTP Status Code**. The **Request Statistics** section shows the number of requests sent and failed, the number of **Rate Limited Responses** (HTTP 429), the **Last Request Duration**, and the number of **Queued Requests**.

In the **Polling** section, you can configure the following settings:

- **Request Budget**: The maximum number of requests per second (1 to 20, default *5*). Public InControl2 allows up to 20 requests per second per organization, so keep this value well below that limit. When InControl responds with HTTP 429, the connector backs off and retries the request automatically.
- **WAN Quality Backfill Window**: How far back the first WAN quality request for a WAN link looks (1 hour to 7 days, default *24 hours*). Later requests continue from the last stored sample.
- **Removed Row Retention**: How long a device, WAN interface, SpeedFusion peer, or other row that InControl no longer returns is kept with **Reporting State** *Not Reported* before it is removed (0 to 30 days, default *24 hours*). Set it to *0* to remove such rows immediately.
- **Event Log Retention**: The number of days events are kept in the Event Log table (1 to 30, default *7*). InControl only returns events of the last 7 days.

Use **Debug Logging** to add more detail to the element log while you troubleshoot.

### Polling Manager

The **Polling Manager** page contains one row per data set. For each data set, you can set **Enabled** and **Interval** (10 seconds to 1 hour), or select **Poll** to poll it immediately. **Last Poll**, **Status**, and **Reason** show the result of the latest poll. When a table does not update, check this page first.

| Data set | Default interval | Enabled by default | Tables |
|--|--|--|--|
| Organizations | 10 minutes | Yes | Organizations |
| Groups | 10 minutes | Yes | Groups |
| Devices | 2 minutes | Yes | Devices, WAN Interfaces, Starlink Terminals, Device Sensors |
| SpeedFusion Peers | 2 minutes | Yes | SpeedFusion Peers |
| Location | 5 minutes | Yes | Location columns of the Devices table |
| Event Log | 1 minute | Yes | Event Log |
| Bandwidth Usage | 15 minutes | Yes | Device Usage |
| SpeedFusion Score | 15 minutes | Yes | SpeedFusion Score |
| WAN Quality | 15 minutes | No | WAN Quality |
| Tunnel Statistics | 5 minutes | No | Tunnel Statistics |
| Lifetime Usage | 1 hour | No | Lifetime columns of the Device Usage table |
| Availability | 1 hour | No | Availability, Monthly WAN Availability column of the WAN Interfaces table |

The optional data sets send requests per device, or per device and WAN link, so they increase the number of API requests. When you disable a data set, the connector clears the tables that only that data set fills. Rows in the Organizations, Groups, and Devices tables are kept.

### Organizations and Groups Pages

These pages list the organizations and groups that the client application can access. Use the **Enabled** column on the **Organizations** page to include or exclude an organization and all its groups from polling.

### Devices Page

The Devices table contains one row per device, with status, hardware and firmware details, resource usage, licensing, location, and the number of WAN and Starlink links that are down. The **Display Key** column contains an alias that you can edit. It defaults to the device name and is not overwritten by later polls, so you can use it to match the device with other systems.

All times are displayed in UTC.

### WAN Interfaces, Starlink, and Device Sensors Pages

- **WAN Interfaces**: One row per WAN link, with its connection state, IP settings, health check, cellular carrier and signal values, SIM details, and the **Last Down Cause** and **Last Down Time** taken from the event log.
- **Starlink**: One row per Starlink terminal connected to a device, with throughput, PoP ping latency and drop rate, obstruction, alignment, GPS, alerts, and readiness information. A device only has rows here if InControl reports Starlink data for it.
- **Device Sensors**: One row per temperature sensor, fan, power supply, and power input of a device.

### WAN Quality Page

When the **WAN Quality** data set is enabled, the connector requests the latency and health check samples of every WAN link of the online devices in the enabled organizations. For Starlink links, the table also shows PoP ping latency, drop rate, obstruction, and dish pointing. The samples are stored as trend data with the time at which they were measured. InControl only returns samples if WAN quality reporting is active for the device.

Each WAN link can produce thousands of samples per day. Enable this data set only for the scope you need, or use a longer interval.

### SpeedFusion, Tunnel Statistics, and SpeedFusion Score Pages

- **SpeedFusion**: The SpeedFusion Peers table shows the SpeedFusion (PepVPN) peers with their **Connection State** (*Connected*, *Negotiating*, or *Disconnected*), profile, remote device, routes, and totals of the tunnel statistics.
- **Tunnel Statistics**: When the **Tunnel Statistics** data set is enabled, this table shows the state, traffic, round-trip time, and packet loss of each tunnel connection.
- **SpeedFusion Score**: The latest SpeedFusion score test per device and profile.

### Device Usage and Availability Pages

- **Device Usage**: The data uploaded and downloaded per device today, this month, and in the last complete hour, in MB. The last-hour values are trended with one point per hour. When the **Lifetime Usage** data set is enabled, the lifetime totals are filled in as well.
- **Availability**: When the **Availability** data set is enabled, this table shows the device and internet availability today and over 7 days, the last offline period, and the number of times the device went offline.

### Event Log Page

The Event Log table contains the InControl events of the enabled organizations, newest first. Each event has an **Event Category** (*Device*, *WAN*, *Starlink*, *Tunnel*, *Admin*, or *Other*), an **Event State** (*Down*, *Up*, or *Info*), the **WAN / Subject** it concerns, and for outages the **Cause**.

Use the filters above the table to decide which events are collected:

- **Event Log Types**: A comma-separated list of InControl event types (default: *System,WAN,PepVPN,Admin,InControl2*). Leave it empty to collect all types. Events of a type you remove are deleted. Events of a type you add are only collected from that moment on. If you remove *WAN*, the **Last Down Cause** and **Last Down Time** of the WAN Interfaces table stop updating.
- **Event Log Exclude Keywords**: A comma-separated list of keywords. Events whose detail contains one of them are not added (default: *cipher suite*, which removes routine SpeedFusion connection messages).

The display key of an event has the format `<device name>/<category and state>/<UTC time>/<ID>`, so you can filter events in an alarm template, e.g., with `*/Starlink Down/*`. Event Log rows do not return to a normal state, however. To track whether a link or device is currently down, use the device status, the WAN interface connection state, or the **WAN Legs Down** and **Starlink Legs Down** columns of the Devices table instead.

### Removed Rows

When InControl no longer returns a device, WAN interface, SpeedFusion peer, or another monitored item, its row is not removed immediately. Its **Reporting State** changes to *Not Reported*, and the **Last Seen** column shows when it was last returned. The row is removed when the **Removed Row Retention** has passed. Rows that are no longer refreshed, e.g., because polling of their group keeps failing, are also marked *Not Reported*.

## Default Alarm and Trend Templates

The connector comes with an alarm template, *Alarm_Default*, and a trend template, *Template_Default*. You can assign them to new elements, or duplicate and adjust them to your needs.

- *Alarm_Default* monitors states such as the authentication state, polling status, device status, WAN interface and SpeedFusion peer connection state, and reporting state. It also has thresholds on device CPU load, memory usage, temperature, the number of WAN and Starlink links down, and today's availability. Other measurements, such as latency, signal values, and throughput, are not monitored until you set thresholds.
- *Template_Default* trends all trendable parameters of the connector.

## Notes

- Device control (e.g., rebooting a device or changing WAN priorities) is not supported.
