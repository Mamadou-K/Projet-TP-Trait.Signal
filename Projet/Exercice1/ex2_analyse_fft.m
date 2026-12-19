% Exercice 1 - Q2 : analyse frequentielle par FFT
clc; clear; close all;

Fe = 2000;
T = 0.5;
t = 0:1/Fe:T-1/Fe;
N = length(t);

rng(1);
x = sin(2*pi*10*t) + 0.5*sin(2*pi*50*t) + 0.2*randn(size(t));

X = fft(x);
f = (0:N-1)*Fe/N;
A = 2*abs(X)/N;

figure;
plot(f(1:N/2), A(1:N/2));
grid on;
xlim([0 150]);
xlabel('Frequence (Hz)');
ylabel('Amplitude');
title('Spectre d''amplitude de x(t)');

df = Fe/N;
