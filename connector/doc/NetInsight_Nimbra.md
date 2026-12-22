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

## Data Pages

The element created with this connector includes the following data pages:

- **General Status**: Displays general information such as the system name, node route metric, and current timing source.
- **General Alarms**: Contains the chassis alarms table.
- **General Configuration and Backup**: Provides information such as the number of configurations, backup operation, and backup description.
- **ITS Interfaces**: Displays the ITS Interface Last Changed parameter and contains the ITS interfaces table.
- **ITS-in Services Configuration**: Displays the ITS in Last Changed parameter and contains the ITS-in services configuration table.
- **ITS-out Services Configuration**: Displays the ITS out Last Changed parameter and contains the ITS-out TTP table.
- **ITS JPEG 2000**: Displays the ITS JPEG 2000 table and contains a parameter that can activate or deactivate polling.
- **ITS Alarm Status**: Displays the ITS In Alarm Status and ITS Out Alarm Status tables.
- **AIF Performance Monitoring**: Contains the AIF - Access Interfaces Monitoring table and allows you to activate or deactivate AIF polling.
- **DCH Performance Monitoring**: Contains the DCH - DTM Channels Monitoring table and allows you to activate or deactivate DCH polling.
- **DTM Interfaces and Links**: Displays the DTM Link Last Changed parameter and contains the DTM interfaces and DTM links tables.
- **DTM Tx/Rx Statistics**: Displays the DTM Interfaces - Tx and DTM Interfaces - Rx tables.
- **DTM DPP-IP Interfaces**: Displays the DTM DPP-IP Last Changed parameter and contains the DPP-IP interfaces table.
- **DTM Alarms**: Displays the DTM interfaces alarm status table.
- **DTM TIF Performance Monitoring**: Displays the TIF - Trunk Interfaces Monitoring table and allows you to activate or deactivate DTM TIF polling.
- **Eth Device and Interface**: Displays the Ethernet devices table and the Ethernet interfaces and alarms table.
- **Eth-Ets Table**: Displays the Eth-Ets Group Last Change parameter and the Eth-Ets table.
- **Eth-Ets RSTP and Queue Configuration**: Displays the Eth-Ets Group Last Change parameter, the Eth-Ets RSTP table, and the Eth-Ets interface queue table.
- **Ets Services and Connection Configuration**: Displays the Eth-Ets Group Last Change parameter, the Ets Services and Alarms table, and the Ets T Connection table.
- **VLAN Table**: Displays the Eth-Ets Group Last Change parameter and the Ethernet interface VLAN sets table.
- **Forward Function**: Displays the Forwarding Group Last Change parameter, the Forward Function table, and the Forward RTSP table.
- **Originating TTP Configuration**: Displays the Originating Configuration Last Change parameter and the Originating TTP configuration table.
- **Originating TTP Destination Configuration**: Displays the Originating TTP destination configuration table.
- **Originating TTP Connection**: Displays the Originating Connection Last Change parameter and the Originating TTP connection table.
- **Originating TTP Channels Connection**: Displays the Originating Connection Last Change parameter and the Originating TTP channels connection table.
- **Originating TTP Statistics**: Displays the Originating TTP statistics table.
- **Terminating TTP Connection**: Displays the Terminating Connection Last Change parameter and the Terminating TTP connection table.
- **Terminating TTP Channels Connection**: Displays the Terminating Connection Last Change parameter and the Terminating TTP channels connection table.
- **Terminating TTP Statistics Table**: Displays the Terminating TTP statistics table.
- **Source Route Configuration**: Displays the Source Route Last Change parameter, the Source Route table, and the Source Route Hop table.
- **Node Channels Table**: Displays the node channels table.
- **Alarm**: Contains the alarm table and allows you to enable or disable alarm polling.
- **Embedded Web Server**: Provides access to the web interface of the device.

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

The **4.1.4.x** range supports DCF.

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
