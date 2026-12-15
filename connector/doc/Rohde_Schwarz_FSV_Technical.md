---
uid: Connector_help_Rohde_Schwarz_FSV_Technical
description: "Configure the Rohde Schwarz FSV connector: VISA connections, RF translation, model-specific frequency limits, diagnostics, and upgrade requirements."
---

# Rohde Schwarz FSV

## About

The **Rohde Schwarz FSV** connector monitors and controls R&S FSV signal and spectrum analyzers through SCPI over VISA. It provides live traces in the DataMiner Spectrum Analysis module, measurement settings, device identification, and installed options.

The connector does not use SNMP or export DVE child elements. The instructions below describe version 2.0.0.2.

## Prerequisites

- This connector requires DataMiner 10.4.0/10.4.1 or higher.
- Install a compatible VISA runtime, such as NI-VISA or R&S VISA, on every DataMiner Agent that hosts an element. VISA is not included in the connector package.

## Configuration

### Connections

#### Virtual Connection

This connector uses a virtual connection. No polling connection is configured in the element creation wizard. The connector opens its own connection using the parameters on the **General** page.

### Initialization

1. Set **IP Address** to the address or hostname of the analyzer.

1. Set **Connection Type** to *Raw Socket* (default), *VXI-11*, or *HiSLIP*.

   VXI-11 and HiSLIP are documented in the FSV manual. Verify the selected service is available on the instrument.

1. For Raw Socket, set **Port** to the SCPI socket port configured on the analyzer.

   An unset or out-of-range numeric port falls back to 5025. This port is not confirmed by the available FSV vendor documentation; do not assume it applies to every unit. VXI-11 and HiSLIP do not use **Port**.

The connector will connect and populate **Manufacturer**, **Model**, **Serial Number**, **Firmware Version**, and **Installed Options**. Changing the address, port, or connection type closes the previous session and reconnects.

On startup or reconnect, the connector reads the existing spectrum settings without retuning the analyzer. For a planned restart, close open Spectrum Analysis cards and reopen them after the element has populated its settings. You do not need to use **Apply all** to read the settings.

## How to Use

### Spectrum Analysis

Open the element in the Spectrum Analysis module to view traces and change center frequency, span, start/stop frequencies, attenuation, reference level, scale, RBW, VBW, sweep time, and sweep points. These settings are not standalone controls on the **General** page. See [Working with spectrum analyzer elements](https://aka.dataminer.services/Working_with_spectrum_analyzer_elements).

Attenuation, RBW, VBW, and sweep time support *Auto*. The connector reads back the value chosen by the analyzer. The power unit is set to dBm when the analyzer reports another unit.

### General Page

- **Sweep Mode**: Select *Single* or *Continuous*. The connector retains the desired sweep-mode policy; a front-panel change can be restored the next time information is polled.
- **Zero Span Start Sweep**: Stop a pending spectrum acquisition, set span to zero, and acquire a time-domain trace at the center frequency. The connector rejects a second start while a zero span trace is being collected. A rejected frequency set prevents the acquisition from starting.
- **Preset**: Reset the device settings and read them back.
- **Detector**: Select *Auto*, *Auto Peak*, *Positive Peak*, *Negative Peak*, *Sample*, *RMS*, *Average*, or *Quasipeak*. Quasipeak requires the relevant device option. The connector changes the detector only when you request it.
- **LO Offset** and **LO Side**: Configure RF translation as described below.
- **Last Rejected Setting**: Show the last rejected setting, with a timestamp and reason. A later successful setting does not clear this message.
- **Debug**: Enable the diagnostics page temporarily.

The connection check runs every 10 seconds, and the information poll runs every 5 minutes. After a failed background connection attempt, the connector waits before retrying, with a delay of up to 60 seconds. A connection setting change retries immediately.

### Working with RF Frequencies

The analyzer measures the output of a downconverter in L-band or IF. With an LO configured, the Spectrum Analysis module shows RF frequencies instead:

- **Low Side**: Device frequency = RF - LO. For example, LO 9750 MHz and RF 10730 MHz tune the analyzer to 980 MHz.
- **High Side**: Device frequency = LO - RF. For example, LO 5150 MHz and RF 3900 MHz tune the analyzer to 1250 MHz. Start and stop are swapped, and the trace is reversed so RF increases from left to right.

In zero span, the center is translated without reversing the time-domain trace. Span, bandwidths, attenuation, levels, sweep time, and sweep points are never translated. An LO Offset of 0 disables translation.

1. Check that measurement points, spectrum scripts, and visual displays do not already apply an offset.

   Applying a second offset would convert the same frequency twice.

1. Set **LO Side** to match the downconverter.

1. Set **LO Offset** in MHz, from 0 to 50000, with up to 3 decimal places.

   The connector will republish the frequency readouts in RF. It will not retune the analyzer when an LO setting changes.

1. Re-save spectrum presets that previously contained L-band frequencies so that they contain RF frequencies.

### Setting Limits

Frequency limits are selected from the model reported by `*IDN?`:

| Model | Device frequency range |
|-------|------------------------|
| FSV3 | 10 Hz to 3 GHz |
| FSV4 | 10 Hz to 4 GHz |
| FSV7 | 10 Hz to 7 GHz |
| FSV13 | 10 Hz to 13.6 GHz |
| FSV30 | 10 Hz to 30 GHz |
| FSV40 | 10 Hz to 40 GHz |

FSVA models use the corresponding FSV limits. An unknown model uses the FSV30 limit; an identified but unsupported model is logged. This fallback does not establish support for another instrument.

The connector translates and validates center, start, and stop before sending any frequency commands. When center and span are written together without start/stop, or when a zero span is entered, it also checks the span edges against 0 Hz to the model maximum. If validation fails, no frequency setting is sent; other settings can still be applied.

These are DC-coupled frequency limits. The connector does not detect input coupling. After a preset, the instrument can be AC coupled, with a higher minimum frequency.

Other exposed settings:

- **Input attenuation**: *Auto*, or 0 to 75 dB, rounded up to 5 dB steps; 1 dB steps when **Installed Options** reports B25.
- **Reference level**: -130 to +30 dBm. The actual device limit also depends on attenuation and preamplifier gain.
- **Scale**: 1 to 20 dB/div.
- **RBW and VBW**: *Auto*, or 1 Hz to 10 MHz in the exposed 1-3-10 sequence. This is a subset of the device bandwidth choices.
- **Sweep time**: *Auto*, or 1 microsecond to 16000 seconds. The shortest times are for zero span; swept measurements have different limits.
- **Sweep points**: 101 to 32001.

Verify the attenuation range and option-dependent behavior on legacy FSV and FSVA units. The FSV data sheet version 13.00 does not cover every older model.

### Debug Page

Enable **Debug** on the **General** page when investigating a communication issue. Diagnostics turn off automatically after 30 minutes and are disabled after an element restart.

The page provides connection and acquisition state, recent command headers and timings, a local TCP connection snapshot, and a restricted read-only query console. It does not provide an unrestricted SCPI terminal.

Use **Raw Command** only while connected and if no acquisition is pending. For example, send `*IDN?`, `*OPT?`, or `:FREQ:CENT?` and inspect **Raw Reply**. Frequency replies are device values, not translated RF values. Replies are limited to 256 characters, and the identity reply omits the serial field. Unsupported commands are rejected without being sent.

**Refresh TCP Connections** inspects connections on the hosting DataMiner Agent only. It cannot show controllers running on other computers. Disable **Debug** after collecting evidence.

### Upgrading from Version 2.0.0.x

Version 2.0.0.2 retains the Raw Socket default and the 5025 port fallback. Explicitly configured connection types and ports are unchanged.

To upgrade, check spectrum presets and scripts against the documented model and setting limits.

Keep in mind that values that were previously passed to the device can now be rejected by the connector. When an LO is configured, frequency inputs must be RF values.

### Migrating Serial Elements

Serial elements using versions 1.0.0.1 to 1.0.0.3 cannot be upgraded in place to the virtual connector. Recreate the element, configure its connection on the **General** page, reapply templates, and update consumers that reference the old element. Alarm and trend history is not transferred automatically.

## Notes

- The reference manual covers firmware 3.30 and higher. Compatibility with each firmware version and legacy instrument must be verified; the manual coverage is not a tested support matrix.
- Only TRACE1 is acquired. Trace mode, sweep/average count, and automatic save/restore of device settings are not provided.
- Long multi-sweep acquisitions configured outside the connector require separate verification.
- Synchronous completion waits are capped at 420 seconds. The instrument accepts longer sweep settings, but an operation that needs a longer synchronous wait can still time out.
- Do not use another controller to change settings during an active DataMiner acquisition.
