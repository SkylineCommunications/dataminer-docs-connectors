---
uid: Connector_help_Norsat_LNB_Redundant_Controller
description: "Learn how to monitor Norsat LNB redundancy systems and control switch paths and operating modes through a DataMiner serial connection."
---

# Norsat LNB Redundant Controller

## About

The **Norsat LNB Redundant Controller** connector monitors and controls Norsat redundant LNB switching equipment using a serial connection. It provides visibility into the status of the connected LNBs, the position of the switches, the power supplies, and the internal state of the controller.

The connector supports 1:1, 1:2, and dual 1:1 redundancy systems. Based on the reported control state, it determines which LNBs are active, on standby, faulty, or offline.

You can change the position of the switches and set the operating mode of the controller from the DataMiner element.

## Key Features

- **LNB status monitoring**: View the status of up to four LNBs (*Active*, *Standby*, *Faulty*, or *Offline*), including their current state and measured current.
- **Switch control**: View the position of both switches and set the path to A or B.
- **Operating mode control**: View the operating mode and switch between automatic and manual mode.
- **Power and environment monitoring**: Monitor the voltage of both power supply units (PSUs), the internal temperature, and the 10 MHz reference.
- **Fault reporting**: View LNB current faults, PSU faults, switch position sensor faults, reference faults, temperature faults, watchdog timer faults, and flash memory faults.
