% Exercice 3 - Q4 : influence de R et de C sur la bande passante
clc; clear; close all;

C = 3.3e-6;
H_R1 = tf(1, [500*C 1]);
H_R2 = tf(1, [1000*C 1]);
H_R3 = tf(1, [2000*C 1]);

figure;
bode(H_R1, H_R2, H_R3);
grid on;
legend('R=500', 'R=1k', 'R=2k');
title('Influence de R (C = 3,3 uF)');

H_C1 = tf(1, [1000*1e-6 1]);
H_C2 = tf(1, [1000*3.3e-6 1]);
H_C3 = tf(1, [1000*6.8e-6 1]);
H_C4 = tf(1, [1000*10e-6 1]);

figure;
bode(H_C1, H_C2, H_C3, H_C4);
grid on;
legend('C=1 uF', 'C=3,3 uF', 'C=6,8 uF', 'C=10 uF');
title('Influence de C (R = 1 kOhm)');

fc_R = 1./(2*pi*[500 1000 2000]*C)
fc_C = 1./(2*pi*1000*[1e-6 3.3e-6 6.8e-6 10e-6])
