%Cascade Gain
set(0, 'DefaultFigureRenderer', 'painters');
try, opengl('software'); catch, end

clc;
clear;
close all;
%Plant Constants
m=0.11;
R=0.015;
g=9.81;
L=0.40;
d=0.03;
J_b=(2/5)*m*R^2;
K_p=(m*g*d)/(L*(m+J_b/(R^2)));
%Outer Loop Tuning
%time<2.5s Settling, Overshoot<10%
Kp_pos=4.5;
Ki_pos=0.25;
Kd_pos=3.2;
%Filter Coefficient
N_pos=100;
%Inner Loop Gain
Kp_servo=10.0;
fprintf('\nCASCADE TUNING GAINS INITIALIZED\n');
fprintf('Outer Loop (Position):\n');
fprintf('Kp=%.3f\n Ki=%.3f\n Kd=%.3f\n Filter(N)=%d\n',Kp_pos,Ki_pos,Kd_pos,N_pos);
fprintf('Inner Loop(Servo P Gain):\n');
fprintf('Kp_servo=%.3f\n',Kp_servo);