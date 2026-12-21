---
uid: Connector_help_Intellian_Intelligent_Mediator_IM3_Technical
description: "Configure and use the Intellian Intelligent Mediator IM3 connector to monitor GEO and MEO antennas, BUC RF telemetry, and software versions via HTTP."
---

# Intellian Intelligent Mediator IM3

## About

The **Intellian Intelligent Mediator IM3** connector monitors Intellian Intelligent Mediator IM3 systems over an HTTP or HTTPS REST API. It provides real-time visibility into the connected GEO and MEO antenna fleet, primary antenna GPS coordinates, active tracking Block Upconverter (BUC) RF telemetry, mediator software partitions, and Antenna Control Unit (ACU) main firmware.

See the [connector overview](xref:Connector_help_Intellian_Intelligent_Mediator_IM3) for key features, use cases, and prerequisites.

## Configuration

### Connections

#### HTTP Connection - Main

This connector uses an HTTP connection and requires the following input during element creation:

- **IP address/host**: The polling IP address or URL of the Intellian Intelligent Mediator IM3.
- **IP port**: The IP port of the mediator REST API. The connector defaults to *80* for HTTP; specify *443* when connecting over HTTPS.
- **Bus address**: Default: *ByPassProxy*, to bypass the proxy server.

### Initialization

After creating the element, open the **General** page and enter the **Username** and **Password** used for HTTP Basic authentication with the mediator API.

All polling groups verify that both **Username** and **Password** are populated before sending requests, so no API traffic is generated until credentials are configured. When you enter **Password** while **Username** is filled in, the connector immediately polls the antenna status and software version endpoints.

### Web Interface

The **Webinterface** page opens the mediator HTTP web interface at the configured polling IP address. The web interface is only accessible when the client machine has network access to the product.

## How to Use

The connector retrieves data by polling the Intellian Mediator Web Service REST API with HTTP Basic authentication. Antenna status is polled every minute, software and ACU firmware versions are polled every hour, and BUC telemetry is queried dynamically whenever active, tracking GEO or MEO antennas are reported.

### General

Use the **General** page to set or update the **Username** and **Password** used for HTTP Basic authentication.

### Antennas

The **Antennas** page provides a fleet overview and per-antenna telemetry retrieved from the mediator every minute:

- **Total Antennas** and **Working Antennas** display the total number of reported antennas and the count of antennas currently reporting a *Normal* fault status.
- The **Antenna Table** lists each antenna by **Antenna ID** along with its **Fault** state (*Normal* or *Fault*), directional **Latitude** and **Longitude**, **Operation State**, **Role**, **Signal Level**, **Target Satellite Name**, **Target Satellite Type** (*GEO* or *MEO*), and **Tracking Status**.

### Statistics

The **Statistics** page separates primary antenna coordinates and active tracking BUC telemetry into **GEO** and **MEO** parameter sets:

- **Primary antenna selection and coordinates**: **GEO Primary Antenna ID** and **MEO Primary Antenna ID** automatically identify the first antenna with **Role** set to *Primary* for each orbit type. Directional coordinate strings from the API are converted into signed decimal degrees, with South and West directions displayed as negative values.
- **Dynamic BUC polling**: Whenever an antenna reports both **Operation State** as *Active* and **Tracking Status** as *Tracking* for GEO or MEO, the connector automatically queries the mediator BUC status endpoint for that antenna index. For GEO, it updates **BUC GEO Antenna ID**, **GEO BUC RF Out**, **GEO BUC Tx State**, **GEO BUC Attenuation**, and **GEO BUC Temperature**; for MEO, it updates **BUC MEO Antenna ID**, **MEO BUC RF Out**, **MEO BUC Tx State**, **MEO BUC Attenuation**, and **MEO BUC Temperature**.
- **Unavailable telemetry handling**: If no antenna is actively tracking for an orbit type, or if a BUC API request fails, the corresponding BUC parameters reset to *N/A* so stale RF readings are cleared. BUC fields not reported by a given BUC payload (for example, attenuation and temperature on MEO BUC responses) also display *N/A*.

### Software Version

The **Software Version** page displays **Mediator Model**, **Active Partition** (e.g., *sys0*, *sys1*, or *factory*), **Kernel Version**, **Filesystem Version**, and ACU **Firmware Version**.

Every hour, the connector retrieves all partition versions from the mediator, resolves the kernel and filesystem versions for the active partition, and then automatically queries the ACU firmware endpoint. If the ACU firmware endpoint returns a non-success HTTP status or empty version value, **Firmware Version** retains its previous value or displays *N/A* until a valid response is received.
