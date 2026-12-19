# Ball and Beam Control System: Modeling, Stability Analysis & Phase-Lead Compensator Design

[![MATLAB](https://img.shields.io/badge/MATLAB-Control%20System%20Toolbox-blue.svg)](https://www.mathworks.com/)
[![Simulink](https://img.shields.io/badge/Simulink-Plant%20Modeling-orange.svg)](https://www.mathworks.com/products/simulink.html)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Completed-brightgreen.svg)]()

## Abstract
The Ball and Beam system is a benchmark unstable, nonlinear electromechanical plant characterized by double-integrator open-loop dynamics. This project presents the mathematical modeling, open-loop stability assessment, cascade control tuning, and phase-lead compensator design of the system using **MATLAB and Simulink** to achieve stable, fast, and well-damped ball position tracking.

---

## Key Highlights & Methodology
* **Plant Modeling:** Derived and implemented the linearized Ball and Beam transfer function in Simulink (`ball_and_beam_plant.slx`).
* **Stability Analysis:** Evaluated open-loop poles, root locus, and frequency-domain margins to quantify system instability (`ball_and_beam.m`).
* **Controller Synthesis:** Applied cascade tuning (`cascade_tuning.m`) and designed a **phase-lead compensator** (`final_comp.m`) to add positive phase margin, suppress oscillations, and meet transient response specifications.
* **Validation:** Consolidated end-to-end simulation and time-domain performance verification (`bb_final.m`) against step inputs.

### Performance Summary
| Metric | Specification / Achieved Result |
| :--- | :--- |
| **Settling Time ($T_s$)** | `1.8 s` (for $r_{\text{ref}} = +0.10\text{ m}$ step input) |
| **Maximum Overshoot ($M_p$)** | `0%` (smooth, critically damped tracking) |
| **Steady-State Behavior ($e_{ss}$)** | Settles at `+0.10 m` (minor offset possible under tilt bias/friction due to lack of pure $1/s$ integrator) |
| **Phase Margin & Crossover ($\omega_c$)** | `+55°` at `2.5 rad/s` (up from `0°` open-loop) |
| **Open-Loop Instability** | Hits `+0.20 m` boundary at `t = 2.8 s` (`+0.10 rad` step) |
| **Sensor Noise Attenuation** | Ripples `< ±0.002 m` (ToF variance `1×10⁻⁸`) |
| **Disturbance Rejection** | Recovers stability after `+0.05 rad` tap at `t = 6 s` |
| **Parameter Sensitivity (+20% $K_p$)** | Faster settling (`1.4 s`), retains `55°` phase margin |
| **Compensator (Continuous)** | $D(s) = 37.72\frac{s + 0.788}{s + 7.929}$ |
| **Compensator (Discrete, $T_s = 0.01\text{ s}$)** | $D(z) = \frac{36.08z - 35.52}{z - 0.9238}$ (Tustin transform) |
## Visual Results

### 1. Physical Plant & Hardware Architecture
![Kinematic Schematic](phyrep.png)
![Hardware Implementation Schematic](hardimp.png)

### 2. Open-Loop Instability
![Open-Loop Plant Drift](openloopdrift.png)

### 3. Closed-Loop Step Response
![Closed-Loop Step Response](closedloopstepresponse.png)

### 4. Robustness Analysis (ToF Noise & Disturbance Rejection)
![Robustness Analysis Scope](noiseanddisturbance.png)
> *Complete scope outputs and project figures are available in `Project Record Figures & Scope Plots Collage.*` and full derivations are documented in `Ball and Beam Control System Mini Project Report.*`.*

---

## Repository Structure
| File | Role |
| :--- | :--- |
| `ball_and_beam_plant.slx` | Simulink block diagram of the Ball and Beam plant |
| `ball_and_beam.m` | Plant parameterization and open-loop stability analysis |
| `cascade_tuning.m` | Cascade control loop tuning script |
| `final_comp.m` | Final phase-lead compensator design script |
| `bb_final.m` | Consolidated simulation and response plotting script |
| `closedloopstepresponse.png` | Closed-loop step response figure |
| `flowchart.png` | Design and control methodology flowchart |
| `Ball and Beam Control System Mini Project Report.*` | Technical report with derivations and results |
| `Project Record Figures & Scope Plots Collage.*` | Compiled Simulink scope outputs |
| `LICENSE` | MIT Open-Source License |

---

## Reproducibility
To reproduce the simulations:
1. Clone this repository:
   ```bash
   git clone [https://github.com/Rudradev1206/Ball-And-Beam-System.git](https://github.com/Rudradev1206/Ball-And-Beam-System.git)
