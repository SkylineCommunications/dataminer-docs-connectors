---
uid: Connector_help_Advantech_ADAM6060
description: Monitor six digital inputs and control six relay outputs of an Advantech ADAM-6060 module over Modbus/TCP with DataMiner.
---

# Advantech ADAM6060

## About

The Advantech ADAM6060 connector monitors and controls an Advantech ADAM-6060 Ethernet I/O module with six digital inputs and six relay outputs. It polls the module over Modbus/TCP and lets operators switch the relay outputs from DataMiner.

Each input and output channel has a configurable inversion mode, so the user value shown in DataMiner can follow the logical signal convention of the site rather than the raw contact state.

## Key Features

- **Digital input monitoring**: View the real state and the user value of six digital input channels.

- **Relay output monitoring**: View the real state and the user value of six relay output channels.

- **Remote output control**: Switch each relay output on or off from the element interface.

- **Per-channel inversion**: Set each input and output channel to *Normal* or *Invert* mode to match the site's signal convention.

- **Alarm-ready channel states**: Real states, user values, and inversion modes are monitored parameters, so they can be used in alarm templates.

## Use Cases

### Monitoring field contacts

**Challenge**: Operators need to see the state of remote field contacts, such as door contacts or equipment alarm relays, from a central monitoring system.

**Solution**: The connector polls the six digital inputs of the ADAM-6060 and shows their state in DataMiner.

**Benefit**: Contact changes are visible and can raise alarms alongside the rest of the monitored infrastructure.

### Controlling remote equipment

**Challenge**: Equipment at an unmanned site needs to be switched on, off, or reset without a site visit.

**Solution**: Operators switch the ADAM-6060 relay outputs through the connector's output controls.

**Benefit**: Remote actions are performed from the same DataMiner interface that is used for monitoring.

### Normalizing inverted signals

**Challenge**: Some installations wire contacts so that an active condition is reported as an open contact.

**Solution**: Set the channel's inversion mode to *Invert*.

**Benefit**: The user value always shows the logical state of the signal, regardless of the wiring.

## Technical Reference

### Prerequisites

- **Network access**: The DataMiner Agent hosting the element must be able to reach the ADAM-6060 over TCP/IP.

- **Modbus/TCP**: The module must accept Modbus/TCP requests addressed to unit ID *1*.

### DataMiner Compatibility

From connector version 1.1.0.4 onward, all QActions are written in C#. The connector no longer uses JScript QActions, which reached end of life in DataMiner 10.7. For more information, see [Software support lifecycles](https://docs.dataminer.services/dataminer/Reference/Software_support_life_cycles.html#dataminer-107).

### Configuration

#### Serial Connection - IP Connections

This connector uses a serial connection over TCP/IP and requires the following input during element creation:

- **IP address/host**: The polling IP of the ADAM-6060.
- **IP port**: The Modbus/TCP port of the ADAM-6060, e.g., *502*. The connector does not set a default port.
- **Bus address**: Not required. Keep the default value, *false*.

#### Initialization

No additional configuration is required after element creation. After startup, the connector sets every inversion mode that has no value to *Normal*.

### How to Use

The connector reads the state of all inputs and relay outputs with a single Modbus/TCP request every 500 ms. Channels are numbered V0 to V5. The **Main View** page and the **General** page both show all channel parameters.

#### Digital Inputs

- **Real State IL V0** to **Real State IL V5**: The state reported by the module, either *Active* or *Not Active*.
- **User Value IL V0** to **User Value IL V5**: The real state after the inversion mode is applied.
- **Inversion Mode IL V0** to **Inversion Mode IL V5**: Set to *Normal* to show the real state unchanged, or to *Invert* to show the opposite state. The user value is recalculated immediately when the mode changes.

#### Relay Outputs

- **Real State OL V0** to **Real State OL V5**: The relay state reported by the module, either *Active* or *Not Active*.
- **User Value OL V0** to **User Value OL V5**: The logical output value. Set this value to switch the relay. In *Invert* mode, setting the user value to *Active* switches the relay off, and setting it to *Not Active* switches the relay on.
- **Inversion Mode OL V0** to **Inversion Mode OL V5**: Set to *Normal* or *Invert*. The connector keeps the current user value and switches the relay to match the new mode.

> [!WARNING]
> Changing the inversion mode of an output immediately switches the physical relay on the module. Check that the connected equipment can safely change state before you change an output inversion mode.
