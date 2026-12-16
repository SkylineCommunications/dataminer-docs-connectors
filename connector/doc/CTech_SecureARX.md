---
uid: Connector_help_CTech_SecureARX
description: "Monitor and control the CTech SecureARX satellite modem over SNMPv2, including RF link quality, demodulators, configuration slots, QoS queues, and traffic statistics."
---

# CTech SecureARX

## About

The **CTech SecureARX** is a satellite modem designed for secure satellite communications. This connector communicates with the modem over **SNMPv2** and provides centralized monitoring and control of modem identity, position, battery health, operating modes, time synchronization, active plans, QoS queues, Ethernet interfaces, RF Service Access Point (SAP) link quality, per-demodulator metrics, and traffic statistics.

## Key Features

- **RF SAP and per-demodulator link quality monitoring**: Track TX/RX synchronization, TX authorization, jammed hop ratio, EIRP levels and calculated EIRP headroom, C/N0, link margin, and derived data rate, symbol rate, spectral efficiency, MODCOD, Eb/N0, and Es/N0 across up to four demodulators.

- **Remote modem and configuration slot control**: Start, stop, or restart the modem, configure DRA, DBRA, ACM, ACM mapping, and satellite delay settings, and switch between stored configuration slots directly from the element UI.

- **Time and reference clock oversight**: Monitor internal and external reference clocks, IRIG state, system time, RTC, and Local Time Bus role, with automatic conversion of raw SNMP date and time values into readable timestamps.

- **Traffic, QoS, and hardware health visibility**: Monitor RX/TX throughput, packet and octet rates, drop rates, CRC errors, intermodem traffic, QoS queue statistics, modem temperatures, battery status, and Ethernet interfaces from a single element.

- **Dynamic demodulator views**: Automatically displays dedicated pages for active demodulators while hiding unused demodulator pages to keep the operator interface focused.

## Use Cases

### Centralized Satellite Link Health Monitoring

**Challenge**: Detecting RF link degradation, jamming, or demodulator loss early across satellite terminals requires tracking multiple coupled metrics such as C/N0, link margin, jammed hop ratio, and MODCOD efficiency.

**Solution**: The connector continuously polls the modem's RF SAP Monitor table and computes derived metrics for the local modem's active SAP, including EIRP headroom, data rate, symbol rate, spectral efficiency, MODCOD, Eb/N0, and Es/N0.

**Benefit**: Operators can spot link degradation, jamming, or synchronization loss immediately from a central DataMiner System and trigger alarms before traffic is interrupted.

### Remote Configuration Slot Management

**Challenge**: Switching modem plans or configuration files across distributed satellite sites is time-consuming and error-prone when managed manually on individual devices.

**Solution**: The connector lists all 12 configuration slots with their file names, validity periods, and active state, allowing operators to activate a stored configuration directly from the table or the Control page.

**Benefit**: Engineers can roll out or switch modem configurations remotely with clear visibility into which configuration is currently active.

### Hardware and Time Synchronization Assurance

**Challenge**: Unnoticed reference clock loss, battery expiration, or overheating at unattended terminal sites can cause unexpected outages.

**Solution**: The connector monitors internal and external reference clocks, IRIG status, battery status and replacement/end-of-life dates, and per-source modem temperatures with default alarm thresholds.

**Benefit**: Maintenance teams receive proactive alerts on hardware and timing issues before they impact live satellite links.

## Technical Reference

### Prerequisites

- **SNMPv2 network access** is required between the DataMiner Agent and the CTech SecureARX modem (default port *161*).

- DataMiner version **10.4.0/10.4.1** or higher is required.

> [!NOTE]
> For detailed technical information, refer to our [technical documentation](xref:Connector_help_CTech_SecureARX_Technical).
