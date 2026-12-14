---
uid: Connector_help_VIVO_Telefonica_Brazil_OpenSearch_Calicux_Aggregator
description: "Use Calicux query results from OpenSearch to monitor playback, investigate errors, and assess channel and topology performance in DataMiner."
---

# VIVO Telefonica Brazil OpenSearch Calicux Aggregator

## About

The **VIVO Telefonica Brazil OpenSearch Calicux Aggregator** helps video operations and support teams investigate playback issues using Calicux data in DataMiner. It turns OpenSearch query results into tables for service activity, live playback errors, channel performance, and a selected topology.

The connector processes results sent by an upstream query application. It does not run OpenSearch queries or monitor the health of the OpenSearch cluster.

## Key Features

- **Review service activity**: Compare user, device, and session counts, and see how much time viewers spent watching.
- **Assess live playback errors**: Break down failures by error code or event type and see how many users, titles, or channels were affected, depending on the view.
- **Compare channel performance**: Review playback activity alongside signal loss and recovery, join time, and packet loss.
- **Focus on a topology**: Choose one of five topology views per element to review playback, errors, operations, and quality for that grouping.

## Use Cases

### Assess the Impact of a Live Playback Incident

**Challenge**: A reported playback issue does not tell you how many viewers or channels are affected.

**Solution**: Review the live error breakdown by code or event type, then compare it with service activity and channel indicators.

**Benefit**: Identify where to focus the investigation without inspecting raw OpenSearch responses.

### Compare Performance Within a Topology

**Challenge**: A channel-level view may not show where playback or signal issues are concentrated.

**Solution**: Select the topology relevant to your investigation and compare playback, error counts, signal events, and quality indicators across its groups.

**Benefit**: Narrow the investigation to the groups that show the symptoms.

## Prerequisites

This connector requires Calicux data in OpenSearch and an upstream application that can send the expected query results to a DataMiner element through InterApp messaging.

Minimum DataMiner version: **10.4.0/10.4.1**.

## Technical Reference

For information about the setup, supported query names, and troubleshooting, refer to the [technical documentation](xref:Connector_help_VIVO_Telefonica_Brazil_OpenSearch_Calicux_Aggregator_Technical).
