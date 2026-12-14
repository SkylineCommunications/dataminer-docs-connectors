---
uid: Connector_help_ELTI_TERX_Series
description: "Monitor ELTI TERX transmitter changeover systems over SNMP, including device state, RF power, VSWR, power supplies, and safety inputs."
---

# ELTI TERX Series

## About

The **ELTI TERX Series** connector integrates ELTI TERX digital TV transmitter systems into DataMiner over SNMP. TERX transmitters are typically deployed in a **changeover (redundancy) setup**, in which two transmitting devices and a reserved device are supervised by the changeover controller (ECOS) of the system, which decides which device feeds the antenna.

The connector polls the TERX system and shows, in one element, the mode, RF connection, and state of each device, the power supplies, the safety inputs, the cooling data, and the summary warnings and alarms. It also lets operators drive the changeover from DataMiner. Through two additional SNMP connections to the TERX exciters, it reads their forward and reflected power and transmit frequency, and calculates the VSWR of each exciter.

## Key Features

- **Supervise the changeover system**: Monitor the system's operating status, including how its transmitters are operating and whether the reserved device is on standby or has taken over for one of them.
- **Operate the changeover remotely**: Configure the system remotely and control the operation of its transmitters and reserved device.
- **Track RF performance per exciter**: Monitor the performance of each exciter, including its output and transmission quality.
- **Watch power supplies, safety inputs, and cooling**: Monitor the system's power, safety, and cooling status, and identify faults that may affect reliable operation.
- **Integrated web interface**: Go to the web interface of the device directly from the DataMiner element.

## Use Cases

### Knowing Which Transmitter Is on Air at a Remote Site

**Challenge**: At an unmanned transmitter site, a changeover to the reserved device can go unnoticed until the next site visit, leaving the network without redundancy in the meantime.

**Solution**: The connector shows the RF connection, state, and mode of each transmitting device and of the reserved device, whether the reserved device has taken over the role of device 1 or device 2, and the summary warnings and alarms of the system.

**Benefit**: Operators see immediately that a switchover has happened, which device is now on the antenna, and which device needs attention.

### Following the Antenna Match of Each Exciter

**Challenge**: A gradual change in the reflected power of a transmitter is hard to notice from the controller status alone, because the controller status does not include the reflected power.

**Solution**: Through the connections to the exciters, the connector reads the forward and reflected power of each exciter and calculates its VSWR.

**Benefit**: The VSWR of each exciter is available as a value in DataMiner, so a change over time becomes visible instead of being noticed only when the system reports a fault.

## Technical Reference

### Prerequisites

- **DataMiner version**: 10.3.0/10.3.1 or higher.
- **SNMP connectivity**: The TERX system (changeover controller) and each TERX exciter must be reachable via SNMP from the DataMiner Agent.
- **Web interface access**: To use the **Web Interface** page, the client machine must have network access to the device.

> [!NOTE]
> For detailed technical information, refer to our [technical documentation](xref:Connector_help_ELTI_TERX_Series_Technical).
