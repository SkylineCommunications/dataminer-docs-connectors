---
uid: Connector_help_Advantech_ADAM6017_Technical
description: "Configure the Advantech ADAM6017 connector's Modbus/TCP connection and use its analog input, power calculation, and digital output pages."
---

# Advantech ADAM6017

## About

The Advantech ADAM-6017 is a data acquisition module with 8 analog input channels and 2 digital output channels.

This connector uses Modbus/TCP to poll the module for the analog input values, the channel status, the input range of each channel, the integration time, and the state of the digital outputs. It sends configuration changes, calibration commands, and output commands to the module, and it calculates a power value for each analog input channel.

## Configuration

### Connections

#### Serial Connection - Main

This connector uses a serial connection over TCP/IP and requires the following input during element creation:

- **IP address/host**: The polling IP of the ADAM-6017 module.
- **IP port**: The Modbus/TCP port of the module, which is *502* unless it has been changed on the device. This port has no default value in the connector, so you need to specify it.
- **Bus address**: Not used.

### Initialization

To have the connector calculate the power of an analog input channel, specify the **Capacity** of that channel on the [Main View page](#main-view-page). As long as no capacity is specified, the **Power** of the channel is displayed as *N/A*.

## How to Use

The analog input values, the channel status, and the state of the digital outputs are polled every second. The integration time, the channel status, and the input range of each channel are polled every minute.

### Main View Page

This page provides an overview of the module:

- For **DO 0** and **DO 1**, the **User Value** of the digital output (*Active* or *Not Active*). See [Digital Output page](#digital-output-page).
- For each analog input channel (**Channel 0** to **Channel 7**), the **Status** (*Enabled* or *Disabled*), the **Value**, the **Capacity**, and the **Power**.

You can set the **Capacity** of each channel on this page. The capacity is stored by DataMiner and is kept when the element restarts.

The connector calculates the **Power** of each channel as **Capacity** × (**Value** / 4). The power is displayed as *N/A* when the channel is disabled or when no capacity has been specified. The capacity and power are trended.

### Analog Input Page

This page allows you to configure the analog inputs of the module:

- **Integration Time**: Select *50 ms (60 Hz Power)* or *60 ms (50 Hz Power)*, depending on the frequency of the local power grid.
- **Zero Calibration** and **Span Calibration**: Start the zero or span calibration of the module. Before you click **Zero Calibration**, apply 0 V or 0 mA (depending on the input range) to channel 0 of the module. Before you click **Span Calibration**, apply the maximum voltage or current of the input range to channel 0. For the full calibration procedure, refer to the documentation of the device.

For each analog input channel (**Channel 0** to **Channel 7**), the page shows the following parameters:

- **Status**: Enable or disable the channel. When a channel is disabled, its **Value** is displayed as *Disabled*.
- **Input Range**: Select the input range of the channel: *0 - 20mA*, *4 - 20mA*, *-150mV - 150mV*, *-500mV - 500mV*, *-1V - 1V*, *-5V - 5V*, or *-10V - 10V*.
- **Value**: The value of the channel, scaled to the selected input range. For example, with the range *4 - 20mA*, the value is shown in mA between 4 and 20, and with the range *-500mV - 500mV*, it is shown in mV between -500 and 500. The connector does not display a unit for this value.

### Digital Output Page

For each digital output (**DO 0** and **DO 1**), this page shows the following parameters:

- **Real State**: The physical state of the output on the module (*Active* or *Not Active*).
- **Inversion Mode**: Select *Normal* or *Invert*. This setting is stored by DataMiner and is not sent to the module.
- **User Value**: The logical state of the output. With **Inversion Mode** set to *Normal*, the user value is equal to the real state. With *Invert*, it is the opposite of the real state.

When you set the **User Value**, the connector switches the physical output, taking the inversion mode into account. For example, if the inversion mode is *Invert* and you set the user value to *Active*, the output on the module is set to *Not Active*.

## Notes

In the element, the **Capacity** parameters are labeled *Capcity Ch 0* to *Capcity Ch 7*, and the **Inversion Mode** parameters are labeled *Invertion Mode DO 0* and *Invertion Mode DO 1*.
