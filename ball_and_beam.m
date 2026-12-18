%parameter initialisation & open loop analysis
set(0, 'DefaultFigureRenderer', 'painters');
try, opengl('software'); catch, end

clc;
clear;
close all;
%parameters
m=0.11;
R=0.015;
g=9.81;
L=0.40;
d=0.03;
J_b=(2/5)*m*R^2;
K_p=(m*g*d)/(L*(m+J_b/(R^2)));

%simulink saturation limits
beam_sat_m=0.20;
theta_sat_rad=0.349;
servo_sat_rad=0.349;

%transfer func
num=K_p;
den=[1 0 0];
G=tf(num,den);
fprintf('Open-Loop Transfer Function G(s):\n');
G
figure('Color','w');
t=0:0.01:2;
step(G,t);
grid on;
title('Open-Loop Step Response(Uncompensated Double Integrator)');
xlabel('Time (seconds)');
ylabel('Ball Position r(t) [meters]');