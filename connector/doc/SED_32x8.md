---
uid: Connector_help_SED_32x8
description: "Monitor and control the SED 32x8 GPIB switch matrix in DataMiner, with crosspoint routing, output locks, confirmed routing, and health status."
---

# SED 32x8

## About

The SED 32x8 is a 32-input, 8-output signal routing matrix. This connector uses GPIB communication to monitor and control the SED 32x8, giving you real-time visibility on routing, temperature, and power, and protecting critical outputs against accidental changes.

## Key Features

- **Matrix routing**: View and control the full 32x8 routing matrix from an interactive matrix display or directly in a table.
- **Output locking**: Lock an output in DataMiner so that no routing request from the matrix, the tables, or an Automation script can change it by mistake.
- **Confirmed routing for automation**: Other DataMiner applications can send a route request to the connector and receive a reply that indicates whether the device has confirmed the requested route.
- **Temperature monitoring**: Track the status and readings of the three device thermometers.
- **Power monitoring**: Monitor both power supplies and the auxiliary 12 V supply, with built-in alarm monitoring.
- **Device information**: Check the application version, configuration table version, and manager health at a glance.

## Use Cases

### Centralized Monitoring and Control

**Challenge**: Broadcast engineers need a centralized way to monitor and control signal routing across a 32x8 matrix without manual on-site intervention.

**Solution**: Deploy the SED 32x8 connector in DataMiner to provide a live matrix view and full remote control over signal routing.

**Benefit**: Reduces the need for physical access to the device, enabling faster routing changes and improving operational efficiency.

![Matrix view allowing users to monitor and control signal routing](~/connector/images/SED_32x8_MatrixView.png)

![Tables with the inputs and outputs used in the matrix view](~/connector/images/SED_32x8_TableView.png)

### Protecting Critical Feeds

**Challenge**: A critical output must not be rerouted by mistake, whether by an operator or by an automated workflow.

**Solution**: Lock the output in DataMiner. Every routing request that targets a locked output is rejected, and a request that includes a locked output is never partially applied.

**Benefit**: Fewer service interruptions caused by accidental routing changes.

### Reliable Automated Switching

**Challenge**: An automated workflow must know for certain whether a route change has actually been applied before it continues.

**Solution**: Send the route request through the connector's routing interface. The connector reads the route back from the device and only reports success when the device confirms the requested route. If the device refuses the change, an alarm shows the reason.

**Benefit**: Dependent actions only start when the routing is confirmed, and uncertain outcomes are reported instead of silently ignored.

### Early Detection of Issues

**Challenge**: Operations teams need to be alerted to potential hardware failures caused by overheating or power anomalies before they result in signal loss.

**Solution**: Use the temperature and power supply status monitoring capabilities of the connector to continuously track device health.

**Benefit**: Early detection of thermal or power issues allows proactive maintenance and minimizes unplanned downtime.

![Page with temperature and power status information](~/connector/images/SED_32x8_Status.png)

## Technical Reference

### Prerequisites

- **DataMiner version 10.5.0 [CU12] or higher** is required.
- A **GPIB interface** is required to establish communication with the device. To use confirmed routing for automation, the connection must use a SICL address.

> [!NOTE]
> For detailed technical information, refer to our [technical documentation](xref:Connector_help_SED_32x8_Technical).
