---
uid: Connector_help_CTech_SecureARX_Technical
description: "Learn how to configure and use the CTech SecureARX connector, including SNMPv2 setup, page descriptions, dynamic demodulator page visibility, and web interface access."
---

# CTech SecureARX

## About

The **CTech SecureARX** connector monitors and manages the CTech SecureARX satellite modem via **SNMPv2**. It polls modem status, control settings, time synchronization, plan parameters, QoS queues, Ethernet interfaces, temperatures, RF SAP link metrics, and traffic statistics every 30 seconds.

## Configuration

### Connections

#### SNMP Connection - Main

This connector uses a Simple Network Management Protocol (SNMPv2) connection and requires the following input during element creation:

- **IP address/host**: The polling IP of the modem.
- **IP port**: The IP port of the modem (default: *161*).
- **Bus address**: Not required.

## How to Use

### General Page

This page displays modem identity (**SAPI**, **Index**, **Type**, **Role**, **Serial Number**, **Hardware Version**, **Firmware Version**), editable identification fields (**Terminal Name**, **Logical Name**, **Description**), **Modem Position** (**Position Latitude**, **Position Longitude**, **Position Type**), **Reference Clock Status External** and **Internal**, and **Modem Battery** health (**Battery Status**, **Battery Set Date**, **Battery Current Date**, **Battery Finish Date**).

### Control Page

This page displays the modem **Operating Mode** and **Current Configuration Name**, and allows you to configure **DRA State**, **DBRA State**, **ACM State**, **ACM Mapping**, **Configuration Slot**, **Satellite Delay Method**, and **Satellite Delay Time**.

Use the **Start**, **Stop**, and **Restart** buttons to send control commands to the modem. Each button prompts for confirmation before sending the SNMP SET command.

### Time Page

This page displays and configures time synchronization settings: **Time Reference**, **System Time**, **Real-Time Clock**, **IRIG-B002 Year**, **IRIG State**, and **Local Time Bus Role**.

### Plan Page

This page displays read-only parameters of the active plan, including **Plan Label**, **Plan Bandwidth Route 1** and **Route 2**, **Plan Roll Off**, **Plan Expansion Factor**, **Plan Link Margin**, **Plan Cluster Connectivity**, **Plan Local SAP Number**, **Plan Network ID**, and the **Sub-BOP ID** parameters.

### QoS and QoS Queue Pages

- The **QoS** page displays the **QoS Status** and **QoS Scheduler** mode.
- The **QoS Queue** page contains the **QoS Queue** table with per-queue transmit and drop packet, octet, and rate metrics.

### Statistics, Statistics Demodulator, and Statistics Intermodem Pages

- The **Statistics** page shows aggregate RX/TX throughput, **Modulator Activity**, **Timestamp**, **Elapsed Time**, and overall RX packet, octet, rate, and drop metrics.
- The **Statistics Demodulator** page displays per-demodulator receive statistics, including **Activity**, **Packet Error Rate**, **Bit Error Rate**, **Symbol Error Rate**, **CRC Errors**, and RX/drop counts and rates.
- The **Statistics Intermodem** page displays per-direction intermodem link packet, octet, rate, and drop statistics.

### Modem Temperature Page

This page displays the **Modem Temperature** table with one row per temperature sensor source on the modem.

### Configuration Slot File Page

This page displays the **Configuration Slot File** table (one row per configuration slot) with each slot's file **Name**, parsed **Start Date** and **End Date**, and **State** (*Active*, *Inactive*, or *N/A* for empty slots).

You can activate a stored configuration directly from the **State** toggle button in the table. Only one configuration slot can be active at a time: activating a slot writes that slot index to **Configuration Slot** and automatically marks the previously active slot as *Inactive*. Deactivating the currently active slot is not supported by the device; activate another slot instead.

### Ethernet Interface Page

This page displays the **Ethernet Interface** table with each interface's **MAC Address**, **IP Address**, **Subnet**, and **DHCP** state. IP settings can be configured directly in the table for the management interface.

### RF SAP Monitor and SAP Monitor Pages

- The **RF SAP Monitor** page shows the full **RF SAP Monitor** table across all SAP and modem pairs reported by the device.
- The **SAP Monitor** page extracts the row matching the local modem's `{SAPI}.{Index}` key from the **RF SAP Monitor** table and presents key general and transmit parameters as standalone parameters, together with calculated **TX Disadvantaged Data Rate**, **Symbol Rate**, **Efficiency**, **MODCOD**, and **EIRP Headroom** (`Max EIRP - TX EIRP`). If no matching row exists, standalone parameters display *N/A*.

### Demodulator 0, Demodulator 1, Demodulator 2, and Demodulator 3 Pages

Each demodulator page displays the standalone receive metrics for that demodulator (**RX Status**, **C/N0**, **Link Margin**, **RX Configuration**, **RX Station SAPI**, **RX Station Label**) along with values derived from the **RX Configuration** number (**Data Rate**, **Symbol Rate**, **Efficiency**, **MODCOD**, **Eb/N0**, and **Es/N0**).

#### Dynamic Page Visibility

Each **Demodulator 0** through **Demodulator 3** page is dynamically shown or hidden based on its corresponding **RX Configuration Demodulator** parameter:

- **Hidden**: A demodulator page is automatically hidden when its **RX Configuration Demodulator** parameter has the value *-1* (*N/A*), e.g., when that demodulator is unused, no matching row exists in the **RF SAP Monitor** table, or the modem is stopped.
- **Visible**: A demodulator page is automatically shown as soon as its **RX Configuration Demodulator** parameter reports a valid active configuration value (anything other than *-1*).

### Web Interface Page

The web interface is only accessible when the client machine has network access to the product.
