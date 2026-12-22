---
uid: Connector_help_Peplink_InControl
description: "Monitor Peplink devices managed in InControl2 or an InControl Appliance: WAN links, cellular, Starlink, SpeedFusion tunnels, usage, and events."
---

# Peplink InControl

## About

The Peplink InControl connector gives you a fleet-wide view of the Peplink devices managed in InControl2 or in an InControl Appliance. A single element shows every organization, group, device, WAN link, Starlink terminal, and SpeedFusion tunnel that your InControl client application can access, so you can spot connectivity problems and correlate them from DataMiner.

The connector only reads data. It does not change any device or InControl setting.

## Key Features

- **Fleet inventory**: View organizations, groups, and devices with their online state, model, firmware, CPU load, memory, temperature, licenses, and location.
- **WAN and cellular monitoring**: Follow the state of every WAN link, including the cellular carrier, signal quality, SIM details, and the most recent cause of a disconnection.
- **Starlink telemetry**: Track throughput, PoP ping latency and drop rate, obstruction, alignment, GPS, alerts, and software updates for each Starlink terminal connected to a Peplink device.
- **SpeedFusion visibility**: Monitor the state of SpeedFusion (PepVPN) peers, the round-trip time and packet loss of each tunnel, and the latest SpeedFusion score per profile.
- **WAN quality history**: Optionally trend latency and health check results per WAN link, using the original sample times reported by InControl.
- **Usage and availability**: View daily, monthly, hourly, and lifetime data usage per device, as well as device and internet availability.
- **Hardware sensors**: Check temperature, fan, power supply, and power input sensors.
- **Event log**: Collect the InControl event log, filtered by event type and keyword, with each event classified by category and state.
- **Controlled polling**: Set the interval of each data set, enable or disable it, or poll it immediately. A configurable request budget keeps the load on the InControl API under control.

## Use Cases

- **Monitor Starlink backhaul**: See how many WAN and Starlink links are down on each device, and use obstruction and PoP ping data to tell a dish problem from a network problem.
- **Follow SpeedFusion tunnels**: Get an alarm when a SpeedFusion peer disconnects, and check tunnel round-trip time and packet loss to find the degraded path.
- **Investigate an outage**: Combine the event log with the last down cause and time of each WAN link to see when and why a link went down.
- **Track data consumption**: Compare daily and monthly usage per device to identify unusual traffic.

## Technical Reference

### Prerequisites

- DataMiner 10.4.0/10.4.1 or higher.
- An InControl client application (client ID and client secret) with access to the organizations you want to monitor.
- HTTPS access from the DataMiner Agent to InControl2 or to your InControl Appliance.

> [!NOTE]
> For connection settings, polling configuration, and the default templates, refer to the [technical documentation](xref:Connector_help_Peplink_InControl_Technical).
