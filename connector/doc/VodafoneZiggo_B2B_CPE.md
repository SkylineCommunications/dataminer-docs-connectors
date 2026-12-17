---
uid: Connector_help_VodafoneZiggo_B2B_CPE
description: "Learn how to configure the VodafoneZiggo B2B CPE connector to receive, monitor, and display incoming messages from the Ziggo external tool."
---

# Vodafone Ziggo B2B CPE

## About

The VodafoneZiggo B2B CPE connector enables monitoring of incoming messages from the Ziggo external tool. It provides users with access to real-time data directly within DataMiner.

## Key Features

- **Connect with ease**: Bring messages from the Ziggo external tool into DataMiner, so you can monitor them alongside your other operational data.
- **Stay up to date**: View incoming messages in a table, with an expiration period and maximum entry count to keep the information current.
- **Troubleshoot with confidence**: Monitor received messages to help spot missing or incorrect data and verify what the external tool is sending.

## Technical Information

When you configure a DataMiner element using this connector, configure the IP address, port, and security password on the **General** page. The connector will create a listening port on the configured IP and port, enabling the external tool to send messages to the connector via HTTP requests.

When everything on the **General** page is correctly configured, the **Connection Status** will indicate that the connector is listening to external requests. From that point onward, the connector will retrieve all messages sent to the IP and port combination.
