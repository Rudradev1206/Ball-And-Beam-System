%Comprehensive Benchmark & Controller Comparision
set(0, 'DefaultFigureRenderer', 'painters');
try, opengl('software'); catch, end

clc;
clear;
close all;
%Plant Transfer Function
m=0.11;
R=0.015;
g=9.81;
L=0.40;
d=0.03;
J_b=(2/5)*m*R^2;
K_p=(m*g*d)/(L*(m+J_b/(R^2)));
s=tf('s');
G=K_p/s^2;
%Phase Lead Design
wc=2.5;
phi_max=55*(pi/180);
alpha=(1-sin(phi_max))/(1+sin(phi_max));
z=wc*sqrt(alpha);
p=wc/sqrt(alpha);
mag_G=abs(evalfr(G,1j*wc));
mag_ls=abs(evalfr((s+z)/(s+p),1j*wc));
K_c=1/(mag_G*mag_ls);
D_lead=K_c*(s+z)/(s+p);
T_lead=feedback(D_lead*G,1);

%Single Phase-Lead Loop Setup
L_lead = D_lead * G;
T_closedloop = feedback(L_lead, 1);

%Benchmark PID Reference Setup (Self-Contained)
Kp_pos=4.5; Ki_pos=0.25; Kd_pos=3.2; N_pos=100;
Kp_servo=10.0;
C_pid = Kp_pos + Ki_pos/s + (Kd_pos*N_pos*s)/(s + N_pos);
T_inner=feedback(tf(Kp_servo),1);
Open_Loop_Cascade=C_pid*T_inner*G;
T_cascade=feedback(Open_Loop_Cascade,1);

%Step Response Comparision
figure('Name','System Response Comparision','Color','w','Position',[100,100,900,500]);
t=0:0.01:8;
[y_lead,t_lead]=step(0.10*T_lead,t);
[y_casc,t_casc]=step(0.10*T_cascade,t);
plot(t,0.10*ones(size(t)),'k--','LineWidth',1.5);
hold on;
plot(t_lead,y_lead,'r--','LineWidth',2.0);
plot(t_casc,y_casc,'b--','LineWidth',2.0);
grid on;
title('Closed-Loop Tracking Performance Comparision(Step=+0.10m)');
xlabel('Time(seconds)');
ylabel('Ball Position r(t) [meters]');
legend('Setpoint Reference(+0.10m)','Phase-lead Compensator','Cascade PID Controller','Location','southeast');
ylim([-0.02,0.16]);

%Quantitative Metrics (Math Bypass for MEX-File Block)
info_lead=stepinfo(T_lead);
info_casc=stepinfo(T_cascade);
pm_uncomp=0.0;

% Direct Frequency Response Evaluation for Phase Margins
resp_lead = evalfr(L_lead, 1j*wc);
pm_lead = 180 + rad2deg(angle(resp_lead));

resp_casc = evalfr(Open_Loop_Cascade, 1j*wc);
pm_casc = 180 + rad2deg(angle(resp_casc));

%Display
fprintf('\nFINAL SYSTEM PERFORMANCE BENCHMARK\n');
fprintf('%-25s | %-12s | %-12s | %-12s | %-12s\n','Controller Type','Rise-Time(s)','Settling(s)','Overshoot(%)','Phase Margin');
fprintf('%-25s | %-12s | %-12s | %-12s | %-12.2f deg\n','Uncompensated G(s)','Inf(Drift)','Inf','Inf',pm_uncomp);
fprintf('%-25s | %-12.3f | %-12.3f | %-12.2f | %-12.2f deg\n','Phase-Lead Compensator',info_lead.RiseTime,info_lead.SettlingTime,info_lead.Overshoot,pm_lead);
fprintf('%-25s | %-12.3f | %-12.3f | %-12.2f | %-12.2f deg\n','Cascade PID Controller',info_casc.RiseTime,info_casc.SettlingTime,info_casc.Overshoot,pm_casc);