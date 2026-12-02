---
uid: Connector_help_TAG_Video_Systems_MCM-9000
description: Monitor and control TAG MCM-9000 video services, channels, events, layouts, and mosaic output from DataMiner.
---

# TAG Video Systems MCM-9000

## About

The TAG Video Systems MCM-9000 connector integrates TAG MCM-9000 systems with DataMiner. It provides centralized monitoring and control of MPEG-2 and H.264 video sources across the MCM-9000 system or stack.

## Key Features

- **Centralized system monitoring**: View device, licensing, network, service, PID, and event information from one DataMiner element.

- **Real-time event processing**: Receive SNMP traps and display channel and system events as they occur.

- **Service and channel management**: Scan channels, monitor channel status, configure channel parameters, and manage scheduled events.

- **Mosaic output control**: Configure output streams, layouts, channel positions, and encoder states from DataMiner.

- **Visualization options**: Display the device web interface and use an available Visio file to view the mosaic stream.

## Use Cases

### Monitor Video Service Health

**Challenge**: Operators need to detect service, PID, and channel issues across a distributed MCM-9000 system.

**Solution**: Use the connector to monitor services, PIDs, system events, channel events, and channel status in DataMiner.

**Benefit**: Operators gain a unified view of video health and can identify issues before they affect viewers.

### Manage Mosaic Workflows

**Challenge**: Configuring mosaic outputs and layouts requires access to multiple device-level controls.

**Solution**: Use the connector to manage output streams, layouts, channel positions, and encoders directly from DataMiner.

**Benefit**: Operators can adjust visual monitoring workflows from a centralized interface.

### Monitor Stacked Systems

**Challenge**: A stacked MCM-9000 deployment contains information from multiple devices that must be monitored consistently.

**Solution**: Connect to any MCM-9000 device in the stack and let the connector aggregate system information through the main device.

**Benefit**: Operators can monitor the full stack without creating separate elements for every device.

## Technical Reference

### Prerequisites

- **Network access** is required between the DataMiner Agent and the MCM-9000 system.

- **Valid MCM-9000 credentials** are required to authenticate API requests.

- **VLC Media Player** is required on the client computer to display the HTTP Live Stream.

> [!NOTE]
> For detailed technical information, refer to the [technical documentation](xref:Connector_help_TAG_Video_Systems_MCM-9000_Technical).
