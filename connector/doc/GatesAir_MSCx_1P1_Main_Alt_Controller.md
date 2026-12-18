---
uid: Connector_help_GatesAir_MSCx_1P1_Main_Alt_Controller
description: "Monitor and control the GatesAir MSCx 1P1 Main Alt Controller in DataMiner, including 1+1 transmitter switchover, RF telemetry, power supplies, and traps."
---

# GatesAir MSCx 1P1 Main Alt Controller

> [!WARNING]
> Before deploying this connector, check the [GatesAir connector selection guide](xref:GatesAir_connector_selection) to select the best fit for your device and maximize compatibility.

The GatesAir MSCx 1P1 Main Alt Controller is designed for seamless broadcast transmission control, with redundancy to ensure uninterrupted operation.

## About

The **GatesAir MSCx 1P1 Main Alt Controller** (displayed as **Maxiva MSCx Main Alt** in the upper-right corner of the device web interface) manages 1+1 main and alternate broadcast transmitter redundancy to ensure uninterrupted on-air operation. It supports 1+1 transmitter configurations for verified models such as **UAXTE-2** and **VAXTE-6 M-A**.

This connector enables real-time monitoring and control of controller switchover logic, dual power supplies, Transmitter A and B RF telemetry, and SNMP event traps in DataMiner.

## Key Features

- **1+1 redundancy and switchover control**: Monitor switch state, remote/inhibit status, and controller health while configuring automatic or manual monitor modes, active transmitter routing, and RF switch timing.
- **Dual transmitter telemetry and control**: Track forward and reflected power, VSWR, frequency, and drive/PA/power supply statuses for both Transmitter A and Transmitter B, and adjust trip thresholds and power states remotely.
- **Power supply monitoring**: Supervise voltage readings and fault indicators across both controller power supplies.
- **SNMP trap management**: Receive, log, and manage device event traps with configurable retention limits, timeout monitoring, and granular per-event trap enablement.

## Use Cases

### Ensuring Uninterrupted Broadcast Transmission

**Challenge**: Hardware faults or power degradation on an active broadcast transmitter require immediate detection and switchover to a backup transmitter to avoid off-air time.

**Solution**: This connector continuously monitors controller switch states, transmitter forward/reflected power, VSWR, and subsystem fault summaries while capturing real-time SNMP traps.

**Benefit**: Operators gain immediate visibility into automatic or manual switchovers and can proactively resolve transmitter or power supply issues before broadcast continuity is affected.

### Centralized Transmitter and Trap Configuration

**Challenge**: Adjusting switchover trip thresholds, transmitter routing, or individual alarm trap settings directly on site controllers is time-consuming across distributed transmission sites.

**Solution**: The connector exposes system switching controls, transmitter trip/warning levels, and granular trap enablement toggles directly in DataMiner, alongside embedded access to the controller's web interface.

**Benefit**: Engineering teams can standardize redundancy behavior and manage transmitter operations remotely from a single interface.

## Technical Reference

### Device Identification

- **Displayed model name** (upper-right corner of the device web interface): Maxiva MSCx Main Alt
- **Verified observed model numbers**: UAXTE-2, VAXTE-6 M-A

### Prerequisites

- **SNMPv2 access** to the controller (default port *161*, default get community string *public*, default set community string *private*).
- **SNMP trap forwarding** configured on the device pointing to the DataMiner Agent IP address to receive real-time event traps (`1.3.6.1.4.1.43768.3.1.4.1.3.2.*`).
- **Network access** from the client machine to the controller IP address to use the embedded **Web Interface** page (`http://[Polling IP]/`).
