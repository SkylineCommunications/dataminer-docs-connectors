---
uid: Connector_help_Evertz_3080IPX-128-25G
description: "Monitor and control the Evertz 3080IPX-128-25G IP routing switch in DataMiner, including ports, multicast routes, timing, hardware health, and link alarms."
---

# Evertz 3080IPX-128-25G

## About

The Evertz 3080IPX-128-25G is a high-capacity IP routing switch that moves live video, audio, and data streams across 10G and 25G connections in broadcast facilities. This DataMiner connector brings the health, traffic, and routing status of the switch into DataMiner, so your team can see at a glance what is flowing through the network and whether the device is in good shape.

## Key Features

- **Live multicast route visibility**: See which streams are active, where they come from, where they go, and how much bandwidth they use, without logging in to the device.

- **Port-level insight**: Follow the status and activity of every port, and choose which ports you want to track, so you focus on the connections that matter.

- **Connected device overview**: Find out which neighboring devices are linked to each port, making it easier to understand how the switch fits into the wider network.

- **Link and signal problem reporting**: Get notified of fabric link and user-defined problems as they occur, so issues are noticed early.

- **Timing configuration and monitoring**: Review and adjust the synchronization (PTP) settings of the switch to keep your facility in step.

- **Hardware health at a glance**: Keep an eye on power supplies, fans, temperatures, and overall health faults to catch hardware problems before they cause an outage.

## Use Cases

### Keeping Live Streams Under Control

**Challenge**: In a busy IP facility, operators need to know quickly whether a stream is routed correctly and how much of the available bandwidth it uses. Checking this on the device itself is slow and does not scale.

**Solution**: DataMiner shows the multicast routes of the switch, including their sources, destinations, and bandwidth, together with the status of the ports that carry them.

**Benefit**: Operators find routing problems faster and can spot overloaded links before they affect the signal.

### Early Warning for Hardware and Link Issues

**Challenge**: A failing fan, power supply, or network link can go unnoticed until it affects the production.

**Solution**: The connector reports hardware status, temperatures, and link problems in DataMiner, where they can trigger alarms and notifications for the right people.

**Benefit**: Your team can act before a small issue becomes an outage, which reduces downtime and protects your on-air quality.

## Technical Info

> [!NOTE]
> For detailed technical information, refer to our [technical documentation](xref:Connector_help_Evertz_3080IPX-128-25G_Technical).
