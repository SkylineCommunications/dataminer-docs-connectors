---
uid: Connector_help_ETL_Systems_21147
description: "Monitor and control the ETL Systems 21147 16x2 RF matrix in DataMiner, with crosspoint routing, port labels, output locks, and PSU status."
---

# ETL Systems 21147

## About

This connector is used to monitor and control the ETL Systems 21147, an RF routing matrix with 16 multiport inputs and 2 common-port outputs. It allows you to route any input to either output, to label and lock ports, and to keep an eye on the power supply status of the device.

## Key Features

- **Matrix routing**: Select the multiport input for each common port from an interactive matrix or directly in a table.
- **Port labeling**: Assign short labels to the inputs and outputs, which are written to the device and read back on every poll.
- **Output locking**: Lock a common port in DataMiner so that no routing request from the matrix, the tables, or an Automation script can change it by mistake.
- **Power supply monitoring**: Track the status of the power supply units, with built-in alarm monitoring when a PSU reports a fault.

## Use Cases

### Centralized RF Routing

**Challenge**: Operators need to switch RF feeds quickly without opening the device's own control software.

**Solution**: Use the matrix in DataMiner to select the input for each common port, with labels that make every port immediately recognizable.

**Benefit**: Faster and more reliable routing changes, managed from the same place as the rest of the signal chain.

### Protecting Critical Feeds

**Challenge**: A critical feed must not be rerouted by mistake, whether by an operator or by an automated workflow.

**Solution**: Lock the relevant common port in DataMiner. Every routing request that targets a locked output is rejected and logged, and no command is sent to the device.

**Benefit**: Fewer service interruptions caused by accidental routing changes.

### Power Supply Fault Detection

**Challenge**: A failing power supply in the matrix can go unnoticed until it causes an outage.

**Solution**: Monitor the PSU status in DataMiner and get an alarm as soon as a power supply reports a fault.

**Benefit**: Hardware problems are detected early, so you can plan maintenance before the service is affected.

## Technical Reference

### Prerequisites

- **DataMiner version 10.4.0 (build 14003) or higher** is required.
- The device must be reachable via a serial connection, either directly or through a serial-over-IP bridge.

> [!NOTE]
> For detailed technical information, refer to our [technical documentation](xref:Connector_help_ETL_Systems_21147_Technical).
