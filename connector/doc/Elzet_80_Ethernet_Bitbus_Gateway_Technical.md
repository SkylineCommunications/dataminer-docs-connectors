---
uid: Connector_help_Elzet_80_Ethernet_Bitbus_Gateway_Technical
description: Configure and use the Elzet 80 Ethernet Bitbus Gateway connector to monitor and control a CCU 7456 controller.
---

# Elzet 80 Ethernet Bitbus Gateway

## About

The Elzet 80 Ethernet Bitbus Gateway connector monitors and controls a CCU 7456 redundancy controller through the gateway's BAPI TCP connection.

## Configuration

### Connection

Configure the IP address or host of the gateway and the TCP port when creating the element. The default port is *8044*. The bus address is disabled.

### Initialization

On the **General** page, configure:

- **Node ID**: The BitBus station address of the CCU converter, from 1 to 240.
- **Redundancy Mode**: The installed configuration, from 1+1 through 6+1.
- **Download Memory 1**, **Download Memory 2**, **Upload Memory 1**, and **Upload Memory 2**: The two decimal bytes of each download and upload memory address. All four bytes must be configured, using values from 0 to 255.
- **Addressing Mode**: In 2+1 through 6+1 modes, the connector detects logical or physical status addressing when no choice is saved. You can also select an addressing mode manually. A manual selection is retained even if the device rejects a request. In 1+1 mode, this parameter displays N/A.

## How to Use

### General Page

**Polling Status** indicates whether polling or a device command encountered a problem. Consult the element log for details.

The connector polls on a 10-second timer. If a command or handle closure is still active, the timer tick is skipped.

### Transmitters Page

The **Transmitters** table contains one row for each main transmitter and one for Reserve B. It displays the operation mode, fault, warning, local/remote, selected, and RF availability states. Use **Operation Mode** to request an On or Off state.

### Controller Page

The **Controller** page displays the automatic mode and controller status. Use **Automatic Mode** and **Reserve Assignment** to request changes. Each accepted write is followed by a readback.

## Notes

- In 2+1 through 6+1, the **Selected** display is derived from the reserve assignment; it does not independently establish the physical antenna position.
- Values may show N/A when a query is rejected, fails, or reports an unavailable state. A transmitter or controller in Local mode displays its local state while the affected remaining values show N/A.
- In 1+1 mode, transmitter operation writes use the last published reserve assignment to select the role target. An unavailable assignment blocks the write, and an external switch may make the published assignment stale. Verify the role-target behavior on the target system.

## Web Interface

The web interface is only accessible when the client machine has network access to the product.
