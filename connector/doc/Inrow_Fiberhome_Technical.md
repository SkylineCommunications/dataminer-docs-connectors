---
uid: Connector_help_Inrow_Fiberhome_Technical
description: "Configure and use the Inrow Fiberhome connector in DataMiner, including SNMP connection setup, device settings, and available monitoring pages."
---

# Inrow Fiberhome

## About

This connector communicates with the Inrow Fiberhome in-row cooling unit over SNMP. It monitors unit operation, environmental readings, alarms, and equipment status, and it allows you to configure settings.

## Configuration

### Connections

#### SNMP Connection

The connector uses an SNMPv2 connection. Configure the following settings when creating the element:

- **IP address/host**: The management address of the device.
- **IP port**: The SNMP destination port.
- **Bus address**: The address required by the element's SNMP connection settings.
- **SNMP community strings**: Credentials with read access for monitoring and write access for the connector's read/write settings.

## How to Use

### General Page

This page shows standard SNMP system information, including the system description, uptime, contact, name, and location.

### Settings Page

Use this page to review and change device settings. These include:

- Return, supply, and remote temperature setpoints
- Humidity and high/low temperature and humidity alarm setpoints
- Device state
- Local operation
- Delayed start

Group-related settings include temperature/humidity control mode, group/network operation, communication addresses, group and backup unit counts, unit rotation mode and cycle, feedback parameter type, and selected operating options.

Only parameters defined as writable by the connector can be set. Whether a change is accepted depends on the device and the SNMP credentials.

### System Page

This page contains system operating settings and two tables:

- **System**: Indexed system records, including the unit's system values and readings.
- **Electricity**: Indexed daily electricity values, reported in kWh by the connector.

### Fan Page

The **Fan** table lists indexed fans and their speed feedback fault status, displayed as **Normal** or **Fault**.

### Indoor Unit Page

This page shows indoor unit state and operating mode, together with indoor, supply air, and return air temperature and humidity readings. It also exposes running-time counters, supply voltage, fan speeds, and other unit operating values.

### Outdoor Unit Page

This page shows outdoor unit fault and maintenance indicators, including humidifier overrun, condensate high-water protection, filter maintenance, ammeter communication, and Power B status.

The **Outdoor Unit** table provides indexed outdoor unit readings, including water temperature and fan speed, alongside status values.

### Sensors Page

This page shows sensor and environmental alarms, including high/low temperature and humidity, supply air temperature limits, return and supply air sensor faults, drainage, and differential air pressure sensor status. Alarm states are represented as **Normal** or **Fault** where defined by the connector.

### Cabinet Page

This page contains two indexed tables:

- **Cabinet Air Supply Exp**: Cabinet temperature and humidity and temperature/humidity sensor fault status.
- **Pump Cabinet**: Pump cabinet information, including fluorine pump speed and available pump status values.
