% TP Fourier - Exercice 4 : spectres d'un sinus, d'un carre et d'un bruit blanc
clc; clear; close all;

Fe = 1000;
t = 0:1/Fe:1-1/Fe;
N = length(t);
f = (0:N-1)*Fe/N;

sin_wave = sin(2*pi*10*t);
square_wave = square(2*pi*10*t);
noise_signal = randn(size(t));

S1 = abs(fft(sin_wave));
S2 = abs(fft(square_wave));
S3 = abs(fft(noise_signal));

figure;
subplot(3,1,1); plot(f(1:N/2), S1(1:N/2)); grid on; title('Spectre du signal sinusoidal'); xlabel('Frequence (Hz)'); ylabel('|X|');
subplot(3,1,2); plot(f(1:N/2), S2(1:N/2)); grid on; title('Spectre du signal carre'); xlabel('Frequence (Hz)'); ylabel('|X|');
subplot(3,1,3); plot(f(1:N/2), S3(1:N/2)); grid on; title('Spectre du bruit blanc'); xlabel('Frequence (Hz)'); ylabel('|X|');
