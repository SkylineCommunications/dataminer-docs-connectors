---
uid: Connector_help_Hikvision_DS-9664NI-M8_NVR
description: Monitor a Hikvision DS-9664NI-M8 network video recorder, its disks, and the online and recording state of every connected camera channel.
---

# Hikvision DS-9664NI-M8 NVR

## About

The **Hikvision DS-9664NI-M8 NVR** connector monitors a Hikvision network video recorder and the camera channels connected to it. It combines the recorder's **SNMP** data (device status, CPU, memory, disks) with its **ISAPI HTTP** interface (camera channel inventory and state), so operators can see at a glance whether the recorder is healthy, whether its disks have room left, and whether each camera is online and recording.

## Key Features

- **Monitor recorder health**: Product status, device status, CPU number and frequency, memory capability, and memory usage.

- **Track disk capacity**: Per-disk volume, status, free space, and total capacity, so storage shortages are caught before footage is lost.

- **Supervise every camera channel**: Name, IP address, channel number, port, protocol, security level, online status, and recording state of each connected camera.

- **Open the recorder's web interface** directly from the element for quick troubleshooting.

## Use Cases

### Detecting an offline or non-recording camera

**Challenge**: In a surveillance installation with dozens of cameras, a camera that silently drops offline or stops recording is only noticed when footage is needed and found missing.

**Solution**: The **NVR Status** table lists every channel with its **Status** (Online/Offline) and **Recording** (True/False) state, polled from the recorder's ISAPI interface.

**Benefit**: Operators can be alerted (through an alarm template) as soon as a camera goes offline or stops recording, instead of discovering the gap after the fact.

### Preventing storage shortages

**Challenge**: A full or failed recorder disk means overwritten or lost footage.

**Solution**: The **Disk** table shows each disk's status (for example Normal, Abnormal, Smartfailed, Unformatted) together with its free space and total capacity.

**Benefit**: Failing or nearly full disks are visible early, allowing planned replacement or retention changes.

## Technical Reference

### Prerequisites

- **DataMiner 10.4.3 (Feature Release) or 10.5.0 (Main Release)** or higher is required.

- **Network access** from the DataMiner Agent to the recorder over **SNMP** (UDP 161) and **HTTP** (ISAPI) is required.

- **A recorder user account** is required for the ISAPI HTTP calls.

### Connections

#### HTTP Main Connection

This connector uses an HTTP connection and requires the following input during element creation:

- **IP address/host**: The polling IP of the recorder.

- **IP port**: The IP port of the recorder's web interface (default: *80*).

- **Bus address**: *ByPassProxy*.

#### SNMP Connection

This connector uses a Simple Network Management Protocol (SNMP) connection and requires the following input during element creation:

- **IP address/host**: The polling IP of the recorder.

- **IP port**: The IP port of the recorder (default: *161*).

- **Bus address**: Not required.

- **Get community string**: The community string configured on the recorder.

### Initialization

After the element has been created, go to the **Authentication** page and enter the **Username** and **Password** of a recorder user account. The **NVR Status** table remains empty until valid credentials have been entered.

### Web Interface

The web interface is only accessible when the client machine has network access to the product.

## How to Use

### General Page

This page shows the recorder's SNMP data: **Product Status** and **Device Status** (Online/Absent), **Entity Sub Type**, **CPU Number**, **CPU Frequency**, **Memory Capability**, and **Memory Usage**.

The **Disk** table lists each disk with its **Volume**, **Status**, **Free Space**, and **Capability** (total capacity). Any status other than *Normal* indicates a disk that needs attention.

### Authentication Page

Enter the **Username** and **Password** used for the ISAPI HTTP requests. These are stored with the element.

### NVR Status Page

The **NVR Status** table lists every camera channel known to the recorder, with its **Name**, **IP Address**, **Channel Number**, **Port**, **Protocol**, **Security** level, **Status** (Online/Offline), and **Recording** state (True/False).

### Web Interface Page

Opens the recorder's own web interface using the element's polling IP.
