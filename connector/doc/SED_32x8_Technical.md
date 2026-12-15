---
uid: Connector_help_SED_32x8_Technical
description: "Configure the SED 32x8 connector in DataMiner to route signals over GPIB, lock outputs, use confirmed routing, and monitor temperature and power."
---

# SED 32x8

## About

The SED 32x8 is a 32-input, 8-output signal routing matrix. This connector uses GPIB communication to poll the routing state, temperature, and power status of the device, and to send crosspoint changes.

The connector also exposes a routing interface that other DataMiner applications can use to request a route and receive a confirmed outcome. See [Route Requests From Other Applications](#route-requests-from-other-applications).

**Alarm monitoring** and **trending** can be enabled for parameters in the connector.

## Configuration

### Connections

#### GPIB Main Connection

This connector uses a GPIB connection and requires the following input during element creation:

GPIB CONNECTION:

- **I/O API**: Choose between SICL or VISA.

  - For **SICL** communication, use the format `lan[machineName]:gpib0,<busAddress>`, where:

    - `lan` is the SICL interface name in the IO configuration.
    - `machineName` is the IP address of the network GPIB interface.
    - `gpib0` is the remote SICL interface name.
    - `<busAddress>` is the GPIB bus address set on the device (range: 0 to 30).

  - For **VISA** communication, use the format `GPIB10::<busAddress>::INSTR`, where:

    - `GPIB10` is the VISA interface name.
    - `<busAddress>` is the GPIB bus address set on the device.
    - `INSTR` is a fixed string.

    Alternatively, you can use an alias defined in the Keysight Connection Expert application.

- **Device address**: The IP address and GPIB bus address of the device (default: `lan[machinename]:gpib0,1`).

To use route requests from other applications, you must use a SICL address, and the SICL library matching the bitness of the DataMiner process (`sicl32.dll` or `sicl64.dll`) must be installed on the DataMiner Agent. Otherwise, route requests are rejected.

## How to Use

The connector polls the routing state and the device status every 10 seconds.

### General Page

This page displays the following information:

- **Application Information**: The **Status Manager Health**, **Configuration Request Manager Health**, **Application Version Number**, **Configuration Table Version Number**, **Application ID**, and **Board Type** of the device.
- **Temperature Status**: The **Health Summary** and the status and reading of **Thermometer 1** to **Thermometer 3**.
- **Power Status**: The status and the 5 V, 12 V, and -5 V levels of **Power Supply 1** and **Power Supply 2**, and the status and voltage of the auxiliary 12 V supply.

In the **Debug** section, you can set **Debug Mode** to *Enabled* to show the **Route Recovery** page. This only changes the visibility of the page.

### Matrix View Page

This page displays the 32x8 routing matrix. Each output is connected to one input at a time.

In the matrix, you can:

- Connect an input to an output by clicking the corresponding crosspoint. This replaces the input that was previously connected to that output.
- Edit the labels of the inputs and outputs.
- Lock or unlock an output.

### Table View Page

This page contains the same information as the matrix in table format:

- **Inputs**: Lists the 32 inputs, with their **Number**, **Label**, and **Notes**.
- **Outputs**: Lists the 8 outputs, with their **Number**, **Label**, **State**, **Lock State**, **Notes**, and **Connected Input**. You can route a different input to an output by changing the **Connected Input** value.

Labels, notes, states, and lock states are stored in DataMiner only, as the device does not support these settings.

### Routing and Locking Rules

The following rules apply to routing changes made from the matrix, the tables, or an Automation script:

- When an output is locked, any routing request that targets that output is rejected. If a single request contains changes for both a locked and an unlocked output, the entire request is rejected and no command is sent to the device.
- Unlocking an output is always possible, and the routing state read from the device is always displayed, even if an output is locked.
- Output locks are applied by DataMiner only. They do not prevent other control systems or the device front panel from changing a route.
- Disconnecting an output is not supported by the device.
- A successful set in DataMiner does not guarantee that the device has switched. If the device refuses a change, e.g. because it is in local mode, this is logged in the element log. Check the matrix or the **Connected Input** value to confirm that the device has applied the change.

### Route Requests From Other Applications

Other DataMiner applications, such as Automation scripts, can send a route request to the connector using an InterApp message (`RouteRequest`, contract version 1) on parameter *9000000*. For each request, the connector sends the route to the device, reads the route back, and replies with one of the following outcomes:

- **Confirmed**: The device reports the requested route.
- **Mismatch**: The device reports a different route.
- **Rejected**: The request could not be executed, e.g. because the output is locked, the input or output is out of range, or the connection does not use a SICL address.
- **Busy**: Another route request or routing change is still in progress.
- **Unknown**: The outcome could not be determined, e.g. because of a timeout.

Before you send a request, check **Route Request Status** on the **Route Recovery** page: only send a request when the status is *Idle*. A request with outcome *Unknown* is never retried automatically, and the route may still change after the timeout. Always check the device state before you act on an *Unknown* outcome.

The result of the most recent request is displayed in **Last Route Result** on the **Route Recovery** page. This parameter raises an alarm with the reason when the device refuses the change (e.g. *Refused - Local Mode*), on a mismatch, or on an unknown outcome. It raises a warning when the connector did not send the request to the device.

> [!IMPORTANT]
> After an *Unknown* outcome, **Route Recovery Required** is set to *Yes*, which raises a major alarm, and the connector blocks all new route requests until an operator completes the recovery procedure. This block remains in place after an element restart.

### Route Recovery Page

This page is hidden by default. To show it, on the **General** page, set **Debug Mode** to *Enabled*.

Use this page to unblock route requests after an *Unknown* outcome:

1. Make sure no other system is switching the matrix.

1. Click **Probe Device...** next to **Route Recovery Probe**.

   The connector will query the current routes without changing them. The result will be displayed in **Route Recovery Probe Result**, and a one-time **Route Recovery Code** will be generated, which is valid for 90 seconds.

1. Reconcile the displayed routes with your operations team.

1. Enter the code in **Route Recovery Confirmation**.

   The connector will query the routes again. If nothing has changed, **Route Recovery Required** will return to *No*, **Last Route Result** will display *Recovered*, and **Route Request Status** will return to *Idle*.

If the code is wrong, has expired, or has already been used, or if the routes have changed, the block remains in place, and you need to run a new probe. The original request is never reported as successful. Afterwards, set **Debug Mode** back to *Disabled*.

## Notes

- The connector exposes serialized matrix parameters that can be used by a virtual router control connector to aggregate multiple SED 32x8 elements into a single combined routing topology. Routing requests received through these parameters are subject to the same lock checks.
- Since range 1.0.2.x, the **Outputs** table also displays the **State** and **Lock State** columns. If you use saved table layouts or integrations that depend on the column position, review them when you upgrade.
- No DataMiner Connectivity Framework (DCF) interfaces or connections are created by this connector.
