---
uid: Connector_help_Evertz_Scorpion_18_Technical
description: "Configure SNMP connections for Evertz Scorpion 18 and use its chassis, optical signal, routing, timing, and fault monitoring pages."
---

# Evertz Scorpion 18 Technical

## About

The [Evertz Scorpion 18](xref:Connector_help_Evertz_Scorpion_18) connector monitors the SCORPION-X18 chassis, installed modules, optical transceivers, and signal and route status through SNMP. It also provides controls for selected device settings and fault notifications.

## Configuration

### Connections

The connector defines two SNMP connections: **SNMP Connection** and **SNMP Connection - Redundant2**.

For each connection, configure the following settings during element creation:

- **IP address/host**: The device's management IP address or hostname for that connection.
- **IP port**: The device's SNMP port, normally *161*. The connector does not override the standard port.
- **Get community string**: The community string for reading device values. The default is *public*; use the value configured on the device.
- **Set community string**: The community string for changing device settings. The default is *private*; use the value configured on the device.

### Redundancy

The connector supports redundant polling. To use it, configure the main and redundant SNMP connections with the corresponding management addresses of the same SCORPION-X18.

### Fault Notifications

To receive device fault notifications, configure the SCORPION-X18 to send SNMP traps to the DataMiner Agent monitoring it, and allow trap traffic through the network.

On the **Notify** page and its linked fault pages, you can enable or disable notifications for individual frame, SFP, module, and QSFP faults.

### Web Interface

The **Web Interface** page opens the device's web interface.

The web interface is only accessible when the client machine has network access to the product.

## How to Use

### Device Identification

Use the **General** page to check system uptime, name, contact, and location. The **System** page shows the product name, firmware version, serial number, and frame controller status.

### Chassis and Module Health

On the **Frame Status** page, check power supply input presence, power module status, fan status, and fan speed status.

On the **Module** page, review installed module names, serial numbers, firmware versions, status, and temperatures.

### Optical Signals

On the **SFP** page, you can inspect transceiver presence, identification, temperature, and supply voltage.

Open the **Channel Status** subpage to check optical power, the reported optical power threshold, input signal presence, video presence, and video rate.

Open the **QSFP** subpage to review transceiver identification and channel input and output optical power. Available values depend on the installed hardware.

### Signal and Route Diagnostics

On the **Diagnostic** page, use the **Top Level Input** table to review input availability and signal type. Use the **Top Level Output** table to check output availability, route source, and route state.

You can change **Output Route Source (Top Level Output)** to select an input for an output. A value of *0* disconnects the route. Check **Output Route State (Top Level Output)** after a change to see the reported result.

### Network and Timing

Use the **Network Management** page to review control network addressing. The **NETADP** subpage of the **System** page provides network adapter firmware details and network A and B address settings. The **Network Control** subpage of the **Module** page shows module network settings. The **Network Diagnostic** page shows switch link status and VLAN settings.

On the **Time Management** page, you can review the time source, UTC time, and external NTP server settings. Use the **Genlock Input** subpage of the **Frame Status** page to check reference presence, lock status, and video standard, or the **Reference** subpage of that same page to inspect reference source and generated sync settings.

### Faults and Recent Notifications

Use the **Notify** page and its **SFP Faults**, **Module Faults**, and **QSFP Faults** subpages to review fault status and notification settings.

On the **Traps** page, the **Recent Traps** table records received notifications with a timestamp, source IP address, and fault name. **Maximum Number of Traps** limits the number of retained entries; the default is *500*.
