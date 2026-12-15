---
uid: Connector_help_ETL_Systems_NGM-21
description: "Monitor and control the ETL Systems NGM-21 RF matrix in DataMiner, with crosspoint routing, labels, output locks, and chassis and card health."
---

# ETL Systems NGM-21

## About

This connector is used to monitor and control the ETL Systems NGM-21, a modular RF routing matrix that supports up to 256 inputs and 256 outputs. It allows you to route inputs to outputs, to label and lock ports, and to monitor the health of the chassis, power supplies, and input and output cards.

## Key Features

- **Matrix routing**: Route any input to any output from an interactive matrix or directly in a table, and undo the previous change on the device if needed.
- **Port labeling**: Assign labels to the inputs and outputs, which are synchronized with the device.
- **Output locking**: Lock outputs on the device so that no routing request from the matrix, the tables, or an Automation script can change them by mistake.
- **Hardware health monitoring**: Track the status of the power supplies, fans, temperatures, communication links, and every input and output card, with built-in alarm monitoring.
- **Dual CPU support**: Configure the IP address of both controller CPUs and switch the polling to the CPU that is in use.
- **Confirmed routing for automation**: Other DataMiner applications can send a route request to the connector and receive a reply that indicates whether the device has confirmed the requested route.

## Use Cases

### Centralized RF Routing

**Challenge**: Operators need to switch RF feeds quickly and reliably without opening the device's own web interface.

**Solution**: Use the matrix in DataMiner to set crosspoints, with labels that make every input and output immediately recognizable.

**Benefit**: Faster routing changes, managed from the same place as the rest of the signal chain.

### Protecting Critical Feeds

**Challenge**: A critical output must not be rerouted by mistake, whether by an operator or by an automated workflow.

**Solution**: Lock the output. Every routing request that targets a locked output is rejected, and a request that includes a locked output is not partially applied.

**Benefit**: Fewer service interruptions caused by accidental routing changes.

### Reliable Automated Switching

**Challenge**: An automated workflow must know for certain whether a route change has actually been applied before it continues.

**Solution**: Send the route request through the connector's routing interface. The connector reads the route back from the device and only reports success when the device confirms the requested route.

**Benefit**: Dependent actions only start when the routing is confirmed, and uncertain outcomes are reported instead of silently ignored.

### Proactive Hardware Monitoring

**Challenge**: A failing power supply, fan, or card in the matrix can go unnoticed until it causes an outage.

**Solution**: Monitor the chassis and card status in DataMiner and get an alarm as soon as a component reports a fault or loses communication.

**Benefit**: Hardware problems are detected early, so you can plan maintenance before the service is affected.

## Technical Reference

### Prerequisites

- **DataMiner version 10.4.0 (build 14003) or higher** is required.
- The device must be reachable via a serial connection. To use confirmed routing for automation, this must be a plain TCP/IP connection.

> [!NOTE]
> For detailed technical information, refer to our [technical documentation](xref:Connector_help_ETL_Systems_NGM-21_Technical).
