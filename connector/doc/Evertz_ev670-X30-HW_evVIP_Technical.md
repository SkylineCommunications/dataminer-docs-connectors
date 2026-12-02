---
uid: Connector_help_Evertz_ev670-X30-HW_evVIP_Technical
description: Configure Evertz evVIP connections, fault notifications, and optional polling, and use its input monitoring and multiviewer output controls.
---

# Evertz ev670-X30-HW evVIP Technical

## About

The [Evertz ev670-X30-HW evVIP](xref:Connector_help_Evertz_ev670-X30-HW_evVIP) connector monitors and configures the evVIP multiviewer application through SNMP. This page describes the setup and monitoring pages for connector version 1.2.0.2.

## Configuration

### Connections

The connector defines **SNMP Connection** and **SNMP Connection - Redundant**. It supports SNMPv2 and SNMPv3, not SNMPv1.

For each connection, configure the following settings during element creation:

- **IP address/host**: The device's management IP address or hostname for that connection.
- **IP port**: The device's SNMP port, normally *161*. The connector does not override the standard port.
- **Bus address**: Not required.

For SNMPv2, set **Get community string** and **Set community string** to the values configured on the device. The standard defaults are *public* and *private*, respectively. For SNMPv3, configure the security settings to match the device.

### Redundancy

The connector supports redundant polling. To use it, configure the main and redundant connections with the corresponding management addresses of the same device.

### Monitoring Availability and Optional Polling

On **General**, check **License Status**. On **System**, review **Standard Monitoring** and **Advanced Monitoring** to determine which monitoring functions the device makes available.

**System Data Port Monitor Polling Status**, on **System Data Port**, defaults to *Disabled*. The parameter help warns of polling problems with this information. Enable it only after confirming that the device firmware supports polling the table reliably.

**Audio Loudness Polling Status**, on **Advanced Loudness**, also defaults to *Disabled*. Set it to *Enabled* to retrieve loudness measurements when the device supports them.

### Fault Notifications

Configure the device's **Trap Destination** settings on **System** to send SNMP traps to the DataMiner Agent monitoring it. Allow trap traffic through the network and enable the notifications you need on the relevant monitoring pages.

On **Traps**, set **Trap Descriptions Location** to the path of the product's trap-description XML file on the DataMiner Agent. The connector reads this file before processing received traps; an empty or inaccessible path prevents that processing.

**Max Traps** limits the retained trap log entries and defaults to *100*.

### Web Interface

The **Web Interface** page opens the device's web interface.

The web interface is only accessible when the client machine has network access to the product.

## How to Use

### Device and System Health

Use **General** to review product identity, serial number, MAC address, license status, and input and output counts.

**System** provides data port settings, system mode, reference selection, and restart controls. **System Monitor** shows CPU and memory usage, temperatures, fan status, power measurements, and storage information. **System Notify** shows system and data port faults and CPU monitoring thresholds.

### Input Identification and Configuration

On **Video Input Control**, use **Custom Description (Input Control)** to give inputs recognizable names in the related input tables. This page also provides input port and video settings.

Use **Audio Input Control** for audio settings and channel shuffling, **ANC Input Control** for accompanying data settings, and **Input Properties Control** for additional input properties.

**UMD Control** provides under-monitor display settings and the **Dynamic Input** table.

### Picture, Audio, and Delivery Monitoring

On **Input Monitor**, review received ports, bandwidth, video standard, packet sequence errors, arrival timing, latency, and failover counts for the relevant streams.

Use **Video Notify** to check video loss, frozen pictures, black pictures, and motion detection. **Video Monitoring Control** lets you adjust detection and reset durations, the picture area checked, and freeze and black detection settings.

On **Audio Notify**, review channel-level loss, excessive audio, and silence faults, along with audio group faults. Use the monitoring controls to adjust detection and reset durations.

In the displayed video, audio, and advanced notification tables, each row identifies an input; individual fault states appear in the columns.

**Input Control** provides separate video, audio, and ANC delivery notification controls and fault tables.

### Captions and Other Program Information

Use **Advanced Notify** to review caption and text loss, picture level faults, timecode faults, format mismatches, and SCTE 104 program and advertising cue events.

**Advanced Notify Control** provides the related picture level, caption, text, ancillary data, timecode, video, and SCTE 104 monitoring settings. Enable only the checks appropriate to the content carried by each input.

### Loudness

On **Advanced Loudness**, use **Audio Loudness Control** to configure loudness and silence thresholds, detection durations, reset durations, and integration time. The **Audio Loudness** table shows measurements when loudness polling is enabled.

Use **Advanced Loudness Notify** to review the associated fault states.

### Multiviewer Outputs

On **Output Control**, use **Layout List (Layout Control)** to review the device's available layouts and **Current Layout (Layout Control)** to select an existing layout. The connector does not provide a layout editor.

This page also provides output resolution, rotation, color settings, refresh rate, output state, and video and audio IP destinations.

**Output Encoder** provides compressed output settings, including bitrate and the device's UDP, HLS, YouTube, RIST, and SRT output controls. Availability depends on the device configuration.

### Network Ports, Timing, and Discovery

On **System Data Port**, inspect optical transceiver voltage, temperature, and received optical power. Link status, link speed, errors, and total bitrate are available when system data port monitoring is enabled.

Use **PTP Control** to review clock identity, synchronization status, timing message counters, and PTP settings. **System Time Management** provides NTP status, server settings, time source, and global timer settings.

**NMOS Control** provides registry settings and registration status.

### Recent Notifications

On **Traps**, review **Traps Log**, **Last Received Trap**, and **Trap Status**. **Trap Timeout** controls the timeout used to assess trap reception.
