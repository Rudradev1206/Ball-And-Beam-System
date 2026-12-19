# Ball and Beam Control System: Modeling, Stability Analysis & Phase-Lead Compensator Design

[![MATLAB](https://img.shields.io/badge/MATLAB-Control%20System%20Toolbox-blue.svg)](https://www.mathworks.com/)
[![Simulink](https://img.shields.io/badge/Simulink-Plant%20Modeling-orange.svg)](https://www.mathworks.com/products/simulink.html)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Completed-brightgreen.svg)]()

## Abstract
The Ball and Beam apparatus is a classic non-linear, open-loop unstable double-integrator dynamical system. This project presents the mathematical modeling, stability analysis, and frequency-domain **Phase-Lead Compensator** design ($D(s) = 37.72\frac{s+0.788}{s+7.929}$) to stabilize ball position $r(t)$ along a $0.40\text{ m}$ beam track. By introducing a $+55^\circ$ phase margin boost at crossover frequency $\omega_c = 2.5\text{ rad/s}$, the controller satisfies physical servo saturation limits ($\pm 20^\circ$) and beam end-stops ($\pm 0.20\text{ m}$). The continuous compensator is discretized via Tustin's bilinear transform ($T_s = 0.01\text{ s}$) for embedded execution.

---

## Performance Summary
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

---

## Visual Results

### 1. Physical Plant & Hardware Architecture
![Kinematic Schematic](phyrep.png)
![Hardware Implementation Schematic](hardimp.png)

### 2. Design & Execution Flowchart
![Control Workflow Flowchart](flowchart.png)

### 3. Open-Loop Instability
![Open-Loop Plant Drift](openloopdrift.png)

### 4. Closed-Loop Step Response
![Closed-Loop Step Response](closedloopstepresponse.png)

### 5. Robustness Analysis (ToF Noise & Disturbance Rejection)
![Robustness Analysis Scope](noiseanddisturbance.png)

---

## Repository Structure
| File | Role |
| :--- | :--- |
| `ball_and_beam_plant.slx` | Simulink model of the uncompensated Ball and Beam plant |
| `lead_compensated_system.slx` | Simulink model of the phase-lead compensated closed-loop system |
| `robustness_analysis.slx` | Simulink model for sensor noise and disturbance rejection testing |
| `ball_and_beam.m` | Base plant modeling and open-loop stability analysis |
| `stability_and_lead.m` | Stability margin analysis and phase-lead compensator synthesis |
| `cascade_tuning.m` | Cascade control tuning script |
| `final_comp.m` | Final phase-lead compensator design script |
| `bb_final.m` | Consolidated simulation and plotting script |
| `phyrep.png` | Physical plant kinematic schematic |
| `hardimp.png` | Embedded hardware interface schematic |
| `flowchart.png` | Design and discrete execution flowchart |
| `openloopdrift.png` | Open-loop step response / instability drift plot |
| `closedloopstepresponse.png` | Closed-loop step response plot |
| `noiseanddisturbance.png` | Robustness analysis scope (ToF noise + tap disturbance) |
| `LICENSE` | MIT Open-Source License |

---

## Reproducibility
To reproduce the simulations:
1. Clone this repository:
   ```bash
   git clone [https://github.com/Rudradev1206/Ball-And-Beam-System.git](https://github.com/Rudradev1206/Ball-And-Beam-System.git)
