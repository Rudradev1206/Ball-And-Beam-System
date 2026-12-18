# Ball and Beam Control System

A MATLAB and Simulink mini-project modeling the **Ball and Beam Control System** for stability analysis, cascade tuning, and phase-lead compensator design.

## Overview
The Ball and Beam system is a classic unstable, nonlinear control systems benchmark. This repository contains the MATLAB scripts, Simulink plant model, response plots, and project documentation developed to analyze open-loop stability and design a compensator to achieve a stable, well-damped closed-loop step response.

## Repository Contents
| File | Description |
| :--- | :--- |
| `ball_and_beam_plant.slx` | Simulink model of the Ball and Beam plant |
| `ball_and_beam.m` | Base plant modeling and open-loop analysis script |
| `cascade_tuning.m` | Cascade control tuning script |
| `final_comp.m` | Final phase-lead compensator design script |
| `bb_final.m` | Consolidated final simulation and plotting script |
| `closedloopstepresponse.png` | Closed-loop step response plot |
| `flowchart.png` | System design and control workflow flowchart |
| `Project Record Figures & Scope Plots Collage.*` | Combined Simulink scope outputs and project figures |
| `Ball and Beam Control System Mini Project Report.*` | Full mini-project report and documentation |

## Results

### Control Workflow
![Control Flowchart](flowchart.png)

### Closed-Loop Step Response
![Closed-Loop Step Response](closedloopstepresponse.png)

## How to Run
1. Clone or download this repository:
   ```bash
   git clone [https://github.com/Rudradev1206/Ball-And-Beam-System.git](https://github.com/Rudradev1206/Ball-And-Beam-System.git)
