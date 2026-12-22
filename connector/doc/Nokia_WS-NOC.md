---
uid: Connector_help_Nokia_WS-NOC
description: "Monitor active optical network alarms from Nokia WaveSuite in DataMiner, prioritize recent faults, and see which nodes and objects are affected."
---

# Nokia WS-NOC

## About

The Nokia WS-NOC connector brings active alarms from the Nokia WaveSuite REST API into DataMiner. Use it to monitor optical network faults and decide which alarms to investigate first.

## Key Features

- **Prioritize urgent alarms**: Focus the list on a specific severity and a recent detection window.
- **Locate affected equipment**: See the node and affected object alongside the probable cause reported by Nokia WaveSuite.
- **Spot recurring faults**: See how often an alarm was reported and when it was last detected.

## Use Cases

### Triage After a Link Interruption

**Challenge**: After a link interruption, an operator needs to find critical alarms among existing faults and identify the affected equipment.

**Solution**: The operator narrows the list to *Critical* alarms detected within the last seven days, then checks the affected node and object for each alarm.

**Benefit**: The operator can decide which equipment to investigate first without reviewing the full alarm list.

![Illustrative alarm list showing a Critical severity filter and a seven-day age limit](~/connector/images/Nokia_WS-NOC_Alarm_Triage.png)

## Technical Reference

### Prerequisites

- DataMiner 10.4.0 (build 14003)/10.4.1 or later.
- Network access from the DataMiner Agent to the Nokia WaveSuite REST API on the configured port.
- Nokia WaveSuite API credentials with access to active alarms.

> [!NOTE]
> For connection settings and operating procedures, see the [technical documentation](xref:Connector_help_Nokia_WS-NOC_Technical).

