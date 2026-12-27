---
uid: Connector_help_Rohde_Schwarz_FSP30_Technical
description: "Configure GPIB or RS-232 for the Rohde Schwarz FSP30, acquire spectrum traces, and tune downconverted signals using RF frequencies."
---

# Rohde Schwarz FSP30

## About

The **Rohde Schwarz FSP30** connector uses SCPI commands over a DataMiner serial connection. Both supported interfaces let you identify the analyzer and change its settings, but only GPIB carries spectrum traces.

## Prerequisites

This connector requires DataMiner 10.4.0/10.4.1 or higher.

## Configuration

### Connections

Configure **Device Connection** when creating the element. Choose the interface according to the measurement you need:

- **GPIB (settings and traces)**: Select the GPIB interface on the DataMiner Agent and enter the analyzer's **Bus address**. Use the address configured on the instrument.
- **RS-232 (settings only)**: Select the COM port wired to the analyzer. Starting from version 3.1.0.1, the connector no longer specifies a default COM port number. Match the instrument's serial settings: the defaults are *9600* baud, *8* data bits, *no parity*, *1* stop bit, and *no flow control*.

## How to Use

### General Page

Check the **Model**, **Serial Number**, and **Firmware Version** parameters to confirm which instrument is responding. **Display Status** controls the instrument's front-panel display, not the trace in DataMiner.

Use **DMS Spectrum Measurements** to suspend acquisition when someone needs to use the analyzer locally. Setting it to *Inhibited* stops DataMiner from initiating measurements and puts the analyzer in automatic sweep. Set it back to *Allowed* to resume measurements.

### Spectrum Analysis

Open the Spectrum Analysis module to view the trace and adjust the measurement. Set the center frequency and span, or set the start and stop frequencies. Use **Sweep Points** to choose how many samples make up a trace (125 to 8001, default *501*).

Use automatic resolution bandwidth, video bandwidth, sweep time, or input attenuation to have the instrument choose the corresponding value. The connector reads back the applied settings. The trace and reference level are always displayed in dBm. Manual input attenuation is rounded to the nearest 10 dB step.

### Zero-Span Measurements

Zero span measures signal level over time at a fixed center frequency. When you start a zero-span capture and the analyzer's native sweep time is 100 ms or less, DataMiner builds a 10-second display from successive short sweeps. It updates the trace from left to right and starts the next pass without clearing the previous trace.

The 10 seconds are the display duration, not the analyzer's sweep time. The connector does not change the native sweep time to produce this display. Between acquisitions, the trace holds the last measured level; these flat sections do not represent additional samples. Native sweep times above 100 ms use the ordinary trace display.

### Migrating Automatic Bandwidth Readbacks

The change from discrete options to numeric values in Hz affects only the two read-only parameters that report the bandwidth selected by the analyzer in *Auto* mode:

- **Video Bandwidth When Set to Auto** (64019): 1 to 10,000,000 Hz.
- **Resolution Bandwidth When Set to Auto** (64020): 10 to 10,000,000 Hz.

When upgrading, review scripts, dashboards, and alarm templates that use these parameter IDs. If they match a display label such as `10 kHz` or expect a fixed list of options, update them to compare the numeric value in Hz, e.g., `10000`. The main bandwidth menus, including *Auto* and the manual selections, are unchanged. Existing manual selections do not need to be converted.

### Measuring a Downconverted Signal

On the **General** page, set **LO Offset** to the local oscillator frequency in MHz and select **LO Side**. You can then enter center, start, and stop frequencies in RF:

- **Low Side**: The analyzer tunes to RF minus the LO frequency.
- **High Side**: The analyzer tunes to the LO frequency minus RF. For a frequency sweep, the connector swaps the start and stop frequencies and reverses the trace so that the RF axis still increases. A zero-span trace is not reversed.

An offset of *0* disables conversion. The resulting analyzer frequency must be within 9 kHz to 30 GHz, even when conversion is disabled.

### Troubleshooting

If the instrument identity updates but no trace appears, verify whether the element uses GPIB and whether **DMS Spectrum Measurements** is *Allowed*. A successful RS-232 connection does not indicate that traces are available.

If a setting is not applied, check **Last Rejected Setting** on the **General** page and look for instrument errors in the element log. To inspect the values and commands for a settings change, enable **Debug Logging** on the **General** page. Disable it after troubleshooting; it is also disabled at element restart.
