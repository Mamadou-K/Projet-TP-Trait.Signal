% Exercice 4 - 2e partie, Q5 : comparaison C = 3,3 uF et C = 6,8 uF
clc; clear; close all;

Fe = 2000;
T = 0.5;
t = 0:1/Fe:T-1/Fe;
N = length(t);

rng(1);
x = sin(2*pi*10*t) + 0.5*sin(2*pi*50*t) + 0.2*randn(size(t));
f = (0:N-1)*Fe/N;

H1 = tf(1, [1e3*3.3e-6 1]);
y1 = lsim(H1, x, t);
A1 = 2*abs(fft(y1))/N;

H2 = tf(1, [1e3*6.8e-6 1]);
y2 = lsim(H2, x, t);
A2 = 2*abs(fft(y2))/N;

figure;
subplot(2,1,1);
plot(t, y1, 'b', t, y2, 'r');
grid on;
xlim([0 0.3]);
legend('C = 3,3 uF', 'C = 6,8 uF');
title('Sorties');

subplot(2,1,2);
plot(f(1:N/2), A1(1:N/2), 'b', f(1:N/2), A2(1:N/2), 'r');
grid on;
xlim([0 150]);
legend('C = 3,3 uF', 'C = 6,8 uF');
title('Spectres des sorties');