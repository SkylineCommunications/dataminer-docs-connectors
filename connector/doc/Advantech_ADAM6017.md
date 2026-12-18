---
uid: Connector_help_Advantech_ADAM6017
description: "Monitor the 8 analog inputs and control the 2 digital outputs of an Advantech ADAM-6017 module over Modbus/TCP, with per-channel power calculation."
---

# Advantech ADAM6017

## About

The **Advantech ADAM-6017** is an Ethernet-based data acquisition module with 8 analog input channels and 2 digital output channels. It is typically used to bring signals from sensors and transducers into a monitoring system and to switch external equipment.

This connector brings the module into DataMiner over **Modbus/TCP**, so that you can supervise sensor signals and operate equipment at remote or unmanned sites from the same place as the rest of your infrastructure.

## Key Features

- **Analog input monitoring**: Monitor the value and status of all 8 analog input channels, refreshed every second.

- **Remote input configuration**: Enable or disable channels, select the input range of each channel, set the integration time, and start zero and span calibration from DataMiner.

- **Per-channel power calculation**: Calculate a power value for each channel from its measured value and a capacity that you specify.

- **Digital output control**: View and switch the 2 digital outputs, with an optional inversion mode per output so that the displayed state matches your wiring logic.

## Use Cases

### Monitoring Sensor Signals at Remote Sites

**Challenge**: Analog signals from sensors and transducers at unmanned sites are often not visible in the central monitoring system, so a problem is only noticed when someone visits the site.

**Solution**: Connect the sensors at the site to the inputs of an ADAM-6017 and manage the module with this connector, so that every sensor reading is available in DataMiner.

**Benefit**: Operators see the sensor readings of the site together with the rest of the infrastructure and can react as soon as a value changes.

### Switching Equipment Remotely

**Challenge**: Switching external equipment at a remote site, such as a relay-driven device, requires local intervention.

**Solution**: The connector allows you to switch the two digital outputs of the module from DataMiner, and to invert the logic of each output to match how it is wired.

**Benefit**: Equipment connected to the digital outputs can be operated remotely, without a site visit.

## Technical Reference

### Prerequisites

- **Modbus/TCP connectivity**: The ADAM-6017 module must be reachable from the DataMiner Agent over Modbus/TCP.

> [!NOTE]
> For detailed technical information, refer to our [technical documentation](xref:Connector_help_Advantech_ADAM6017_Technical).
