---
uid: Connector_help_GatesAir_MSCx_DD_Dual_Drive_Controller
description: "Monitor and control the GatesAir MSCx DD Dual Drive Controller in DataMiner, including dual-drive switching, RF telemetry, ATSC modulation, and SNMP traps."
---

# GatesAir MSCx DD Dual Driver Controller

> [!WARNING]
> Before deploying this connector, check the [GatesAir connector selection guide](xref:GatesAir_connector_selection) to select the best fit for your device and maximize compatibility.

This connector monitors information from the GatesAir MSCx Dual Drive Controller. This controller is a multisystem control platform that extends the redundancy capabilities of GatesAir transmitters.

## About

The **GatesAir MSCx DD Dual Drive Controller** (displayed as **Maxiva MSCx DualDrive** in the upper-right corner of the device web interface) is a multisystem control platform that manages dual-drive exciter and intermediate power amplifier (IPA) redundancy for GatesAir broadcast transmitters. It supports dual-drive transmitter configurations for verified models such as **VAXTE-6** and **VAXTE-8R37**.

This connector enables real-time monitoring and control of exciter/IPA switchover logic, transmitter RF and cooling telemetry, ATSC modulator and SFN timing parameters, event logs, and SNMP traps in DataMiner.

## Key Features

- **Dual-drive switching and transmitter control**: Monitor and configure exciter and IPA switch positions and automatic/manual switch modes, alongside transmitter power control, frequency, and remote enable state.
- **RF, power amplifier, and cooling telemetry**: Track forward and reflected power, VSWR, reflection factor, PA voltage and current, transmitter and coolant temperatures, coolant flow rate, and subsystem fault/warning summaries.
- **ATSC modulator and SFN monitoring**: Configure and supervise ATSC inputs, transport stream packet/error counters, network signaling, and Single Frequency Network (SFN) delay and synchronization metrics.
- **Event log and SNMP trap management**: Track device event log counts and receive real-time SNMP traps with configurable retention limits, timeout monitoring, and granular per-event trap enablement.

## Use Cases

### Maintaining Dual-Drive Exciter and IPA Redundancy

**Challenge**: Faults in a transmitter's drive chain or power amplifier stage can degrade or interrupt broadcast output if operators cannot immediately see active drive routing or switch to a backup drive path.

**Solution**: This connector continuously polls drive chain, PA, power supply, cooling, and RF output health alongside exciter and IPA switch states and real-time SNMP fault traps.

**Benefit**: Operators gain immediate visibility into automatic or manual drive-chain switchovers and can quickly isolate faults before on-air transmission is impacted.

### Centralized Transmitter and ATSC Modulator Supervision

**Challenge**: Managing transmitter power levels, ATSC input selection, SFN delay parameters, and individual alarm trap configurations across remote transmitter sites requires logging into separate device web interfaces.

**Solution**: The connector consolidates transmitter controls, ATSC modulator and input monitoring, event log counters, and trap enablement controls into a single DataMiner element, with embedded access to the controller's web interface.

**Benefit**: Broadcast engineering teams can standardize dual-drive configurations and troubleshoot RF, cooling, or modulation issues remotely from DataMiner.

## Technical Reference

### Device Identification

- **Displayed model name** (upper-right corner of the device web interface): Maxiva MSCx DualDrive
- **Verified observed model numbers**: VAXTE-6, VAXTE-8R37

> [!NOTE]
> On some dual-drive installations, the device's **Model Number** parameter may be blank or reflect an associated transmitter model; only **VAXTE-6** and **VAXTE-8R37** are verified observed model numbers for this controller.

### Prerequisites

- **SNMP access** to the controller (default port *161*, default get community string *public*, default set community string *private*).
- **SNMP trap forwarding** configured on the device pointing to the DataMiner Agent IP address to receive real-time event traps.
- **Network access** from the client machine to the controller IP address to use the embedded **Web Interface** page (`http://[Polling IP]/`).
