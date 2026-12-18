%Classical stability and phase-lead compensator analysis
set(0, 'DefaultFigureRenderer', 'painters');
try, opengl('software'); catch, end

clc;
clear;
close all;
%load_baseline
m=0.11;
R=0.015;
g=9.81;
L=0.40;
d=0.03;
J_b=(2/5)*m*R^2;
K_p=(m*g*d)/(L*(m+J_b/(R^2)));
s=tf('s');
G=K_p/s^2;
%Open-loop analysis
figure('Name','Open-Loop Stability Analysis','Color','w');
subplot(2,2,1);
plot([0 0], [-10 10], 'rX', 'MarkerSize', 10, 'LineWidth', 2);
hold on;
plot([-10 10], [0 0], 'k--');
plot([0 0], [-10 10], 'k--');
xlim([-5 5]); ylim([-5 5]);
title('Open-Loop Root Locus(P-control only)');
xlabel('Real Axis'); ylabel('Imaginary Axis');
grid on;

subplot(2,2,2);
w_vec = logspace(-1, 2, 500);
mag_G = zeros(size(w_vec));
phase_G = -180 * ones(size(w_vec));
for k = 1:length(w_vec)
    resp = evalfr(G, 1j*w_vec(k));
    mag_G(k) = 20*log10(abs(resp));
end
yyaxis left;
semilogx(w_vec, mag_G, 'b-', 'LineWidth', 1.5);
ylabel('Magnitude (dB)');
yyaxis right;
semilogx(w_vec, phase_G, 'r--', 'LineWidth', 1.5);
ylabel('Phase (deg)');
ylim([-200 -160]);
xlabel('Frequency (rad/s)');
title('Open-Loop Bode Diagram(PM =0^\circ)');
grid on;

subplot(2,2,[3,4]);
semilogx(w_vec, mag_G, 'b-', 'LineWidth', 1.5);
grid on;
title('Open-Loop Magnitude Characteristics');
xlabel('Frequency (rad/s)'); ylabel('Magnitude (dB)');

%lead compensator D(s)=K_c*(s+z)/(s+p)
%Phase margin>=50 degrees at 2.5 rad/s crossover freq
wc=2.5;
phi_max=55*(pi/180);
alpha=(1-sin(phi_max))/(1+sin(phi_max));
T=1/(wc*sqrt(alpha));
%Zero-Pole & Gain
z=wc*sqrt(alpha);
p=wc/sqrt(alpha);
%Gain k_c at wc
mag_G_wc=abs(evalfr(G,1j*wc));
mag_ls=abs(evalfr((s+z)/(s+p),1j*wc));
K_c=1/(mag_G_wc*mag_ls);
D_lead=K_c*(s+z)/(s+p);
L_comp=D_lead*G;

%Uncompensated vs Compensated loop
figure('Name', 'Compensated Frequency Response','Color','w');
mag_comp = zeros(size(w_vec));
phase_comp = zeros(size(w_vec));
for k = 1:length(w_vec)
    resp = evalfr(L_comp, 1j*w_vec(k));
    mag_comp(k) = 20*log10(abs(resp));
    phase_comp(k) = 180 + rad2deg(angle(resp));
end

subplot(2,1,1);
semilogx(w_vec, mag_comp, 'b-', 'LineWidth', 1.5);
hold on;
semilogx([0.1 100], [0 0], 'k--');
ylabel('Magnitude (dB)');
grid on;

resp_lead_wc = evalfr(L_comp, 1j*wc);
pm_lead = 180 + rad2deg(angle(resp_lead_wc));
title(sprintf('Compensated Loop Bode: Lead Phase Margin=%.2f^\\circ', pm_lead));

subplot(2,1,2);
semilogx(w_vec, phase_comp - 180, 'r-', 'LineWidth', 1.5);
ylabel('Phase (deg)');
xlabel('Frequency (rad/s)');
grid on;

%display
fprintf('\nPHASE LEAD PARAMETERS:\n');
fprintf('Compensator gain(K_c):%.4f\n',K_c);
fprintf('Compensator zero(z):%.4f\n',z);
fprintf('Compensator pole(p):%.4f\n',p);
fprintf('Transfer Function D(s):\n');
D_lead