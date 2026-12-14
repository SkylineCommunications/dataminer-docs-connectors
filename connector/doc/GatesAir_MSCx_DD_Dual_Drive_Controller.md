---
uid: Connector_help_GatesAir_MSCx_DD_Dual_Drive_Controller
---

# GatesAir MSCx DD Dual Driver Controller

> [!WARNING]
> Before deploying this connector, check the [GatesAir connector selection guide](xref:GatesAir_connector_selection) to select the best fit for your device and maximize compatibility.

This connector monitors information from the GatesAir MSCx Dual Drive Controller. This controller is a multisystem control platform that extends the redundancy capabilities of GatesAir transmitters.

## About

### Version Info

| Range                | Key Features     | Based on     | System Impact     |
|----------------------|------------------|--------------|-------------------|
| 1.0.0.x [SLC Main]   | Initial version  | -            | -                 |

### Product Info

| Range     | Supported Firmware     |
|-----------|------------------------|
| 1.0.0.x   | 01.00.0024             |

### System Info

| Range     | DCF Integration     | Cassandra Compliant     | Linked Components     | Exported Components     |
|-----------|---------------------|-------------------------|-----------------------|-------------------------|
| 1.0.0.x   | No                  | Yes                     | -                     | -                       |

## Configuration

### Connections

#### SNMP Main Connection

This connector uses a Simple Network Management Protocol (SNMP) connection and requires the following input during element creation:

SNMP CONNECTION:

- **IP address/host**: The polling IP or URL of the destination.
- **IP port**: The IP port of the destination.

SNMP Settings:

- **Get community string**: The community string used when reading values from the device (default: *public*).
- **Set community string**: The community string used when setting values on the device (default: *private*).

### Web Interface

The web interface is only accessible when the client machine has network access to the product.

## How to use

The element contains generic parameters and configuration on the **General** page, while the **Status** page displays KPIs for the overall **System**, **Power**, **Output**, and **Drive Chain**.
