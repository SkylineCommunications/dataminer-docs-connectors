---
uid: Connector_help_GatesAir_ULXT-4T2_Technical
---

# GatesAir ULXT-4T2 Technical

## About

The GatesAir ULXT-4T2 connector monitors and controls a GatesAir ULXT-4T2 transmitter over SNMPv2. It presents transmitter, drive-chain, RF output, and DVB-T information, and provides selected transmitter and input controls.

## Configuration

### Connections

#### SNMP Connection - Main

This connector uses an SNMPv2 connection. Configure the following when creating the element:

- **IP address/host**: The transmitter's management IP address.
- **IP port**: The SNMP port of the transmitter (default: *161*).
- **Bus address**: Not required.
- **Get community string**: Use the read community string configured on the transmitter.
- **Set community string**: Use the write community string configured on the transmitter if you intend to use the connector's controls.

### Web Interface

The connector includes a link to the transmitter web interface, based on the element's polling IP address.

The web interface is only accessible when the client machine has network access to the product.