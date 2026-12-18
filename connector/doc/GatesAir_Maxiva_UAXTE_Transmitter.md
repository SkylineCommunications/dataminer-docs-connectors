---
uid: Connector_help_GatesAir_Maxiva_UAXTE_Transmitter
description: "Monitor GatesAir Maxiva UAXTE transmitters in DataMiner over SNMP, including status, input settings, trap configuration, and ATSC3 modulator details."
---

# GatesAir Maxiva UAXTE Transmitter

> [!WARNING]
> Before deploying this connector, check the [GatesAir connector selection guide](xref:GatesAir_connector_selection) to select the best fit for your device and maximize compatibility.

This connector monitors information from the GatesAir Maxiva UAXTE Transmitter. This is a compact, air-cooled **TV transmitter** that provides over-the-air delivery in the UHF spectrum and retrieves information regarding different aspects of the system.

## About

This connector monitors information from the GatesAir Maxiva UAXTE Transmitter. This is a compact, air-cooled **TV transmitter** that provides over-the-air delivery in the UHF spectrum and retrieves information regarding different aspects of the system.

## Compatible Models

You can use this connector for devices with model numbers containing **VAXTE-6**, **UAXTE-2**, **UAXTE-1P-C**, or **UAXTE-3P-C**, and identified as **Maxiva XTE** in the upper-right corner of the device web interface.

Available parameters and controls depend on the installed options, modulation standard, and firmware. Not every feature is available on every model.

## Configuration

### Connections

#### SNMP Connection - Main

This connector uses a Simple Network Management Protocol (SNMP) connection and requires the following input during element creation:

- **IP address/host**: The polling IP or URL of the destination.
- **IP port**: The IP port of the destination.
- **Get community string**: The community string used when reading values from the device (default: *public*).
- **Set community string**: The community string used when setting values on the device (default: *private*).

### Web Interface

The web interface is only accessible when the client machine has network access to the product.

## How to Use

### General Page

This page contains general information about the device. This is similar to other GetsAir connectors.

This page contains two subpages with information related to **System Control** and **Trap Configuration**.

### Input Status Page

This page contains information about the inputs present on the device. On the **Input Settings** subpage, you can manage the input properties.

### ATSC3 Modulator Page

This page contains information about ATSC3. Subpages are available with more specific information about **L1**, **Network**, and **Configuration**.
