% TP Fourier - Exercice 2 : DFT d'un signal compose de 15 Hz et 40 Hz
clc; clear; close all;

fs = 200;
t = 0:1/fs:1;
x = sin(2*pi*15*t) + 0.5*sin(2*pi*40*t);

figure;
plot(t, x); grid on;
title('Signal compose');
xlabel('Temps (s)'); ylabel('Amplitude');

N = length(x);
X = fft(x);
f = (0:N-1)*(fs/N);

figure;
plot(f, abs(X)); grid on; xlim([0 fs/2]);
title('Spectre de frequence du signal compose');
xlabel('Frequence (Hz)'); ylabel('Amplitude');
