---
uid: Connector_help_NetInsight_Nimbra
description: Monitor NetInsight Nimbra nodes in DataMiner over SNMP, with visibility into interfaces, services, transport paths, statistics, and alarms.
---

# NetInsight Nimbra

## About

The NetInsight Nimbra connector monitors and manages Nimbra nodes over SNMP. It provides visibility into node status, interfaces, services, transport paths, performance statistics, and alarms. It can also share node information with the [NetInsight Nimbra Application Manager](xref:Connector_help_NetInsight_Nimbra_Application_Manager) for a network-wide view.

## Key Features

- **Node monitoring**: Review node status, physical and virtual interfaces, sensors, and time synchronization.

- **Service and transport visibility**: Monitor DTM, ITS, and Ethernet services, channels, and source routes.

- **Performance and alarms**: Review device alarms and performance statistics across the node.

- **Polling control**: Enable or disable polling and adjust the available polling rates. Polling configuration parameters are monitored for alarms.

- **Application Manager integration**: Share node information with the NetInsight Nimbra Application Manager to aggregate network KPIs.

## Use Cases

### Monitoring Nimbra node health

**Challenge**: Operators need to assess the health of Nimbra nodes and their interfaces without checking each device separately.

**Solution**: Use DataMiner to review node status, interface state, sensors, and device alarms.

**Benefit**: Operators can identify affected nodes and interfaces from one monitoring environment.

### Following services through the network

**Challenge**: Understanding how channels and services use transport paths can require checking multiple device tables.

**Solution**: Use the connector to monitor service, channel, and source-route information alongside interface and performance data.

**Benefit**: Operators can investigate service and transport issues with related node information in one place.

### Building a network-wide Nimbra view

**Challenge**: A network with multiple Nimbra nodes needs a consolidated view of node and service information.

**Solution**: Use the NetInsight Nimbra connector together with the NetInsight Nimbra Application Manager.

**Benefit**: The manager aggregates information from available nodes and provides network-level KPIs.

## Technical Reference

### Prerequisites

- The connector requires DataMiner version **10.2.0.0 - 12926** or later.

### Configuration

#### SNMP Connection - Main

This connector uses an SNMP connection and requires the following input during element creation:

- **IP address/host**: The polling IP of the Nimbra node.
- **IP port**: The port used by the device's SNMP agent (e.g., *161*).
- **Bus address**: Not required.
- **Get community string**: The community string used when reading values (default: *public*).
- **Set community string**: The community string used when setting values (default: *private*).

### Web Interface

The web interface is only accessible when the client machine has network access to the product.

### DataMiner Connectivity Framework

The current **4.1.4.x** range supports DCF.

DCF can also be implemented through the DataMiner DCF user interface and through third-party DataMiner connectors.

#### Dynamic Interfaces

The connector provides the following dynamic DCF interfaces, all of type `inout`:

- DTM Interfaces
- ITS Interfaces
- ETS Interfaces
- Physical ITS Interfaces
- Custom Interfaces

## Notes

> [!IMPORTANT]
> Starting with version 4.1.3.1, DCF interface identifiers use the DTM name instead of the instance. Upgrading from an earlier version can leave duplicate DCF links. After updating the connector:
>
> 1. Restart all elements that use this connector.
> 2. Run the *DCF Clean Nimbra Connections* automation script to remove obsolete links. If the script is not installed, install it before running it.
