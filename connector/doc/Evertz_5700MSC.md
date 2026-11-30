---
uid: Connector_help_Evertz_5700MSC
description: "Monitor and control the Evertz 5700MSC-IP master clock in DataMiner, including satellite references, sync outputs, PTP timing, faults, and test signals."
---

# Evertz 5700MSC

## About

The Evertz 5700MSC-IP is a master clock and sync generator that takes its time from GPS and GLONASS satellites. It supplies precise timing to the devices in a broadcast facility, over IP networks as well as through traditional video and audio signals. This DataMiner connector shows the state of the clock and its outputs and lets you adjust its settings remotely, so you can be confident that your whole facility stays in step.

## Key Features

- **Satellite reference status**: See whether the clock is locked to GPS or GLONASS and how it is performing, so you know right away if the source of your timing is at risk.

- **Reference and sync control**: Choose and adjust the reference sources and the timing of the sync outputs, without needing to go to the device.

- **Network timing management**: Manage the PTP and NTP timing services of the clock, including which master devices are accepted, and follow the related faults as they occur.

- **Test signal control**: Configure the test generators and audio test tones remotely, which helps with commissioning and troubleshooting.

- **Fault overview**: Find control and clock faults and event history in one place, which makes it easier to understand what went wrong and when.

## Use Cases

### Protecting Facility Timing

**Challenge**: If the reference of a master clock is lost or drifts, equipment across the facility can fall out of sync, which can cause picture and audio glitches that are difficult to trace back to their source.

**Solution**: DataMiner continuously shows the satellite lock state, reference selection, and clock faults of the 5700MSC, and can raise alarms as soon as anything changes.

**Benefit**: Your team is warned before a timing problem reaches the air and can react quickly, which protects the quality of your output.

### Remote Timing Configuration

**Challenge**: Changing sync outputs, reference sources, or PTP settings usually means working on the device itself, which is time-consuming and increases the risk of mistakes.

**Solution**: The connector makes these settings available in DataMiner, so authorized users can review and change them from one central location.

**Benefit**: Changes are made faster and more consistently, and the settings of the clock can be reviewed without visiting the equipment room.

## Technical Reference

> [!NOTE]
> For detailed technical information, refer to our [technical documentation](xref:Connector_help_Evertz_5700MSC_Technical).
