---
uid: Connector_help_Rohde_Schwarz_FSP30
description: "Monitor RF signals with the Rohde Schwarz FSP30 in DataMiner. View spectrum traces over GPIB and adjust measurements remotely."
---

# Rohde Schwarz FSP30

## About

The Rohde Schwarz FSP30 connector lets you monitor signals from 9 kHz to 30 GHz without working at the analyzer's front panel. Use DataMiner Spectrum Analysis to view the trace and adjust the measurement while you investigate a signal.

## Key Features

- **Spectrum traces**: View signal level across a frequency span over GPIB. Choose between 125 and 8001 points per sweep.
- **Zero-span monitoring**: Watch the level at a single frequency over time, for example to spot intermittent bursts.
- **Remote setup**: Adjust the center frequency, span, detector, and bandwidths. You can also let the analyzer select the bandwidths, sweep time, or input attenuation.
- **Frequency conversion**: When measuring a downconverted signal, enter and read the original RF frequency instead of calculating the analyzer frequency for each carrier.

## Use Cases

- **Investigate an unexpected signal**: Start with a wide span to locate the signal, then narrow the span and resolution bandwidth to distinguish nearby carriers.
- **Check a satellite downlink**: Configure the downconverter's local oscillator once, then tune the analyzer using the frequencies in the RF carrier plan.

## Technical Reference

### Prerequisites

- DataMiner 10.4.0/10.4.1 or higher.
- A GPIB connection for spectrum traces and settings, or an RS-232 connection for settings only.

> [!NOTE]
> For connection settings and measurement controls, refer to the [technical documentation](xref:Connector_help_Rohde_Schwarz_FSP30_Technical).
