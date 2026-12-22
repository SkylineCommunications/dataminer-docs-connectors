---
uid: Connector_help_Nokia_WS-NOC_Technical
description: "Configure the Nokia WS-NOC connection and credentials, filter active optical network alarms, and troubleshoot polling and table updates in DataMiner."
---

# Nokia WS-NOC

## About

The Nokia WS-NOC connector uses one HTTP connection to authenticate with the Nokia WaveSuite REST API and retrieve active optical network alarms for DataMiner Cube.

## Configuration

### Connections

#### HTTP Connection - Main

Specify the following settings in the element creation wizard:

- **IP address/host**: Enter the IP address or hostname of the Nokia WaveSuite REST API. If you use HTTPS on a port other than 443, prefix the address with `https://`.
- **IP port**: Enter the port used by your deployment. The default HTTPS port is *443*.
- **Device address**: Leave this field blank unless the connection must bypass a proxy. In that case, enter `bypassProxy`.

### Initialization

1. Open the **Credentials** page.

1. Enter your Nokia WaveSuite API username in **Username**.

1. Enter your API password in **Password**.

1. Check that **Authentication Status** shows *Authenticated*.

   Changing either credential will trigger a bearer token request. While the request is in progress, **Authentication Status** will show *Pending Authentication*.

## How to Use

### Review Active Alarms

1. Open the element in DataMiner Cube.

   The element will open on the **Alarms** page.

1. In the **Active Alarms** table, check **Severity** and **Last Detected** to decide which alarms to review first.

1. Use **Node Name** and **Affected Object Name** to locate the affected equipment.

Acknowledged alarms remain in the table while they are active and match the configured filters.

### Filter Active Alarms

1. On the **Alarms** page, select **Configure** above the table.

   The **Alarm Configuration** dialog will open.

1. In **Alarm Severity Filter**, select one severity or leave the default, *All*.

   *All* includes only *Critical*, *Major*, *Minor*, and *Warning*. The filter uses the current severity.

1. Set **Maximum Alarm Age** to a whole number from 1 to 365 days. The default is *7* days.

   The rolling window uses **Last Detected**, not the time when the alarm was first raised. An older alarm can still match if it was detected recently and remains active. This setting does not retrieve cleared alarm history.

Both settings are saved per element. Changing either setting queues a new scan without waiting for the next polling interval. A request already in progress finishes first, but the connector ignores its response if it used a severity filter that is no longer selected. Changing the filters does not clear the table immediately.

### Understand Table Updates

The connector checks every 10 seconds whether it is idle and can start a scan. Nokia WaveSuite applies the severity filter, and the connector applies the age filter to the returned alarms. The connector requests up to 1,000 alarms at a time, with a limit of 10 requests per scan. When Nokia WaveSuite reports more results after a full page, the connector requests the next page even if no alarms on the current page match the age limit. Cube displays 100 rows per table page, independently of API paging.

If the first response contains the entire result set without duplicates, the connector replaces the table with matching alarms. If none match, it clears the table. An incomplete scan can leave stale rows that still match the filters but were not returned in that scan. A failed request or invalid response does not itself clear the table.

### Troubleshooting

If **Authentication Status** shows *Authentication Failed*, the connector could not obtain a usable token. This can happen even if the credentials are correct.

1. Verify the **Username**.
1. Verify the **Password**.
1. Check the configured **IP address/host** and **IP port**.
1. Check that the DataMiner Agent hosting the element can reach the API at that address and port.

An open **Alarms** page can still show older results after the server updates, even when a newly opened element card shows current results. If the table looks stale, select **Refresh** above the table or close and reopen the element card.

