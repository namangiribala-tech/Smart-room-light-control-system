# Smart Room Light Control System

An FPGA-based smart room lighting controller developed using **Verilog
HDL** and implemented on the **Vicharak Shrike-Lite FPGA board**. The
project models ambient light, room occupancy, and manual override using
three active-LOW push buttons. Four LEDs provide input-status and
room-light output indication.

## Project Overview

The controller switches the room-light output ON when either:

-   The room is dark **and** motion/occupancy is detected, or
-   The manual override is activated.

The design uses combinational logic, so the output responds directly to
the input states.

## Features

-   Three active-LOW digital inputs.
-   Three status LEDs for the input conditions.
-   One LED for the main room-light output.
-   Explicit FPGA output pad-buffer enable signals.
-   RTL design in Verilog HDL.
-   Hardware prototype and project documentation included in this
    repository.

## Hardware Used

  ------------------------------------------------------------------------
  Component                                 Quantity Purpose
  --------------------- ---------------------------- ---------------------
  Vicharak Shrike-Lite                             1 FPGA platform
  FPGA board                                         

  Tactile push buttons                             3 Simulated light,
                                                     motion, and manual
                                                     override inputs

  LEDs                                             4 Status and room-light
                                                     indication

  330 Ω resistors                                  4 LED current limiting

  Breadboard and jumper                  As required Circuit connections
  wires                                              
  ------------------------------------------------------------------------

## Input and Output Description

  Signal                 Description                                    Active condition
  ---------------------- ---------------------------------------------- ------------------
  `sw1`                  Ambient-light input (0 = dark, 1 = bright)     LOW
  `sw2`                  Motion input (0 = motion/occupancy detected)   LOW
  `sw3`                  Manual override input                          LOW
  `Led1`                 Light-input status LED                         HIGH
  `Led2`                 Motion-input status LED                        HIGH
  `Led3`                 Manual-override status LED                     HIGH
  `Led4`                 Main room-light output                         HIGH = ON
  `Led1_en`--`Led4_en`   Output pad-buffer enables                      Tied HIGH

## Boolean Logic

The active-LOW inputs are inverted to create active-HIGH internal
signals:

``` verilog
s1 = ~sw1;
s2 = ~sw2;
s3 = ~sw3;
```

The room-light output is:

``` verilog
Led4 = s3 | (s2 & s1);
```

Equivalent Boolean expression:

**Led4 = \~sw3 \| (\~sw2 & \~sw1)**

Therefore, the room light turns ON when manual override is pressed, or
when the room is dark and motion is detected.

## Truth Table

    `sw1`   `sw2`   `sw3`   `Led1`   `Led2`   `Led3`   `Led4`
  ------- ------- ------- -------- -------- -------- --------
        0       0       0        1        1        1    **1**
        0       0       1        1        1        0    **1**
        0       1       0        1        0        1    **1**
        0       1       1        1        0        0    **0**
        1       0       0        0        1        1    **1**
        1       0       1        0        1        0    **0**
        1       1       0        0        0        1    **1**
        1       1       1        0        0        0    **0**




## Verilog Source

The main RTL source is located at:

`Verilog_File/FPGA/src/main.v`

The top-level module is `Smart_Room_Light_Controller`. It inverts the
three active-LOW inputs, drives the three status LEDs, evaluates the
room-light Boolean expression, and enables the four output buffers.

## Hardware Setup and Results

The `Breadboard Hardware` folder contains photographs of the physical
circuit and output observations. The project report PDF contains the
detailed design explanation, implementation information, and
verification results.

## Running / Reproducing the Project

1.  Open the FPGA project using the compatible Vicharak Shrike-Lite
    development toolchain.
2.  Load the project file `Verilog_File/Verilog_Code.ffpga`.
3.  Confirm that the source file `Verilog_File/FPGA/src/main.v` is
    included.
4.  Check the board-specific pin assignments and I/O constraints before
    building.
5.  Synthesize and generate the FPGA bitstream using the supported
    toolchain.
6.  Program the FPGA board and test the eight combinations of the three
    input switches.
7.  Compare the LED outputs with the truth table in this README.

Exact tool versions and board pin assignments should be taken from the
project setup and report.

## Limitations and Future Scope

-   Push buttons are used to simulate light and motion sensors; actual
    LDR and PIR sensors can be integrated in a future version.
-   The current implementation is combinational and does not include a
    motion-triggered off-delay timer.
-   The FPGA GPIO LED output is only an indicator output. Never connect
    an AC room lamp directly to an FPGA GPIO pin. A properly isolated
    and rated driver circuit is required for real lighting control.
-   Future improvements may include real sensor integration,
    configurable off-delay timing, and PWM-based dimming.

## Team

-   Naman Pattanaik --- Group Leader
-   Aditya Raj
-   Himanshu Pandit

**Institution:** Siksha 'O' Anusandhan (Deemed to be University)\
**Department:** Computer Science & Engineering (Internet of Things)\
**Course:** CSE 2596 -- FPGA Programming for IoT\
**Academic Session:** 2026--27

## Acknowledgement

This project was completed as part of CSE 2596 -- FPGA Programming for
IoT, with guidance from Dr. Biswaranjan Swain and Dr. Anindita
Chakraborty.

------------------------------------------------------------------------

*Academic project demonstrating FPGA GPIO interfacing, Verilog HDL, and
combinational digital logic.*
