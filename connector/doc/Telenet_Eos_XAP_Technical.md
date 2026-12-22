---
uid: Connector_help_Telenet_Eos_XAP_Technical
description: "Configure the Telenet Eos XAP connector and use its HTTP connection to manage device settings and monitor set-top box connectivity and power state."
---

# Telenet Eos XAP

## About

The Telenet Eos XAP connector communicates with EOS XAP set-top boxes over HTTP. It supports remote-control actions and device configuration, and monitors broker connectivity, power state, and the auto standby timer.

## Configuration

### Connections

#### HTTP Connection - Main

This connector uses an HTTP connection and requires the following input during element creation:

- **IP address/host**: The HTTP gateway host used for XAP requests.
- **IP port**: The gateway port (default: *443*).
- **Device address**: The device address (default: *false*).

## How to Use

### General

The **General** page lets you control remote keys and view or configure the HDMI output resolution.

- **Press Key**: Select a key to trigger the corresponding action on the set-top box.
- **HDMI Resolution**: Displays the current HDMI output resolution and lets you set a new resolution.

Starting from connector version 1.0.0.2, the page also includes the following status parameters:

- **Broker Status**: Shows whether the set-top box is connected to its broker. A disconnected or unavailable status triggers a warning by default.
- **Power State**: Shows whether the set-top box is operational or in active standby. You can configure alarm levels in an alarm template. An unavailable state triggers a warning by default.
- **Auto Standby Timer**: Shows the auto standby timer in seconds.
- **Refresh Status**: Requests an update of the broker status, power state, and auto standby timer.

The status values are also refreshed every 12 hours. If the HTTP request fails, the data is invalid, or the status is unrecognized, the corresponding value is shown as *N/A*.

### Settings

- **Set-Top Box ID**: Identifies the EOS XAP set-top box.
- **Video Stream URL**: Allows you to check and specify the URL for the video stream of the set-top box.

## Notes

Supported firmware: 5.3.5
