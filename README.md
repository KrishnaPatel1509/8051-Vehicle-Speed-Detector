<h1 align="center">Vehicle Speed Detector Using 8051 Microcontroller</h1>

<p align="center">
  <b>Embedded Systems | 8051 Microcontroller | IR Sensors</b>
</p>

<p align="center">
  AT89S52 • 8051 Assembly • Keil µVision
</p>

<p align="center">
  Academic Project — Microcontroller and Interfacing
</p>

<hr>

<h2>1. Project Overview</h2>

<p>
  This project presents a low-cost vehicle speed detection system
  using the AT89S52 microcontroller and two IR sensors. The system
  measures the time taken by a vehicle to travel between two
  sensors and compares it with a predefined time threshold.
</p>

<p>
  When the vehicle exceeds the configured speed limit, the
  microcontroller activates a buzzer and an LED as an alert.
  The project demonstrates timer operation, sensor interfacing,
  external interrupts and embedded assembly programming.
</p>

<h2>2. Project Objectives</h2>

<ul>
  <li>Detect vehicle overspeeding using two IR sensors.</li>
  <li>Measure the travel time using Timer 0.</li>
  <li>Compare the measured time with a predefined threshold.</li>
  <li>Activate a buzzer and LED during overspeeding.</li>
  <li>Understand 8051 microcontroller interfacing.</li>
  <li>Implement embedded programming using 8051 Assembly.</li>
</ul>

<hr>

<h2>3. ⚙️ Hardware Implementation</h2>

<p align="center">
  <img src="./hardware_implementation%281%29.webp"
       alt="Actual Vehicle Speed Detector Hardware"
       width="900">
</p>

<p align="center">
  <i>Figure 1: Actual hardware implementation of the
  vehicle speed detector on a breadboard.</i>
</p>

<p>
  The hardware prototype consists of an AT89S52
  microcontroller, two IR sensors, a buzzer, an LED,
  a breadboard and jumper wires.
</p>

<hr>

<h2>4. Technologies and Tools</h2>

<table>
  <tr>
    <th>Category</th>
    <th>Technology</th>
  </tr>
  <tr>
    <td>Microcontroller</td>
    <td>AT89S52 (8051 Family)</td>
  </tr>
  <tr>
    <td>Programming Language</td>
    <td>8051 Assembly</td>
  </tr>
  <tr>
    <td>Development Software</td>
    <td>Keil µVision</td>
  </tr>
  <tr>
    <td>Assembler</td>
    <td>A51</td>
  </tr>
  <tr>
    <td>Sensor</td>
    <td>IR Sensor Module</td>
  </tr>
  <tr>
    <td>Timer</td>
    <td>Timer 0 — Mode 1</td>
  </tr>
  <tr>
    <td>Alert System</td>
    <td>Buzzer and LED</td>
  </tr>
  <tr>
    <td>Power Supply</td>
    <td>5 V DC</td>
  </tr>
</table>

<h2>5. Hardware Requirements</h2>

<table>
  <tr>
    <th>Sr. No.</th>
    <th>Component</th>
    <th>Quantity</th>
    <th>Purpose</th>
  </tr>
  <tr>
    <td>1</td>
    <td>AT89S52 Microcontroller</td>
    <td>1</td>
    <td>Main Controller</td>
  </tr>
  <tr>
    <td>2</td>
    <td>IR Sensor Module</td>
    <td>2</td>
    <td>Vehicle Detection</td>
  </tr>
  <tr>
    <td>3</td>
    <td>Buzzer and LED</td>
    <td>1 Set</td>
    <td>Overspeed Alert</td>
  </tr>
  <tr>
    <td>4</td>
    <td>Crystal Oscillator</td>
    <td>1</td>
    <td>Clock Source</td>
  </tr>
  <tr>
    <td>5</td>
    <td>33 pF Capacitor</td>
    <td>2</td>
    <td>Crystal Loading</td>
  </tr>
  <tr>
    <td>6</td>
    <td>10 µF Capacitor</td>
    <td>1</td>
    <td>Power-on Reset</td>
  </tr>
  <tr>
    <td>7</td>
    <td>10 kΩ Resistor</td>
    <td>1</td>
    <td>Reset Circuit</td>
  </tr>
  <tr>
    <td>8</td>
    <td>Push Button</td>
    <td>1</td>
    <td>Optional Manual Reset</td>
  </tr>
  <tr>
    <td>9</td>
    <td>5 V DC Supply</td>
    <td>1</td>
    <td>Power Supply</td>
  </tr>
  <tr>
    <td>10</td>
    <td>Breadboard and Jumper Wires</td>
    <td>As Required</td>
    <td>Connections</td>
  </tr>
</table>

<hr>

<h2>6. 🖼️ Circuit Diagram</h2>

<p align="center">
  <img src="./circuit_diagram%281%29.webp"
       alt="8051 Vehicle Speed Detector Circuit Diagram"
       width="900">
</p>

<p align="center">
  <i>Figure 2: Circuit diagram of the vehicle speed detector
  using the 8051 microcontroller.</i>
</p>

<p>
  The circuit consists of an AT89S52 microcontroller,
  two IR sensors, a buzzer, an LED, a crystal oscillator
  and a reset circuit.
</p>

<hr>

<h2>7. Working Principle</h2>

<ol>
  <li>IR Sensor 1 detects the passing vehicle.</li>
  <li>The microcontroller starts Timer 0.</li>
  <li>IR Sensor 2 detects the same vehicle.</li>
  <li>The microcontroller stops Timer 0.</li>
  <li>The measured time is compared with the preset threshold.</li>
  <li>If the measured time is shorter than the threshold,
      the overspeed alert is activated.</li>
  <li>Otherwise, the alert remains OFF.</li>
</ol>

<h2>8. Speed Detection Principle</h2>

<p>
  The system operates using the relationship between distance,
  speed and time.
</p>

<p align="center">
  <b>Speed = Distance / Time</b>
</p>

<p align="center">
  <b>v = d / t</b>
</p>

<ul>
  <li><b>v:</b> Vehicle speed</li>
  <li><b>d:</b> Distance between the two IR sensors</li>
  <li><b>t:</b> Time taken to travel between the sensors</li>
</ul>

<p>
  For a fixed sensor distance, a shorter travel time indicates
  a higher vehicle speed.
</p>

<h2>9. Software Implementation</h2>

<ul>
  <li>8051 Assembly language programming.</li>
  <li>Timer 0 configured in 16-bit Mode 1.</li>
  <li>External interrupts for sensor events.</li>
  <li>Timer overflow counting for longer measurement intervals.</li>
  <li>Buzzer and LED control through output ports.</li>
  <li>Serial transmission of status characters.</li>
</ul>

<p>
  <a href="./src/vehicle_speed_detector.asm">
    View 8051 Assembly Source Code
  </a>
</p>

<h2>10. Pin Configuration</h2>

<table>
  <tr>
    <th>Port Pin</th>
    <th>Component</th>
    <th>Function</th>
  </tr>
  <tr>
    <td>P3.2 / INT0</td>
    <td>IR Sensor 1</td>
    <td>Start Timing</td>
  </tr>
  <tr>
    <td>P3.3 / INT1</td>
    <td>IR Sensor 2</td>
    <td>Stop Timing</td>
  </tr>
  <tr>
    <td>P1.2</td>
    <td>Buzzer</td>
    <td>Overspeed Alert</td>
  </tr>
  <tr>
    <td>P1.0</td>
    <td>LED</td>
    <td>Visual Alert</td>
  </tr>
  <tr>
    <td>VCC</td>
    <td>Power Supply</td>
    <td>+5 V</td>
  </tr>
  <tr>
    <td>GND</td>
    <td>Ground</td>
    <td>Common Ground</td>
  </tr>
</table>

<h2>11. System Workflow</h2>

<pre>
             Start
               |
               v
     Initialize Microcontroller
               |
               v
     Wait for IR Sensor 1
               |
               v
          Start Timer 0
               |
               v
     Wait for IR Sensor 2
               |
               v
          Stop Timer 0
               |
               v
      Compare Time Threshold
               |
        +------+------+
        |             |
     Overspeed      Normal
        |             |
        v             v
   Buzzer &amp; LED ON  Alert OFF
        |             |
        +------+------+
               |
               v
         Repeat Process
</pre>

<h2>12. Project Configuration</h2>

<p>
  The original report contains two different timing
  configurations. Both are documented below for transparency.
</p>

<table>
  <tr>
    <th>Parameter</th>
    <th>Report Overview</th>
    <th>Assembly Timing Section</th>
  </tr>
  <tr>
    <td>Sensor Distance</td>
    <td>50 cm</td>
    <td>16 cm</td>
  </tr>
  <tr>
    <td>Speed Limit</td>
    <td>20 km/h</td>
    <td>0.30 m/s (1.08 km/h)</td>
  </tr>
  <tr>
    <td>Time Threshold</td>
    <td>90 ms</td>
    <td>Approximately 533 ms</td>
  </tr>
  <tr>
    <td>Crystal Frequency</td>
    <td>12 MHz</td>
    <td>11.0592 MHz</td>
  </tr>
</table>

<p>
  <b>Note:</b> The actual hardware configuration must be
  confirmed before reproducing the system. The supplied
  assembly listing has not been independently assembled
  or tested.
</p>

<h2>13. Output and Testing</h2>

<p>
  The project report describes testing the circuit by passing
  an object in front of the two sensors at different speeds.
</p>

<table>
  <tr>
    <th>Test Condition</th>
    <th>Output Listed in Report</th>
  </tr>
  <tr>
    <td>Object crosses only Sensor 1</td>
    <td>Timer starts; buzzer OFF</td>
  </tr>
  <tr>
    <td>Fast pass (under 90 ms)</td>
    <td>Buzzer ON for 3 seconds</td>
  </tr>
  <tr>
    <td>Slow pass (over 90 ms)</td>
    <td>Buzzer OFF</td>
  </tr>
  <tr>
    <td>No object detected</td>
    <td>Buzzer OFF</td>
  </tr>
</table>

<p>
  These outputs are listed in the original report.
  Measured timing data is not provided, and the assembly
  listing contains no explicit three-second buzzer delay.
</p>

<h2>14. Repository Structure</h2>

<pre>
8051-Vehicle-Speed-Detector/
│
├── README.md
├── circuit_diagram(1).webp
├── hardware_implementation(1).webp
│
├── docs/
│   └── project_report.pdf
│
└── src/
    └── vehicle_speed_detector.asm
</pre>

<h2>15. Project Documentation</h2>

<ul>
  <li>
    <a href="./docs/project_report.pdf">
      Complete Project Report (PDF)
    </a>
  </li>
  <li>
    <a href="./src/vehicle_speed_detector.asm">
      8051 Assembly Source Code
    </a>
  </li>
  <li>
    <a href="./circuit_diagram%281%29.webp">
      Circuit Diagram
    </a>
  </li>
  <li>
    <a href="./hardware_implementation%281%29.webp">
      Hardware Implementation Photograph
    </a>
  </li>
</ul>

<h2>16. Applications</h2>

<ul>
  <li>Vehicle overspeed detection.</li>
  <li>Campus vehicle monitoring concepts.</li>
  <li>Parking area speed monitoring concepts.</li>
  <li>Entry and exit monitoring.</li>
  <li>Embedded systems education.</li>
  <li>Microcontroller laboratory demonstrations.</li>
</ul>

<h2>17. Limitations</h2>

<ul>
  <li>IR sensors require proper alignment.</li>
  <li>Sensor spacing affects timing accuracy.</li>
  <li>Sunlight may interfere with IR detection.</li>
  <li>The system uses a fixed speed threshold.</li>
  <li>The current program does not display numerical speed.</li>
  <li>Report and code configuration differences require verification.</li>
</ul>

<h2>18. Future Scope</h2>

<ul>
  <li>LCD or OLED display for actual vehicle speed.</li>
  <li>Multiple speed-level indications using LEDs.</li>
  <li>Exact speed calculation in software.</li>
  <li>Vehicle speed data logging.</li>
  <li>Wireless monitoring.</li>
</ul>

<h2>19. Conclusion</h2>

<p>
  This project demonstrates the application of the 8051
  microcontroller in vehicle overspeed detection using IR
  sensors and timer-based measurement. It provides practical
  experience in embedded programming, sensor interfacing,
  timer operation and alert system implementation.
</p>

<h2>20. References</h2>

<ol>
  <li>
    M. A. Mazidi, J. G. Mazidi and R. D. McKinlay,
    <i>The 8051 Microcontroller and Embedded Systems</i>,
    Pearson.
  </li>
  <li>AT89S52 Datasheet — Atmel / Microchip.</li>
  <li>Keil µVision and A51 Assembler Documentation.</li>
</ol>

<hr>

<h2>21. Academic Credits</h2>

<p>
  <b>Project Title:</b>
  Vehicle Speed Detector Using 8051 Microcontroller
</p>

<p>
  <b>Developed By:</b> Krishna B Patel
</p>

<p>
  <b>Roll Number:</b> 25BEC519
</p>

<p>
  <b>Department:</b>
  Electronics and Communication Engineering
</p>

<p>
  <b>Institute:</b>
  Institute of Technology, Nirma University
</p>

<p>
  <b>Subject:</b> Microcontroller and Interfacing
</p>

<p>
  <b>Semester:</b> 5th Semester
</p>

<p>
  <b>Project Guide:</b> Prof. Manisha Upadhyay
</p>

<hr>

<p align="center">
  <b>Developed as an Academic Embedded Systems Project</b>
</p>

<p align="center">
  Institute of Technology, Nirma University
</p>
