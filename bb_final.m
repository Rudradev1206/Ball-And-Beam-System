% Ball and Beam Control System
set(0, 'DefaultFigureRenderer', 'painters');
try, opengl('software'); catch, end

clc;
clear;
close all;

% 1. Physical Parameters & Simulink Limits
m = 0.11; R = 0.015; g = 9.81; L = 0.40; d = 0.03;
J_b = (2/5)*m*R^2;
K_p = (m*g*d)/(L*(m+J_b/(R^2)));

beam_sat_m    = 0.20;
theta_sat_rad = 0.349;
servo_sat_rad = 0.349;

s = tf('s');
G = K_p/s^2;

% 2. Phase-Lead Compensator Design (PM = 55 deg at wc = 2.5 rad/s)
wc = 2.5;
phi_max = 55*(pi/180);
alpha = (1-sin(phi_max))/(1+sin(phi_max));
z = wc*sqrt(alpha);
p = wc/sqrt(alpha);

mag_G_wc = abs(evalfr(G, 1j*wc));
mag_ls   = abs(evalfr((s+z)/(s+p), 1j*wc));
K_c      = 1/(mag_G_wc*mag_ls);

D_lead = K_c*(s+z)/(s+p);
L_comp = D_lead*G;
T_lead = feedback(L_comp, 1);

% 3. Display Final Parameters
fprintf('\nPLANT & PHASE-LEAD COMPENSATOR PARAMETERS:\n');
fprintf('  Plant Gain (K_p)       : %.4f\n', K_p);
fprintf('  Compensator Gain (K_c) : %.4f\n', K_c);
fprintf('  Zero (z) / Pole (p)    : %.4f / %.4f rad/s\n', z, p);
D_lead

% 4. Closed-Loop Step Response (+0.10 m)
figure('Name','Closed-Loop Step Response','Color','w');
t = 0:0.01:6;
[y_lead, t_lead] = step(0.10*T_lead, t);
plot(t, 0.10*ones(size(t)), 'k--', 'LineWidth', 1.2); hold on;
plot(t_lead, y_lead, 'b-', 'LineWidth', 2);
grid on;
title('Closed-Loop Ball Position Tracking (Step = +0.10 m)');
xlabel('Time (s)'); ylabel('Position r(t) [m]');
legend('Target (+0.10 m)', 'Phase-Lead Response', 'Location', 'southeast');