---
uid: Connector_help_Evertz_ev670-X30-HW_evVIP
description: Monitor Evertz evVIP picture, audio, captions, and IP delivery, and manage multiviewer layouts to keep broadcast feeds ready for production.
---

# Evertz ev670-X30-HW evVIP

## About

The Evertz ev670-X30-HW evVIP provides multiviewer and media monitoring functions on Evertz's virtualized media processing platform. It helps broadcast teams oversee multiple feeds while checking the picture, audio, and accompanying program information.

The **Evertz ev670-X30-HW evVIP** connector brings those checks and the platform's configuration controls into DataMiner. You can identify feeds that need attention, investigate delivery problems, and select existing multiviewer layouts to suit the production.

## Key Features

- **Picture and Audio Quality Checks**: Review lost, frozen, or black video and missing, silent, or excessive audio. Adjust detection durations and loudness thresholds to reflect what is acceptable for each feed.

- **Visibility Beyond Picture and Sound**: Check for missing captions, text, and timecode, and review program and advertising cue events so that important accompanying information is not overlooked.

- **Multiviewer Output Management**: Select from the device's existing layouts and adjust output resolution, rotation, and video and audio destinations to match the viewing setup.

- **IP Feed Delivery Diagnostics**: Inspect stream bandwidth, packet sequence errors, arrival timing, delay, and changes between receiving ports to help distinguish a content problem from a delivery problem.

## Use Cases

### Investigate a Feed That Looks or Sounds Wrong

**Challenge**: A feed is frozen, black, or silent, but the presence of an incoming stream alone does not explain what has gone wrong.

**Solution**: Check the affected input's picture and audio fault states alongside its bandwidth, packet errors, and delivery timing. Review caption and timecode faults when accompanying information is also affected.

**Benefit**: Narrow the investigation to the content or its delivery, helping you direct corrective action to the right part of the broadcast chain.

### Prepare Multiviewer Outputs for a Different Production

**Challenge**: A change in production requires a different viewing layout or output destination, and you need to confirm that the monitoring setup matches the new requirements.

**Solution**: Select an existing layout, adjust the output settings and destinations, and give inputs recognizable descriptions. Review the feeds' monitoring settings before production begins.

**Benefit**: Adapt the viewing setup without rebuilding layouts and make it easier to identify the feeds that need attention during production.

## Technical Reference

### Prerequisites

- **DataMiner 10.3.3.0 (build 12753) or later** is required for connector version 1.2.0.2.

> [!NOTE]
> For connection settings, monitoring setup, and guidance on the available pages, refer to the [technical documentation](xref:Connector_help_Evertz_ev670-X30-HW_evVIP_Technical).
