---
uid: Connector_help_Arista_Manager
description: Monitor and manage Arista switches in DataMiner, from interface health and traffic flows to multicast, timing, and capture configuration, all from a single view.
---

# Arista Manager

## About

The Arista Manager connector brings Arista network switches into DataMiner. It gives you a complete view of the health, traffic, and configuration of each switch, and it lets you make common network changes directly from DataMiner, without logging in to the switch itself.

## Key features

- **Complete switch visibility**: Follow the status, load, and traffic of every port, together with the overall condition of the switch, such as processor load, temperature, cooling, power, and storage.

- **Traffic and network insight**: See how your network is behaving, including connected neighbors, addresses, routes, VLANs, and traffic statistics, so you can quickly understand where traffic is flowing.

- **Alarms and event history**: Receive device notifications and system messages in DataMiner, and search through them to find what happened and when.

- **Multicast and timing monitoring**: Keep an eye on multicast group membership and on timing (PTP) status, which are essential for media and broadcast networks.

- **Traffic capture and distribution control**: Set up monitoring sessions, tap aggregation, and traffic flow rules from DataMiner to copy, filter, and direct traffic to your analysis tools.

- **Changes made from one place**: Enable or disable ports, clear counters, manage multicast groups, and adjust timing settings without leaving DataMiner.

## Use cases

### Keeping a media network healthy

**Challenge**: In broadcast and media facilities, a single faulty port or overloaded switch can interrupt a live signal. Engineers often discover problems only after the impact is visible.

**Solution**: Arista Manager continuously tracks port status, traffic rates, and the physical condition of each switch, and raises alarms in DataMiner when values move outside the expected range.

**Benefit**: You detect and locate issues earlier, often before they affect the service, and reduce the time needed to find the root cause.

### Controlling traffic capture for troubleshooting

**Challenge**: Capturing traffic for analysis normally requires an engineer to log in to the switch and change its configuration manually, which is slow and prone to mistakes.

**Solution**: With Arista Manager, you can create and remove monitoring sessions, manage tap aggregation connections, and update traffic filtering rules directly from DataMiner.

**Benefit**: Operators can quickly start and stop traffic captures in a controlled way, which speeds up troubleshooting and lowers the risk of configuration errors.

### Supporting timing and multicast workflows

**Challenge**: Media networks rely on accurate timing and correct multicast distribution. A misbehaving timing source or a missing multicast group is hard to spot from device-level tools.

**Solution**: Arista Manager shows the timing (PTP) status and the multicast membership of the switch alongside its other health information, and lets you adjust the relevant settings from DataMiner.

**Benefit**: You have one place to verify and correct timing and multicast behavior, which helps keep signals synchronized and correctly routed.

## Technical reference

### Prerequisites

- **Network access to the switch** is needed for DataMiner to retrieve information from it. The switch must be reachable over both SNMP and HTTP(S).

- **Switch credentials** are required to retrieve data and to make changes on the switch. You can enter them in the element or manage them centrally with the DataMiner Credential Manager.

- **SNMP and traps or syslog forwarding to DataMiner** are required if you want to receive device notifications and system messages.

> [!NOTE]
> For detailed technical information, refer to our [technical documentation](xref:Connector_help_Arista_Manager_Technical).
