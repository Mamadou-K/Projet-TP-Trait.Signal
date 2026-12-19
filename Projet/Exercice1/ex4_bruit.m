% Exercice 1 - Q4 : influence de l'amplitude du bruit
clc; clear; close all;

Fe = 2000;
T = 0.5;
t = 0:1/Fe:T-1/Fe;
N = length(t);
f = (0:N-1)*Fe/N;
s = sin(2*pi*10*t) + 0.5*sin(2*pi*50*t);

x1 = s + 0.05*randn(size(t)); A1 = 2*abs(fft(x1))/N;
x2 = s + 0.2*randn(size(t));  A2 = 2*abs(fft(x2))/N;
x3 = s + 1*randn(size(t));    A3 = 2*abs(fft(x3))/N;
x4 = s + 2*randn(size(t));    A4 = 2*abs(fft(x4))/N;

figure;
subplot(2,2,1); plot(f(1:500), A1(1:500)); grid on; xlim([0 150]); title('Amplitude du bruit = 0.05'); xlabel('Hz'); ylabel('Amplitude');
subplot(2,2,2); plot(f(1:500), A2(1:500)); grid on; xlim([0 150]); title('Amplitude du bruit = 0.20'); xlabel('Hz'); ylabel('Amplitude');
subplot(2,2,3); plot(f(1:500), A3(1:500)); grid on; xlim([0 150]); title('Amplitude du bruit = 1.00'); xlabel('Hz'); ylabel('Amplitude');
subplot(2,2,4); plot(f(1:500), A4(1:500)); grid on; xlim([0 150]); title('Amplitude du bruit = 2.00'); xlabel('Hz'); ylabel('Amplitude');