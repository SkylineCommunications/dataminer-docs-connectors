---
uid: Connector_help_Rohde_Schwarz_FSC3_Technical
description: "Configure the Rohde Schwarz FSC3 connector in DataMiner: VISA connections, RF frequency translation, setting limits, diagnostics, and upgrade notes."
---

# Rohde Schwarz FSC3

## About

The **Rohde Schwarz FSC3** connector monitors and controls the R&S FSC3 spectrum analyzer via SCPI commands. It shows the traces of the analyzer in the DataMiner Spectrum Analysis module, lets you change the analyzer settings, and monitors the identity and health of the analyzer.

The connector does not export DVE child elements.

## Configuration

The information below applies to version 1.2.0.4 and higher. The connector requires DataMiner 10.4.0.0 - 14003 or higher. To upgrade an existing element, see [Upgrading to 1.2.0.4](#upgrading-to-1204).

### Connections

#### Virtual Connection

This connector uses a virtual connection. You do not need to configure any connection settings when you create the element. The connector opens the connection to the analyzer itself, with the settings on the **General** page.

A VISA library (R&S VISA or NI-VISA) must be installed on every DataMiner Agent that hosts an element of this connector. VISA is not included in the connector package. Without it, the connection fails.

The analyzer needs option R&S FSC-K40 (remote control). Without it, the analyzer does not accept SCPI commands.

### Initialization

After you have created the element, configure the connection on the **General** page:

1. In the **IP Address** box, enter the IP address of the analyzer.
1. In the **Connection Type** list, select the connection type:

   - **Raw Socket** (default): SCPI over a TCP socket. This is the recommended connection type.
   - **VXI-11**: The LAN protocol documented for the R&S FSC. See [Notes](#notes).
   - **HiSLIP**: Not supported. See [Notes](#notes).

1. For Raw Socket, set **Port** to the SCPI socket port of the analyzer.

   With *Auto*, the connector uses port *5555*, the default socket port of the R&S FSC. The port is not used for VXI-11 and HiSLIP.

   The connector will connect to the analyzer and fill in **Manufacturer**, **Model**, **Serial Number**, **Firmware Version**, and **Installed Options**.

The connection is only reported as working after the analyzer has answered the identification query. If the analyzer does not answer, the element goes into timeout, and the connector tries again every 10 seconds.

## How to Use

### Spectrum Analysis

To view traces and change the analyzer settings, open the element in the Spectrum Analysis module. The connector supports the standard spectrum analyzer features, such as spectrum presets, measurement points, and spectrum scripts. For more information, see [Working with spectrum analyzer elements](https://aka.dataminer.services/Working_with_spectrum_analyzer_elements).

The measurement settings (frequencies, span, reference level, scale, attenuation, RBW, VBW, and sweep time) are not shown on the **General** page. You change them in the Spectrum Analysis module.

The attenuation, RBW, VBW, and sweep time can be set to *Auto*. The Spectrum Analysis module then shows the value selected by the analyzer.

The R&S FSC always measures 631 points per sweep. The connector does not send the sweep points setting to an FSC, and shows the number of points that the analyzer returns.

### General Page

The **General** page contains the connection settings and the device identity, as well as these parameters:

- **Display Status** and **Display Update**: Not available on an R&S FSC. They show *N/A*, and a change is rejected. They are only used for other R&S analyzer models.
- **Sweep Mode**: *Single* or *Continuous*. The connector keeps the analyzer in the sweep mode you set. If the sweep mode is changed on the analyzer itself, the connector restores it at the next poll.
- **LO Offset** and **LO Side**: Translate between RF and the frequencies of the analyzer. See [Working with RF frequencies](#working-with-rf-frequencies).
- **Detector**: *Auto*, *Auto Peak*, *Max Peak*, *Min Peak*, *Sample*, or *RMS*. The detector is applied as soon as you set it. The connector never changes the detector by itself.
- **Reference Source**: *Internal* or *External* frequency reference. On an R&S FSC, the external reference and the external trigger share the same BNC connector. When you select *External*, the connector switches this BNC connector to reference input, so it can no longer be used as a trigger input.
- **IF Overload**: Indicates that the IF stage of the analyzer is overloaded. The measured levels are then not reliable. To solve this, increase the attenuation or the reference level, or reduce the input signal.
- **External Reference Status**: Indicates whether the analyzer uses an external reference (*Used* or *Not Used*). It does not indicate whether the external reference signal is missing or unlocked.
- **Preset**: Resets the analyzer to its default settings and reads back all settings.
- **Zero Span Sweep**: Sets the span to 0 and starts a zero span acquisition at the center frequency. If the frequency setting is rejected, the sweep does not start.
- **Last Rejected Setting**: The last setting that was not applied, with the date and time (UTC) and the reason. This covers values outside the range of the analyzer and values the analyzer refused. The parameter is empty until a setting is rejected.
- **Debug**: Shows the **Debug** page. See [Debug page](#debug-page).

The connector checks the connection every 10 seconds. **IF Overload** and **External Reference Status** are read with each check. The identification, the installed options, the detector, the reference source, and the sweep mode are read every 5 minutes.

**IF Overload** is monitored and trended. By default, *Overload* raises a major alarm. **External Reference Status** is trended but not alarmed.

The connector sets the level unit of the analyzer to dBm when another unit is selected on the analyzer, because the traces and levels in DataMiner are in dBm.

### Working with RF Frequencies

When the analyzer measures the output of an LNB or downconverter, the analyzer works in L-band or IF, while operators work in RF. With **LO Offset** and **LO Side**, the connector does the conversion for you:

- You enter and see the center, start, and stop frequency in RF.
- The connector converts these frequencies before it sends them to the analyzer, and converts the values it reads back to RF.

The conversion depends on the LO side:

- **Low Side**: device frequency = RF - LO. For example, with an LO of 9750 MHz, an RF frequency of 10730 MHz is tuned to 980 MHz on the analyzer.
- **High Side**: device frequency = LO - RF. The spectrum is inverted, so the connector swaps the start and stop frequency and reverses the trace. In zero span, only the center frequency is converted. For example, with an LO of 5150 MHz, an RF frequency of 4200 MHz is tuned to 950 MHz on the analyzer.

Only the center, start, and stop frequency are converted. The span, RBW, VBW, reference level, attenuation, and sweep settings are not converted. An **LO Offset** of 0 means no conversion.

To configure the conversion:

1. Make sure no measurement point, script, or display offset already converts the frequencies. Otherwise, the conversion is applied twice.
1. On the **General** page, set **LO Side** to the side of the downconverter LO: *Low Side* or *High Side*.
1. Set **LO Offset** to the LO frequency in MHz (0 to 50000 MHz, with up to 3 decimals).

   The connector will show the center, start, and stop frequency in RF. Nothing is sent to the analyzer when you change the LO settings, so this also works while the analyzer is disconnected.

1. Save again any spectrum presets that contain L-band frequencies, so that they contain RF frequencies.

A negative or out-of-range **LO Offset** is rejected and logged. The previous value is kept.

### Setting Limits

The connector reads the model of the analyzer when it connects, and checks every setting against the limits of that model before it sends anything. For an R&S FSC, or a model that cannot be identified, the limits of the R&S FSC3 data sheet apply:

- **Frequency** (device value): 9 kHz to 3 GHz.
- **Span**: 0 Hz (zero span), or 10 Hz to 3 GHz.
- **Reference level**: -80 dBm to +30 dBm.
- **Input attenuation**: *Auto*, or 0 dB to 40 dB in steps of 5 dB.
- **RBW and VBW**: *Auto*, or 10 Hz to 3 MHz in 1-3 steps (10 Hz, 30 Hz, 100 Hz, and so on).
- **Scale**: 1, 2, 5, or 10 dB/div.
- **Sweep time** (spectrum mode): *Auto*, or 20 ms to 1000 s. Above a span of 600 MHz, the minimum increases with the span, e.g., 40 ms at 1.2 GHz.

When the connector is used with an R&S FSL3, FSL6, or FSL18, it uses the limits of that model instead.

Before the connector sends any frequency to the analyzer, it converts the center, start, and stop frequency and checks them against the frequency range. When you set a center frequency and span together, without a start and stop frequency, the edges of the span are checked too. These edges can go down to 0 Hz.

If one of these values is out of range, the whole frequency setting is rejected and no frequency is sent to the analyzer. Other settings work the same way: a rejected setting is not sent, and the other settings are still applied. The reason is shown in **Last Rejected Setting** and in the element log. The check also applies when **LO Offset** is 0.

With an LO, the valid RF range moves with the LO:

- **Low Side**: from 9 kHz + LO up to 3 GHz + LO. For example, with an LO of 9750 MHz, the connector accepts 9750.009 MHz to 12750 MHz.
- **High Side**: from LO - 3 GHz up to LO - 9 kHz.

A setting that is within these limits can still be refused by the analyzer itself, for example a reference level of 0 dBm while the input attenuation is set to 0 dB. This is also shown in **Last Rejected Setting**, with the reason given by the analyzer.

### Debug Page

To show the **Debug** page, set **Debug** on the **General** page to *Enabled*. The page is hidden again when you disable **Debug**, after 30 minutes, or when the element restarts.

- **Last Operation** and **Command History** show the most recent commands sent to the analyzer, their result, and the trace transfers. This does not generate any additional traffic to the analyzer.
- **Refresh TCP Connections** shows the network connections of the DataMiner Agent to the analyzer. Use it to check for other controllers connected to the same analyzer.
- **Raw Command** sends one read-only query to the analyzer, for example `*IDN?`, `:FREQ:CENT?`, or `:BAND?`. The reply is shown in **Raw Reply**. Commands that change the analyzer are not accepted, and a query is refused while a sweep is in progress.

### Upgrading to 1.2.0.4

Version 1.2.0.4 contains the following changes that can affect existing elements:

- **Raw Socket port**: With Port set to *Auto*, Raw Socket now uses port 5555 instead of 5025. If the analyzer listens on port 5025, set **Port** to 5025 after the upgrade.
- **Setting limits**: The connector now rejects settings outside the limits of the analyzer, for example an attenuation of 45 dB or a 10 MHz RBW on an FSC. Check the spectrum presets and scripts that use such values.
- **Model and Serial Number**: For an R&S FSC, the model code moves from **Serial Number** to **Model**, for example *FSC (013)* and *100005* instead of *FSC* and *100005/013*. Update scripts or filters that use these values.

## Notes

- **VXI-11**: On a test unit, VXI-11 regularly returned "Query interrupted" errors during continuous sweeping, while Raw Socket returned none. The connector recovers from these errors by itself, but they are logged. We recommend Raw Socket.
- **HiSLIP** is not documented for the R&S FSC. This option is only kept for compatibility with existing elements.
- The R&S FSC has no GPIB interface.
- After an element restart, a Spectrum Analysis card that was already open can show 0 for the measurement settings and send these values back to the analyzer. Close open Spectrum Analysis cards before a planned restart, and open a new card once the element shows the current values again.
- We recommend DataMiner 10.5.0 CU21, 10.6.0 CU9, 10.6.12, or later, with the matching DataMiner Cube version. These versions contain several fixes in the Spectrum Analysis module for spectrum presets and shared mode. See [DataMiner Cube 10.6.12](https://docs.dataminer.services/release-notes/Cube/Cube_Feature_Release_10.6/Cube_10.6.12.html), RN 46514, 46516, 46555, 46585, and 46668.
