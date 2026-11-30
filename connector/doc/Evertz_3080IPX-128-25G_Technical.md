---
uid: Connector_help_Evertz_3080IPX-128-25G_Technical
description: "Configure the Evertz 3080IPX-128-25G connector in DataMiner using SNMP and HTTP, and monitor ports, multicast sources, and IGMP routing."
---

# Evertz 3080IPX-128-25G

## About

The Evertz 3080IPX-128-25G is a high-capacity IP routing switch that moves live video, audio, and data streams across 10G and 25G connections in broadcast facilities. This DataMiner connector brings the health, traffic, and routing status of the switch into DataMiner, so your team can see at a glance what is flowing through the network and whether the device is in good shape.

## Configuration

### Connections

#### SNMP Connection - Main/Secondary

This connector uses two SNMP connections and requires the following input for both connections during element creation:

- **IP address/host**: The polling IP or URL of the destination.
- **IP port**: The IP port of the destination.
- **Get community string**: The community string used when reading values from the device (default: *public*).
- **Set community string**: The community string used when setting values on the device (default: *private*).

#### HTTP Connection

This connection is used to poll the Evertz REST API.

### Initialization

For the HTTP connection, the **API Key** parameter on the **General** page needs to be set for the outgoing requests to work.

### Web Interface

The web interface is only accessible when the client machine has network access to the product.

## How to Use

The **General** page of this connector shows the version running on the device. You can also see and configure the alias name and the API key there.

The **Ports** page contains information about the ports, such as the Maximum Ports, the Port Config Table, and the Port Status Table. This page also contains a Port Measurement subpage, where you can enable or disable the measurement of each port. If the measurement of the port is disabled, it will not be displayed in the Port Config, Port Status, and IGMP Ports tables.

The **Multicast Sources** page contains information such as Multicast Count, Maximum, and Egress Count. It also displays the Multicast Table.

The **IGMP Ports** page contains a table with basic information about the IGMP Ports, including IGMP Routing, Fast Leave, Sources with VLAN, etc.

## Notes

This connector supports firmware version 2.3.
