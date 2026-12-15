---
uid: Connector_help_ETL_Systems_21147_Technical
description: "Configure the ETL Systems 21147 connector in DataMiner to route 16 inputs to 2 outputs, manage labels and output locks, and monitor PSU status."
---

# ETL Systems 21147

## About

The ETL Systems 21147 is an RF routing matrix with 16 multiport inputs and 2 common-port outputs. This connector uses a serial connection to poll the routing status, port labels, power supply status, and version of the device. It allows you to route an input to each common port, to edit the port labels, to lock outputs in DataMiner, and to reboot the device.

**Alarm monitoring** and **trending** can be enabled for parameters in the connector.

## Configuration

### Connections

#### Serial Main Connection

This connector uses a serial connection and requires the following input during element creation:

SERIAL CONNECTION:

- **Interface connection**: Either a direct serial port, or the following settings when the device is reached through a serial-over-IP connection:

  - **IP address/host**: The polling IP or URL of the device or serial bridge.
  - **IP port**: The IP port of the device or serial bridge.

- **Bus address**: The bus address of the device (default: *A*).

The connector always uses *B* as the source address in the commands it sends. Make sure the address settings match the configuration of the device before you start making changes to routes or labels.

### Initialization

No additional configuration is needed after the element has been created. Once the element is running, wait until the version, routing status, and port labels have been retrieved, and verify that both common ports show the expected values before you make any changes.

## How to Use

The connector polls the routing status and the port labels every 10 seconds, and the device version every 2 minutes.

### General Page

This page displays the following information:

- **Version**: The version information returned by the device.
- **PSU 1 and 3** and **PSU 2 and 4**: The status of the power supply units, i.e. *OK* or *Fault*. A *Fault* value triggers a critical alarm when alarm monitoring is enabled.

The **Reboot** button restarts the device. This button does not ask for confirmation, and the device does not acknowledge the command. Communication will be interrupted until the device has finished rebooting.

### Matrix View Page

This page displays a matrix with the 16 multiport inputs (*Port 1* to *Port 16*) and the 2 common-port outputs (*Com 1* and *Com 2*). Each output is connected to one input at a time.

In the matrix, you can:

- Connect an input to an output by clicking the corresponding crosspoint. This replaces the input that was previously connected to that output.
- Edit the labels of the inputs and outputs.
- Lock or unlock an output.

### Table View Page

This page contains the **Multi Ports** table and the **Common Ports** table, which provide the same information as the matrix in table format.

The **Multi Ports** table lists the 16 inputs, with the following columns:

- **Number**: The number of the input, from 1 to 16.
- **Label**: The label of the input.
- **State**: Indicates whether the input is *Enabled* or *Disabled* in DataMiner.
- **Lock State**: Indicates whether the input is *Locked* or *Unlocked* in DataMiner.
- **Notes**: Free-text notes for the input.

The **Common Ports** table lists the 2 outputs, with the same columns as the **Multi Ports** table, extended with the **Connected Multi Port** column. This column displays the number of the input that is currently connected to the output, and you can edit it to route a different input to that output.

The **State**, **Lock State**, and **Notes** values are stored in DataMiner only. They are not sent to the device.

### Routing Rules

The following rules apply to all routing changes, regardless of whether you make them in the matrix, in the tables, or from an Automation script:

- You can only route inputs 1 to 16. Disconnecting an output is not supported by the device, so a request to disconnect an output is rejected.
- When an output is locked in DataMiner, any routing request that targets that output is rejected and logged in the element log. If a single request contains changes for both a locked and an unlocked output, the entire request is rejected and no command is sent to the device.
- Unlocking an output is always possible.
- The routing status read from the device is always displayed, even if an output is locked. An output lock in DataMiner does not prevent other control systems or the device front panel from changing the route.

After you change a route, check the **Connected Multi Port** value or the matrix to confirm that the device has applied the change. A successful set in DataMiner does not guarantee that the device has switched.

### Label Rules

A label must contain 1 to 4 characters. Only the digits *0-9*, the uppercase letters *A-Z*, and the hyphen (*-*) are allowed. A label that does not meet these rules is rejected and is not sent to the device.

### Invalid Device Responses

If the device returns an incomplete or invalid response, the connector logs the rejection and keeps the last valid routing status, labels, and PSU status. In that case, the displayed values may no longer reflect the current state of the device until a valid response is received.

## Notes

- The connector does not detect the firmware version of the device and does not adapt its commands to it. The label commands are based on the E016 firmware command set.
- No DataMiner Connectivity Framework (DCF) interfaces or connections are created by this connector.
