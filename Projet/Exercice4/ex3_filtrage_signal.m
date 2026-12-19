% Exercice 4 - 2e partie, Q4 : filtrage du signal composite (C = 3,3 uF)
clc; clear; close all;

Fe = 2000;
T = 0.5;
t = 0:1/Fe:T-1/Fe;
N = length(t);

rng(1);
x = sin(2*pi*10*t) + 0.5*sin(2*pi*50*t) + 0.2*randn(size(t));

R = 1e3;
C = 3.3e-6;
HA = tf(1, [R*C 1]);
y = lsim(HA, x, t);

figure;
plot(t, x, 'b', t, y, 'r');
grid on;
xlim([0 0.3]);
xlabel('Temps (s)');
ylabel('Amplitude');
legend('Entree', 'Sortie');
title('Filtrage RC passe-bas (C = 3,3 uF)');

f = (0:N-1)*Fe/N;
Ax = 2*abs(fft(x))/N;
Ay = 2*abs(fft(y))/N;

figure;
plot(f(1:N/2), Ax(1:N/2), 'b', f(1:N/2), Ay(1:N/2), 'r');
grid on;
xlim([0 150]);
xlabel('Frequence (Hz)');
ylabel('Amplitude');
legend('Avant', 'Apres');
title('Spectres avant et apres filtrage');

w = 2*pi*[10 50];
Hw = squeeze(freqresp(HA, w));
gain = abs(Hw)
phase = angle(Hw)*180/pi
