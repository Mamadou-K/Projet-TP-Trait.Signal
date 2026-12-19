% TP Laplace - Exercice 4 : filtre RC passe-bas (fc ~ 100 Hz, C = 1 uF)
clc; clear; close all;

R = 1600;
C = 1e-6;
s = tf('s');
H = 1/(1 + R*C*s);
fc = 1/(2*pi*R*C)

w = 2*pi*[20 500];
Hw = squeeze(freqresp(H, w));
G = abs(Hw)
G_dB = 20*log10(G)
phi = angle(Hw)*180/pi

Fe = 10000;
t = 0:1/Fe:0.2;
x1 = sin(2*pi*20*t);
x2 = sin(2*pi*500*t);
x = x1 + x2;
y = lsim(H, x, t);

figure;
plot(t, x, 'b', t, y, 'r');
xlim([0 0.1]); grid on;
xlabel('Temps (s)'); ylabel('Amplitude');
legend('Entree', 'Sortie');
title('Signal d''entree et signal filtre');

y1 = lsim(H, x1, t);
y2 = lsim(H, x2, t);
m = t >= 0.1;
A1 = max(abs(y1(m)))
A2 = max(abs(y2(m)))
ecart = max(abs(y - (y1 + y2)))
