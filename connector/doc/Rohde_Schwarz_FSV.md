---
uid: Connector_help_Rohde_Schwarz_FSV
description: "Monitor Rohde & Schwarz FSV analyzers in DataMiner with live spectrum traces, RF frequency translation, detector control, and VISA connectivity."
---

# Rohde Schwarz FSV

## About

The Rohde Schwarz FSV connector brings R&S FSV signal and spectrum analyzers into DataMiner. View live traces, change measurement settings remotely, and check the identity and installed options of the analyzer from one place.

The connector communicates over the network through VISA. It selects the frequency limits from the reported FSV model, including the FSV30 range of 10 Hz to 30 GHz. FSVA models use the limits of the corresponding FSV model; device-specific capabilities need verification on the connected instrument.

## Key Features

- **Live spectrum traces**: View and control the analyzer in the [DataMiner Spectrum Analysis module](https://aka.dataminer.services/Working_with_spectrum_analyzer_elements), including spectrum presets and spectrum scripts.
- **Work in RF frequencies**: Configure the LO frequency and side of a downconverter. Operators can then enter RF frequencies while the connector tunes the analyzer in L-band or IF.
- **Frequency validation**: Reject frequencies outside the selected model range before sending frequency commands to the analyzer.
- **Device control**: Select the detector, switch between single and continuous sweep, start zero span acquisition, and reset the analyzer with a preset.
- **Flexible connectivity**: Use VXI-11, HiSLIP, or a raw socket connection.
- **Built-in troubleshooting**: Inspect recent communication on the Debug page and see why a setting was rejected.

## Use Cases

### RF Monitoring

**Challenge**: Operators need to keep an eye on RF spectrum measurements without standing at the instrument front panel.

**Solution**: Integrate the FSV into DataMiner to view live trace data and instrument status in a central interface.

**Benefit**: Enables continuous, remote spectrum monitoring alongside the rest of the monitored infrastructure.

### Remote Measurement Setup

**Challenge**: Engineers need to change measurement parameters (frequency, span, bandwidths, reference level) on a remote analyzer.

**Solution**: Change settings in the Spectrum Analysis module. The connector sends the settings to the analyzer and reads back the applied values.

**Benefit**: Removes the need for physical access and speeds up measurement reconfiguration.

### Satellite Downlink Monitoring

**Challenge**: The analyzer measures an L-band signal, but operators work with RF carrier frequencies.

**Solution**: Configure the downconverter LO once on the element. The connector translates the center, start, and stop frequencies and handles spectrum inversion for a high-side LO.

**Benefit**: Fewer manual conversion errors and spectrum presets that match the RF carrier plan.

## Technical Reference

### Prerequisites

- DataMiner 10.4.0.0 - 14003 or higher.
- A compatible VISA runtime, such as NI-VISA or R&S VISA, on every DataMiner Agent that hosts an element.
- Network access from the DataMiner Agent to the analyzer.

Configure the connection on the **General** page. Raw Socket is the default; select VXI-11 or HiSLIP if required by the analyzer. The vendor reference covers firmware 3.30 and higher; this is not a verified compatibility range for every FSV or FSVA model.

> [!NOTE]
> For detailed configuration and usage instructions, refer to the [technical documentation](xref:Connector_help_Rohde_Schwarz_FSV_Technical).
