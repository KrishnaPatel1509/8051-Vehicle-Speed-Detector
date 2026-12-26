# Vehicle Speed Detector Using 8051 Microcontroller

An academic embedded-systems project using an AT89S52 microcontroller and two IR sensors to classify a passing object as normal or overspeed relative to a fixed time threshold. The output is an alert, not a numerical speed display.

## Objectives

- Measure the travel time between two IR sensors using Timer 0.
- Compare the measured time with a preset threshold.
- Indicate an overspeed condition using a buzzer and LED.
- Practise 8051 assembly programming and peripheral interfacing.

## Hardware and software

| Item | Details |
|---|---|
| Controller | AT89S52 (8051 family) |
| Sensors | Two IR sensor modules |
| Alert | Buzzer and LED |
| Timing | Timer 0, 16-bit Mode 1, with overflow counting in the listed code |
| Other hardware | Crystal, two 33 pF capacitors, 10 µF capacitor, 10 kΩ resistor, optional reset button, breadboard, jumper wires |
| Supply | 5 V DC |
| Software | Keil µVision, A51 assembler |
| Language | 8051 assembly |

## Working principle

1. A passing object triggers the first IR sensor.
2. The controller starts Timer 0.
3. The second sensor triggers the controller to stop the timer.
4. The elapsed time is compared with the threshold.
5. A shorter time indicates overspeed; the alert output is activated. Otherwise, the alert is off.

The principle is `speed = distance / time`. For a fixed sensor spacing, a shorter travel time means a higher speed.

## Circuit and hardware

### Circuit diagram

![Circuit diagram from the project report](circuit/circuit_diagram.jpeg)

### Breadboard implementation

![Actual breadboard implementation from the project report](hardware/breadboard_implementation.jpeg)

Both images are extracted from the supplied report (pages 7 and 8 respectively). The original report is available in [docs/project_report.pdf](docs/project_report.pdf).

## Software implementation

The [assembly listing](src/vehicle_speed_detector.asm) is transcribed from pages 10–11 of the report. It uses INT0 and INT1 for sensor events, Timer 0 overflow interrupts for elapsed-time counting, and P1.2 and P1.0 for the buzzer and LED. It also contains serial transmission of status characters `N` and `O`. The listing has not been independently assembled or tested.

### Configuration and report discrepancies

The report contains two different configurations. They are retained here rather than presenting either as a verified hardware setting:

| Parameter | Overview and flowchart | Assembly listing / timing section |
|---|---|---|
| Sensor spacing | 50 cm | 16 cm |
| Speed threshold | 20 km/h | Approximately 0.30 m/s (1.08 km/h) |
| Time threshold | 90 ms | Approximately 533 ms |
| Crystal | 12 MHz in hardware list | 11.0592 MHz assumed in timing comments |
| Sensor inputs | P1.0 / P1.1 in overview | P3.2 / P3.3 in code |
| Detection | Polling in software description | External interrupts in code |

The circuit image also labels sensor inputs P3.2/P3.3. The report's pin table has inconsistent physical pin numbering; check the actual device pinout before wiring. The code sets the alert outputs but contains no explicit three-second buzzer delay, despite the narrative describing one. The report does not establish which configuration was used for the photographed hardware. Confirm the oscillator, wiring, spacing and threshold before reproducing the system.

## Implementation and testing

The report describes a breadboard circuit and passing an object across the sensors at different speeds. Its testing table lists these outputs:

| Test described | Listed output |
|---|---|
| Object cuts only sensor 1 | Timer starts, no buzzer |
| Fast pass (under 90 ms) | Buzzer on for 3 s |
| Slow pass (over 90 ms) | Buzzer off |
| No object | Buzzer off |

These are report-listed outputs, not independently verified measurements. The report does not provide measured timing data or a completed observed-results column. The 90 ms and 3 s entries refer to the narrative configuration, not a verified execution of the included listing.

## Applications

- Embedded systems and microcontroller demonstrations
- Small-scale campus or parking-area vehicle monitoring
- Entry and exit speed monitoring concepts

## Limitations

- Sensor alignment and spacing affect detection and timing.
- Sunlight and environmental conditions can interfere with IR sensing.
- The system checks one fixed threshold and does not display numerical speed.
- The report contains configuration discrepancies as noted above.

## Future scope

The report proposes speed-level LEDs, an LCD or OLED speed display, exact speed calculation, data logging and wireless monitoring. These are not implemented features of the supplied listing.

## Repository structure

```text
8051-Vehicle-Speed-Detector/
├── README.md
├── src/
│   └── vehicle_speed_detector.asm
├── circuit/
│   └── circuit_diagram.jpeg
├── hardware/
│   └── breadboard_implementation.jpeg
└── docs/
    └── project_report.pdf
```

## Academic credits

- Project: Krishna B Patel, 5th semester, Electronics and Communication Engineering
- Institute: Institute of Technology, Nirma University
- Subject: Microcontroller and Interfacing
- Guide: Prof. Manisha Upadhyay

## References

References listed in the report:

- Mazidi, Mazidi and McKinlay, *The 8051 Microcontroller and Embedded Systems*, Pearson.
- AT89S52 datasheet, Atmel / Microchip.
- Keil µVision and A51 assembler documentation, Arm Keil.
