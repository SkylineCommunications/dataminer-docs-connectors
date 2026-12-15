---
uid: Connector_help_VodafoneZiggo_B2B_CPE
description: Learn how to configure and use the VodafoneZiggo B2B CPE connector.
---

# Vodafone Ziggo B2B CPE

## About

The VodafoneZiggo B2B CPE connector enables monitoring of incomming messages of Ziggo external tool. It provides users with access to real-time data directly within DataMiner.

## Key Features

- **Server behavior**: By configuring the IP address, port and security password the connector creates a listening port on the configured IP and port. This enables the external tool to send messages to the connector via HTTP requests.
- **Real-time data**: Data retrieved is shown into a table and has an expiration period/max count. This will prevent stale entries.
- **Debug retrieved messages**: Retrieve data from the external tool is monitored to track down missed or incorrect messages. This pervents losing data and making sure the external tool can be verified.

## Technical Information

When you configure a DataMiner element using this connector, the main configuration needs to be performed add **General** page.

When everything on the **General** page is correctly configured the status **Connection Status** will indicate that the connector is listening to external requests. From that point onwards the connector will retrieve all messages send to the IP and port combination.

