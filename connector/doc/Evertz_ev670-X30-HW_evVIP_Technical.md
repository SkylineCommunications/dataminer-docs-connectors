---
uid: Connector_help_Evertz_ev670-X30-HW_evVIP_Technical
description: "Configure Evertz evVIP connections, fault notifications, and optional polling, and use its input monitoring and multiviewer output controls."
---

# Evertz ev670-X30-HW evVIP Technical

## About

The Evertz ev670-X30-HW evVIP connector monitors and configures the evVIP multiviewer application through SNMP.

This page describes the setup and monitoring pages for connector version 1.2.0.2.

## Configuration

### Connections

The connector defines **SNMP Connection** and **SNMP Connection - Redundant**. It supports SNMPv2 and SNMPv3, not SNMPv1.

For each connection, configure the following settings during element creation:

- **IP address/host**: The device's management IP address or hostname for that connection.
- **IP port**: The device's SNMP port, normally *161*. The connector does not override the standard port.

For SNMPv2, set **Get community string** and **Set community string** to the values configured on the device. The standard defaults are *public* and *private*, respectively. For SNMPv3, configure the security settings to match the device.

### Redundancy

The connector supports redundant polling. To use it, configure the main and redundant connections with the corresponding management addresses of the same device.

### Monitoring Availability and Optional Polling

On the **General** page, check the **License Status**. On the **System** page, review **Standard Monitoring** and **Advanced Monitoring** to determine which monitoring functions the device makes available.

On the **System Data Port** page, the **System Data Port Monitor Polling Status** parameter is by default *Disabled*. To prevent polling problems, only enable this parameter after confirming that the device firmware reliably supports the polling of the table.

On the **Advanced Loudness** page, the **Audio Loudness Polling Status** parameter also defaults to *Disabled*. Set it to *Enabled* to retrieve loudness measurements if the device supports them.

### Fault Notifications

To have the device send SNMP traps to the DataMiner Agent, go to the **System** page and configure its **Trap Destination** settings. Allow trap traffic through the network and enable the notifications you need on the relevant monitoring pages.

On the **Traps** page, set **Trap Descriptions Location** to the path of the device's trap description XML file on the DataMiner Agent. The connector reads this file before processing received traps; an empty or inaccessible path prevents that processing.

**Max Traps** limits the retained trap log entries and defaults to *100*.

### Web Interface

The **Web Interface** page opens the device's web interface.

The web interface is only accessible when the client machine has network access to the product.

## How to Use

### Device and System Health

Use the **General** page to review product identity, serial number, MAC address, license status, and input and output counts.

The **System** page provides data port settings, system mode, reference selection, and restart controls. The **System Monitor** page shows CPU and memory usage, temperatures, fan status, power measurements, and storage information. The **System Notify** page shows system and data port faults and CPU monitoring thresholds.

### Input Identification and Configuration

On the **Video Input Control** page, use **Custom Description (Input Control)** to give inputs recognizable names in the related input tables. This page also provides input port and video settings.

Use the **Audio Input Control** page for audio settings and channel shuffling, the **ANC Input Control** page for accompanying data settings, and the **Input Properties Control** page for additional input properties.

The **UMD Control** page provides under-monitor display settings and the **Dynamic Input** table.

### Picture, Audio, and Delivery Monitoring

On the **Input Monitor** page, review received ports, bandwidth, video standard, packet sequence errors, arrival timing, latency, and failover counts for the relevant streams.

Use the **Video Notify** page to check video loss, frozen pictures, black pictures, and motion detection. The **Video Monitoring Control** table allows you to adjust detection and reset durations, the picture area checked, and freeze and black detection settings.

On the **Audio Notify** page, you can review channel level loss, excessive audio, and silence faults, along with audio group faults. Use the monitoring controls to adjust detection and reset durations.

In the **Video Notify**, **Audio Notify**, and **Advanced Notify** tables, each row identifies an input; individual fault states appear in the columns.

The **Input Control** page provides separate video, audio, and ANC delivery notification controls and fault tables.

### Captions and Other Program Information

Use the **Advanced Notify** page to review caption and text loss, picture level faults, timecode faults, format mismatches, and SCTE 104 program and advertising cue events.

The **Advanced Notify Control** page provides the related picture level, caption, text, ancillary data, timecode, video, and SCTE 104 monitoring settings. Enable only the checks appropriate to the content carried by each input.

### Loudness

On the **Advanced Loudness** page, use **Audio Loudness Control** to configure loudness and silence thresholds, detection durations, reset durations, and integration time. The **Audio Loudness** table shows measurements when loudness polling is enabled.

Use the **Advanced Loudness Notify** page to review the associated fault states.

### Multiviewer Outputs

On the **Output Control** page, use **Layout List (Layout Control)** to review the device's available layouts and **Current Layout (Layout Control)** to select an existing layout. The connector does not provide a layout editor.

This page also includes the output resolution, rotation, color settings, refresh rate, output state, and video and audio IP destinations.

The **Output Encoder** page provides compressed output settings, including bitrate and the device's UDP, HLS, YouTube, RIST, and SRT output controls. Availability depends on the device configuration.

### Network Ports, Timing, and Discovery

On the **System Data Port** page, you can inspect optical transceiver voltage, temperature, and received optical power. Link status, link speed, errors, and total bitrate are available when system data port monitoring is enabled.

Use the **PTP Control** page to review clock identity, synchronization status, timing message counters, and PTP settings. The **System Time Management** page shows the NTP status, server settings, time source, and global timer settings.

The **NMOS Control** page provides registry settings and registration status.

### Recent Notifications

On the **Traps** page, review **Traps Log**, **Last Received Trap**, and **Trap Status**.

The **Trap Timeout** parameter controls the timeout used to assess trap reception.
