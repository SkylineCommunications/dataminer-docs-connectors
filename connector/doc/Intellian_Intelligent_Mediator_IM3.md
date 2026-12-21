---
uid: Connector_help_Intellian_Intelligent_Mediator_IM3
description: "Monitor Intellian Intelligent Mediator IM3 multi-antenna fleets, GEO and MEO primary statistics, BUC RF telemetry, and software versions in DataMiner."
---

# Intellian Intelligent Mediator IM3

## About

The Intellian Intelligent Mediator IM3 coordinates multi-antenna satellite communications across Geostationary Earth Orbit (GEO) and Medium Earth Orbit (MEO) constellations. This DataMiner connector communicates with the mediator over its HTTP/HTTPS REST API to bring antenna fleet availability, primary antenna coordinates, active tracking BUC telemetry, and software partition versions into a single view.

By polling antenna status continuously and querying BUC RF health dynamically only for antennas that are actively tracking, the connector gives you real-time operational visibility across your satellite ground infrastructure without manual device checks.

## Key Features

- **Multi-antenna fleet overview**: Monitor total and working antenna counts alongside per-antenna fault state, operation state, role, signal level, target satellite name and orbit type, and tracking status.
- **GEO and MEO primary antenna statistics**: Automatically identify the primary GEO and MEO antennas and display their GPS latitude and longitude in signed decimal degrees.
- **Active tracking BUC telemetry**: Dynamically retrieve RF output power, transmit state, attenuation, and operating temperature for active, tracking GEO and MEO antennas.
- **Mediator and ACU version visibility**: Track the mediator model, active system partition, kernel version, filesystem version, and Antenna Control Unit (ACU) main firmware version.
- **Embedded web interface access**: Open the Intellian Intelligent Mediator IM3 web interface directly from the DataMiner element card when network access is available.

## Use Cases

### Centralized GEO and MEO Antenna Fleet Monitoring

**Challenge**: Managing multiple GEO and MEO antennas behind an IM3 mediator makes it difficult to spot antenna faults, role changes, or degraded signal levels across orbits in real time.

**Solution**: Poll the mediator antenna inventory every minute to display **Total Antennas**, **Working Antennas**, and per-antenna fault, role, orbit, and tracking details in the **Antenna Table**, while highlighting primary GEO and MEO antenna positions on the **Statistics** page.

**Benefit**: You gain immediate visibility into antenna availability and primary tracking assignments from a single interface, helping you detect faults and verify tracking health faster.

### Active Tracking BUC Health Verification

**Challenge**: Querying BUC RF parameters manually during live GEO or MEO satellite tracking slows down link diagnostics, while polling inactive antennas produces misleading telemetry.

**Solution**: Whenever an antenna is both active and tracking on GEO or MEO, the connector automatically retrieves its BUC RF output power, transmit state, attenuation, and temperature, and resets stale values to *N/A* when no antenna is actively tracking.

**Benefit**: You can verify transmit behavior and RF performance on live links immediately without misinterpreting telemetry from idle or standby antennas.

### Software Partition and ACU Firmware Auditing

**Challenge**: Tracking which software partition is running across mediators and matching it with ACU main firmware versions requires logging into each unit individually.

**Solution**: Collect the **Active Partition**, **Kernel Version**, **Filesystem Version**, and ACU **Firmware Version** automatically on the **Software Version** page.

**Benefit**: You can audit deployed mediator and ACU software versions centrally before and after maintenance windows.

## Technical Reference

### Prerequisites

- **DataMiner 10.4.0.0 - 14003** (10.4.0/10.4.1) or higher.

> [!NOTE]
> For detailed configuration instructions and usage information, refer to the [technical documentation](xref:Connector_help_Intellian_Intelligent_Mediator_IM3_Technical).
