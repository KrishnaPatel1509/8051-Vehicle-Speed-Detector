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
measures the time taken by an object to travel between two sensors
and compares it with a predefined time threshold.
</p>

<p>
When the object exceeds the configured speed limit, the
microcontroller activates a buzzer and an LED as an alert.
</p>

<h2>2. Project Objectives</h2>

<ul>
  <li>Detect vehicle movement using two IR sensors.</li>
  <li>Measure travel time using Timer 0.</li>
  <li>Compare measured time with a predefined threshold.</li>
  <li>Activate a buzzer and LED during overspeeding.</li>
  <li>Understand 8051 timer and sensor interfacing.</li>
  <li>Implement embedded programming using Assembly.</li>
</ul>

<hr>

<h2>3. ⚙️ Hardware Implementation</h2>

<p>
The project was assembled on a breadboard using an AT89S52
microcontroller, two IR sensors, a buzzer and an LED.
</p>

<p align="center">
  <img src="https://github.com/user-attachments/assets/96163602-5c07-45b6-9831-a583ce11303c"
       alt="Actual Vehicle Speed Detector Hardware"
       width="850">
</p>

<p align="center">
  <i>Figure 1: Actual hardware implementation.</i>
</p>

<hr>

<h2>4. 🖼️ Circuit Diagram</h2>

<p align="center">
  <img src="https://github.com/user-attachments/assets/9103825c-1449-4041-be0d-2c014508286e"
       alt="8051 Vehicle Speed Detector Circuit Diagram"
       width="850">
</p>

<p align="center">
  <i>Figure 2: Circuit diagram of the vehicle speed detector.</i>
</p>

<hr>

<h2>5. Technologies and Tools</h2>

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
    <td>Sensors</td>
    <td>IR Sensor Modules</td>
  </tr>
  <tr>
    <td>Timer</td>
    <td>Timer 0 – Mode 1</td>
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

<h2>6. Hardware Requirements</h2>

<table>
  <tr>
    <th>Component</th>
    <th>Quantity</th>
  </tr>
  <tr><td>AT89S52 Microcontroller</td><td>1</td></tr>
  <tr><td>IR Sensor Module</td><td>2</td></tr>
  <tr><td>Buzzer</td><td>1</td></tr>
  <tr><td>LED</td><td>1</td></tr>
  <tr><td>Crystal Oscillator</td><td>1</td></tr>
  <tr><td>33 pF Capacitor</td><td>2</td></tr>
  <tr><td>10 µF Capacitor</td><td>1</td></tr>
  <tr><td>10 kΩ Resistor</td><td>1</td></tr>
  <tr><td>Breadboard and Jumper Wires</td><td>As required</td></tr>
</table>

<hr>

<h2>7. Working Principle</h2>

<ol>
  <li>IR Sensor A detects the passing object.</li>
  <li>The microcontroller starts Timer 0.</li>
  <li>IR Sensor B detects the same object.</li>
  <li>Timer 0 stops and the elapsed time is measured.</li>
  <li>The measured time is compared with the threshold.</li>
  <li>If the time is below the threshold, the buzzer and LED activate.</li>
  <li>Otherwise, the alert remains OFF.</li>
</ol>

<h2>8. Speed Detection Principle</h2>

<p align="center">
  <b>Speed = Distance / Time</b>
</p>

<p align="center">
  <b>v = d / t</b>
</p>

<ul>
  <li>v: Speed of the object</li>
  <li>d: Distance between the sensors</li>
  <li>t: Time taken between the sensors</li>
</ul>

<p>
For a fixed sensor distance, a shorter travel time indicates
a higher speed.
</p>

<hr>

<h2>9. Software Implementation</h2>

<ul>
  <li>8051 Assembly language programming.</li>
  <li>Timer 0 configured in 16-bit Mode 1.</li>
  <li>External interrupts INT0 and INT1 for sensor events.</li>
  <li>Timer overflow counting.</li>
  <li>Buzzer control through P1.2.</li>
  <li>LED control through P1.0.</li>
  <li>Serial transmission of status characters.</li>
</ul>

<p>
  <a href="src/vehicle_speed_detector.asm">
    View 8051 Assembly Source Code
  </a>
</p>

<p>
The supplied assembly listing has not been independently
assembled or tested.
</p>

<h2>10. Pin Configuration</h2>

<table>
  <tr>
    <th>Port Pin</th>
    <th>Component</th>
    <th>Function</th>
  </tr>
  <tr><td>P3.2 / INT0</td><td>IR Sensor A</td><td>Start Timing</td></tr>
  <tr><td>P3.3 / INT1</td><td>IR Sensor B</td><td>Stop Timing</td></tr>
  <tr><td>P1.2</td><td>Buzzer</td><td>Overspeed Alert</td></tr>
  <tr><td>P1.0</td><td>LED</td><td>Visual Alert</td></tr>
  <tr><td>XTAL1 / XTAL2</td><td>Crystal</td><td>Clock Source</td></tr>
  <tr><td>VCC</td><td>5 V Supply</td><td>Power</td></tr>
  <tr><td>GND</td><td>Ground</td><td>Common Ground</td></tr>
</table>

<hr>

<h2>11. Project Configuration</h2>

<p>
The original report contains different timing configurations.
These are documented here rather than treating either as verified.
</p>

<table>
  <tr>
    <th>Parameter</th>
    <th>Report Overview</th>
    <th>Assembly Timing Section</th>
  </tr>
  <tr><td>Sensor Distance</td><td>50 cm</td><td>16 cm</td></tr>
  <tr><td>Speed Limit</td><td>20 km/h</td><td>0.30 m/s</td></tr>
  <tr><td>Time Threshold</td><td>90 ms</td><td>Approximately 533 ms</td></tr>
  <tr><td>Crystal Frequency</td><td>12 MHz</td><td>11.0592 MHz assumed</td></tr>
</table>

<p>
The actual hardware configuration should be confirmed before
reproducing the system.
</p>

<hr>

<h2>12. Output and Testing</h2>

<table>
  <tr>
    <th>Test Condition</th>
    <th>Output Listed in Report</th>
  </tr>
  <tr><td>Object crosses Sensor A</td><td>Timer starts; buzzer OFF</td></tr>
  <tr><td>Fast pass</td><td>Overspeed alert</td></tr>
  <tr><td>Slow pass</td><td>Buzzer OFF</td></tr>
  <tr><td>No object detected</td><td>Buzzer OFF</td></tr>
</table>

<p>
These are report-listed outputs, not independently verified
measurements.
</p>

<h2>13. Applications</h2>

<ul>
  <li>Vehicle overspeed detection concepts.</li>
  <li>Campus vehicle monitoring.</li>
  <li>Parking area speed monitoring.</li>
  <li>Entry and exit monitoring.</li>
  <li>Embedded systems demonstrations.</li>
</ul>

<h2>14. Limitations</h2>

<ul>
  <li>IR sensors require proper alignment.</li>
  <li>Sensor spacing affects timing accuracy.</li>
  <li>Sunlight may interfere with IR detection.</li>
  <li>The system uses a fixed speed threshold.</li>
  <li>Numerical vehicle speed is not displayed.</li>
  <li>Original report and code configurations require verification.</li>
</ul>

<h2>15. Future Scope</h2>

<ul>
  <li>LCD or OLED speed display.</li>
  <li>Multiple speed-level LED indications.</li>
  <li>Exact speed calculation.</li>
  <li>Vehicle speed data logging.</li>
  <li>Wireless monitoring.</li>
</ul>

<hr>

<h2>16. Repository Structure</h2>

<pre>
8051-Vehicle-Speed-Detector/
│
├── README.md
├── circuit/
│   └── circuit_diagram.webp
├── hardware/
│   └── breadboard_implementation.webp
├── docs/
│   └── project_report.pdf
└── src/
    └── vehicle_speed_detector.asm
</pre>

<h2>17. Project Documentation</h2>

<ul>
  <li>
    <a href="docs/project_report.pdf">
      Complete Project Report (PDF)
    </a>
  </li>
  <li>
    <a href="src/vehicle_speed_detector.asm">
      8051 Assembly Source Code
    </a>
  </li>
  <li>
    <a href="https://github.com/user-attachments/assets/9103825c-1449-4041-be0d-2c014508286e">
      Circuit Diagram
    </a>
  </li>
  <li>
    <a href="https://github.com/user-attachments/assets/96163602-5c07-45b6-9831-a583ce11303c">
      Hardware Implementation Photograph
    </a>
  </li>
</ul>

<h2>18. Conclusion</h2>

<p>
This project demonstrates the application of the 8051 microcontroller
in a basic vehicle speed detection system. It provides practical
experience in IR sensor interfacing, timer operations, interrupts,
Assembly programming and embedded hardware implementation.
</p>

<hr>

<h2>19. Academic Credits</h2>

<p><b>Project:</b> Vehicle Speed Detector Using 8051 Microcontroller</p>
<p><b>Developed By:</b> Krishna B Patel</p>
<p><b>Roll Number:</b> 25BEC519</p>
<p><b>Department:</b> Electronics and Communication Engineering</p>
<p><b>Institute:</b> Institute of Technology, Nirma University</p>
<p><b>Subject:</b> Microcontroller and Interfacing</p>
<p><b>Semester:</b> 5th Semester</p>
<p><b>Project Guide:</b> Prof. Manisha Upadhyay</p>

<hr>

<h2>20. References</h2>

<ol>
  <li>M. A. Mazidi, J. G. Mazidi and R. D. McKinlay,
      The 8051 Microcontroller and Embedded Systems, Pearson.</li>
  <li>AT89S52 Datasheet – Atmel / Microchip.</li>
  <li>Keil µVision and A51 Assembler Documentation.</li>
</ol>

<hr>

<p align="center">
  <b>Developed as an Academic Embedded Systems Project</b><br>
  Institute of Technology, Nirma University
</p>
