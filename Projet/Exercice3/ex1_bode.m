% Exercice 3 - Q1/Q2/Q3 : fonctions de transfert et diagrammes de Bode
clc; clear; close all;

R = 1e3;
C = 3.3e-6;
tau = R*C
fc = 1/(2*pi*tau)

s = tf('s');
HA = 1/(1 + tau*s)
HB = tau*s/(1 + tau*s)

figure;
bode(HA, HB);
grid on;
legend('H_A passe-bas', 'H_B passe-haut');

[magA, phA] = bode(HA, 2*pi*fc);
[magB, phB] = bode(HB, 2*pi*fc);
gainA_dB = 20*log10(magA)
phaseA = phA
gainB_dB = 20*log10(magB)
phaseB = phB
