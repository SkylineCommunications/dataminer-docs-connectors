---
uid: Connector_help_Haivision_Hub_360
description: "Monitor Haivision Hub 360 appliances, connections, streams, and audit events in DataMiner with the Hub 360 REST API and WebSocket telemetry."
---

# Haivision Hub 360

## About

The **Haivision Hub 360** connector brings the Haivision Hub 360 cloud management platform into DataMiner. Hub 360 manages Haivision video contribution appliances, such as Makito encoders and decoders, StreamHub receivers, and MoJoPro field units, and the SRT and SST connections between them.

With this connector, you get **one view of all appliances, connections, and streams of a Hub 360 membership**, next to the rest of your DataMiner-managed infrastructure. The connector uses the Hub 360 REST API and the Hub 360 telemetry WebSocket, so stream and appliance metrics are updated as soon as Hub 360 publishes them.

## Key Features

- **Discover your appliance fleet**: Automatically list every appliance of the membership and see it classified as a source, receiver, on-demand, or other appliance, with a dedicated page per appliance family (e.g., Makito Series, MoJoPro, StreamHub).

- **Follow streams and connections in real time**: Track the status, bit rate, latency, packet loss, and round-trip time of every stream, and the state of every connection, with WebSocket telemetry and an automatic REST fallback. Mark the streams and connections that are expected to be live.

- **Check the health of remote appliances**: Follow the CPU, memory, storage, temperature, and battery of each appliance, the network links of field units (including cellular signal quality), and the inputs of StreamHub receivers.

- **Recognize integration problems at once**: See the state of the API communication, the authentication, the telemetry channel, and the Hub 360 Activity Feed separately, so that an expired credential or an API outage is not mistaken for an outage of your appliances.

- **Act on connections and appliances under control**: Start, stop, create, edit, and delete connections, and rename, reboot, or remove appliances directly from DataMiner. These production controls are disabled by default and must be enabled explicitly.

## Use Cases

### Following Contribution Feeds from Remote Appliances

**Challenge**: Field units, encoders, and decoders are spread over many locations, and you need to know immediately when a feed that should be on air stops streaming or degrades.

**Solution**: The connector shows the status and transport metrics of every stream and connection, and lets you mark the streams and connections that are expected to be live. Alarm template conditions can then combine the actual state with the expected state.

**Benefit**: You see at a glance which feeds are affected and on which appliance, without switching to the Hub 360 web interface.

### Separating Integration Problems from Production Problems

**Challenge**: When monitoring depends on a cloud API, an expired credential or an API outage can look like an outage of every appliance.

**Solution**: The connector reports the health of the API communication, the authentication, the telemetry channel, and the Activity Feed separately, and derives an overall element status from them.

**Benefit**: The root cause of a problem is clear, and your operators do not chase appliance alarms that are caused by the integration itself.

## Technical Reference

### Prerequisites

- **DataMiner version**: DataMiner 10.4.0/10.4.1 or higher.

- **Hub 360 API token**: An API token created in Hub 360, with its tenant ID, client ID, and client secret.

- **Network access**: The DataMiner Agent hosting the element must be able to reach the Hub 360 REST API and the Microsoft Entra ID (Azure) login endpoint over HTTPS, and the Hub 360 telemetry WebSocket over WSS.

> [!NOTE]
> For detailed technical information, refer to our [technical documentation](xref:Connector_help_Haivision_Hub_360_Technical).
