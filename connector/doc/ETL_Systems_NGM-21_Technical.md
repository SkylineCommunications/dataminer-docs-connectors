---
uid: Connector_help_ETL_Systems_NGM-21_Technical
description: "Configure the ETL Systems NGM-21 connector in DataMiner to route signals, manage labels and output locks, and monitor chassis and card status."
---

# ETL Systems NGM-21

## About

The ETL Systems NGM-21 is a modular RF routing matrix that supports up to 256 inputs and 256 outputs. This connector uses a serial connection to poll the crosspoints, labels, lock states, matrix configuration, and chassis and card status of the device, and to send routing, label, and lock commands.

The connector also exposes a routing interface that other DataMiner applications can use to request a route and receive a confirmed outcome. See [Route Requests From Other Applications](#route-requests-from-other-applications).

**Alarm monitoring** and **trending** can be enabled for parameters in the connector.

## Configuration

### Connections

#### Serial Main Connection

This connector uses a serial connection and requires the following input during element creation:

SERIAL CONNECTION:

- **Type of port**: *TCP/IP* is recommended. A direct serial port or UDP can also be used, but in that case route requests from other applications are rejected.

  For a TCP/IP connection:

  - **IP address/host**: The polling IP of the device. Use a numeric IP address if you want to use route requests from other applications.
  - **IP port**: The data port of the device. The device documentation lists *4000* as the default data port.
  - **Timeout of a single command**: At least *2500* ms is recommended.

  For a direct serial connection, the default settings are *19200* baud, *8* data bits, *1* stop bit, no parity, and no flow control.

- **Bus address**: The bus address of the device (default: *65*, range: *65* to *80*).

Do not enable TLS on this connection. Route requests from other applications are only accepted over plain TCP.

#### SNMP Connection

This connector also defines a Simple Network Management Protocol (SNMP) connection, which requires the following input during element creation:

SNMP CONNECTION:

- **IP address/host**: The polling IP of the device.

SNMP Settings:

- **Port number**: The port of the connected device (default: *161*).
- **Get community string**: The community string used when reading values from the device (default: *public*).
- **Set community string**: The community string used when setting values on the device (default: *public*).

### Initialization

After you create the element:

1. On the **Configuration** page, click **Polling IP Config...** and enter the IP address of **CPU 1** and, if applicable, **CPU 2**.

1. Set **CPU in Use** to the CPU that is currently active on the device.

   The connector will poll the device via the IP address of the selected CPU.

1. On the **Configuration** page, check that **Matrix Inputs** and **Matrix Outputs** match the size of the device. If they do not, adjust the values and click **Change Size**.

1. Wait until the crosspoints, labels, and lock states have been retrieved, and verify them on the **Matrix View** page before you make any routing changes.

## How to Use

The connector polls the crosspoints and the status of the device every 30 seconds. The lock states, labels, and configuration are polled every minute.

### General Page

This page displays the **Version** of the device and the matrix configuration reported by the device: **Matrix Type Code**, **Number of Modules**, **Matrix Size**, **Number of Inputs**, **Number of Outputs**, and **Module Address**.

### Matrix View Page

This is the default page of the element. It displays the matrix with the device crosspoints. Each output is connected to one input at a time.

In the matrix, you can:

- Connect an input to an output by clicking the corresponding crosspoint. This replaces the input that was previously connected to that output.
- Edit the labels of the inputs and outputs.
- Lock or unlock an output.

Above the matrix, the following buttons are available:

- **Undo**: Undoes the previous routing change on the device. You will be asked to confirm this action. The time of the last undo operation is displayed next to the button.
- **Reset Labels**: Resets the labels on the device to their default factory values.

### Table View Page

This page contains the same information as the matrix in table format:

- **Output Settings**: Lists the outputs, with their **Output Setting Alias Text** (label), **Locking** state, and **Connected Input**. You can edit the label, lock or unlock the output, and route a different input to the output by changing the **Connected Input** value.
- **Input Settings**: Lists the inputs with their **IP Alias Text** (label), which you can edit.

### Status Page

This page displays the **Input Card Status Table** and the **Output Card Status Table**. For each card, these tables show the module address, the communication state (including *Card Absent*), the summary alarm, the PSU and amplifier status, the PSU and amplifier voltages, and the temperature.

### Alarm Page

This page displays the status of the master controller: **Master - PSU 1**, **Master - PSU 2**, **Master - Communication Link**, and **Master - Summary Alarm**.

The **Chassis Status Table** on this page shows the communication and monitoring state, the CPU temperature, and the status, fan state, fan speed, and temperature of both power supplies.

### Configuration Page

On this page, you can:

- Configure the size of the matrix with **Matrix Inputs** and **Matrix Outputs** (up to *256* each), and apply it with **Change Size**. **Configured Matrix Size** displays the current size.
- Open the **Polling IP Configuration** subpage, where you can configure the IP address of **CPU 1** and **CPU 2**, select the **CPU in Use**, and view the **Subnet Mask**.
- Show or hide the **Route Recovery** page with the **Debug** toggle button. This only changes the visibility of the page.

### Web Interface Page

This page displays the web interface of the device. The client machine has to be able to access the device. If it cannot, the web interface will not be displayed.

### Routing and Locking Rules

The following rules apply to routing changes made from the matrix, the **Output Settings** table, or an Automation script:

- When an output is locked, any routing request that targets that output is rejected and logged. If a single matrix request contains changes for both a locked and an unlocked output, the entire request is rejected.
- When you lock or unlock an output, the command is sent to the device. The **Locking** value only changes once the device reports the new lock state, which can take up to one minute.
- A successful set in DataMiner does not guarantee that the device has switched. Check the matrix or the **Connected Input** value to confirm that the device has applied the change.

### Route Requests From Other Applications

Other DataMiner applications, such as Automation scripts, can send a route request to the connector using an InterApp message (`RouteRequest`, contract version 1) on parameter *9000000*. For each request, the connector sends the route to the device over a dedicated TCP connection, reads the route back, and replies with one of the following outcomes:

- **Confirmed**: The device reports the requested route.
- **Mismatch**: The device reports a different route.
- **Rejected**: The request could not be executed, e.g. because the output is locked, the input or output is out of range, or the connection is not a plain TCP connection.
- **Busy**: Another route request or operation is already in progress.
- **Unknown**: The outcome could not be determined, e.g. because of a timeout.

Only one route request is handled at a time. Before you send a request, you can check **Route Request Status** on the **Route Recovery** page: only send a request when the status is *Idle*. A request with outcome *Unknown* is never retried automatically.

> [!IMPORTANT]
> After an *Unknown* outcome, the connector blocks all new route requests until an operator completes the recovery procedure. This block remains in place after an element restart.

### Route Recovery Page

This page is hidden by default. To show it, on the **Configuration** page, set **Debug** to *Enabled*.

Use this page to unblock route requests after an *Unknown* outcome:

1. Stop any dependent activity and verify with your operational process that no earlier routing command is still pending on the device.

   If you cannot verify this, do not continue.

1. Check **Recovery State** and **Incident and Intended Route**.

1. Click the **Read Only Recovery Probe** button.

   The connector will query the current route of the affected output without changing it. The result will be displayed in **Observed Recovery Baseline**, and a **Single Use Confirmation Code** will be generated.

1. Compare the observed route with the intended route.

1. Within 90 seconds, enter `RECONCILED:<code>:NO-PENDING-COMMANDS` in **Explicit Recovery Acknowledgment**, replacing `<code>` with the displayed confirmation code.

   The connector will query the route again. If nothing has changed, **Last Recovery Result** will display *OperatorBaselineAccepted*, **Recovery State** will display *No Active Incident*, and **Route Request Status** will return to *Idle*.

If the code expires or the acknowledgment is rejected, run a new probe. Recovery does not change routes or locks, and it does not confirm the original request. Afterwards, set **Debug** back to *Disabled*.

## Notes

- No DataMiner Connectivity Framework (DCF) interfaces or connections are created by this connector.
