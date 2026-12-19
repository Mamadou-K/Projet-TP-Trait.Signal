% Exercice 1 - Q1 : generation du signal
clc; clear; close all;

f1 = 10;
f2 = 50;
Fe = 2000;
T = 0.5;
t = 0:1/Fe:T-1/Fe;

x1 = sin(2*pi*f1*t);
x2 = 0.5*sin(2*pi*f2*t);
rng(1);
b = 0.2*randn(size(t));
x = x1 + x2 + b;

figure;
subplot(2,1,1);
plot(t, x1, 'b', t, x2, 'r');
grid on;
xlabel('Temps (s)');
ylabel('Amplitude');
title('Composantes sinusoidales');
legend('10 Hz', '50 Hz (0,5)');

subplot(2,1,2);
plot(t, x, 'k');
grid on;
xlabel('Temps (s)');
ylabel('Amplitude');
title('Signal composite bruite x(t)');