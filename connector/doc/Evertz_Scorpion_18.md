---
uid: Connector_help_Evertz_Scorpion_18
description: Monitor Evertz Scorpion 18 chassis health, optical signals, route status, and device faults to support reliable media transport.
---

# Evertz Scorpion 18

## About

The Evertz SCORPION-X18 is a modular media processing platform that carries video, audio, and data across fiber and IP networks. Its interchangeable modules support signal conversion, processing, and routing within the chassis.

The **Evertz Scorpion 18** connector helps you keep this platform ready for production by bringing chassis health, optical signal conditions, route status, and device faults into one view. You can investigate missing signals and identify hardware that needs attention without checking each component separately.

## Key Features

- **Chassis Health at a Glance**: Check power supplies, fans, module status, and module temperatures to identify hardware issues that could affect media transport.

- **Optical Signal Visibility**: Inspect optical power, input signal presence, and video presence and rate on supported channels to narrow down missing or weak signals.

- **Route Management and Verification**: Review input and output availability, change an output's source, and check the reported route state to confirm the connection inside the chassis.

- **Component-Level Fault Tracking**: View frame, module, and optical transceiver faults alongside recent device notifications to identify the affected component and follow fault and recovery events.

## Use Cases

### Investigate a Missing Video Feed

**Challenge**: A feed passing through a SCORPION-X18 is missing, and you need to determine whether the problem involves the incoming signal, an optical connection, or the route inside the chassis.

**Solution**: Use the connector to check signal and video presence, inspect optical power, and review the affected output's route source and state.

**Benefit**: Narrow the investigation to the relevant signal or connection, reducing time spent checking unrelated parts of the platform.

### Keep a Shared Media Chassis Ready for Production

**Challenge**: A single SCORPION-X18 can support multiple media feeds, so a power, cooling, or module fault can put more than one feed at risk.

**Solution**: Review power supply and fan status, module temperatures, and component faults. Use recent device notifications to see which faults have appeared or cleared.

**Benefit**: Identify the hardware that needs attention and prioritize maintenance to help avoid wider disruption.

## Technical Reference

### Prerequisites

- **An Evertz SCORPION-X18 with SNMP access** is required to read device status. Available measurements depend on the installed modules and optical transceivers.

- **Network access and SNMP credentials** are required for monitoring. Write access is needed only when you use the connector's configuration controls.

- **DataMiner 10.4.0.0 (build 14003) or later** is required for connector version 1.0.0.3.

> [!NOTE]
> For connection settings, redundant polling, and guidance on the monitoring pages, refer to the [technical documentation](xref:Connector_help_Evertz_Scorpion_18_Technical).
