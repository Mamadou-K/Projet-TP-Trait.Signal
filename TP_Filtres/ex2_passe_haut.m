% TP Filtres - Exercice 2 : filtre FIR passe-haut (signal 50 Hz + derive 5 Hz)
clc; clear; close all;

fs = 500;
t = 0:1/fs:1;
f_signal = 50;
f_noise = 5;
signal = sin(2*pi*f_signal*t) + 0.5*sin(2*pi*f_noise*t);

fc = 20;
order = 20;
b = fir1(order, fc/(fs/2), 'high');
signal_filtered = filter(b, 1, signal);

figure;
subplot(2,1,1); plot(t, signal); title('Signal bruite avant filtrage');
xlabel('Temps (s)'); ylabel('Amplitude'); grid on;
subplot(2,1,2); plot(t, signal_filtered); title('Signal filtre (passe-haut)');
xlabel('Temps (s)'); ylabel('Amplitude'); grid on;

figure;
freqz(b, 1, 512, fs);
title('Reponse en frequence du filtre passe-haut');

% Variante ordre 100
b100 = fir1(100, fc/(fs/2), 'high');
y100 = filter(b100, 1, signal);

figure;
subplot(2,1,1); plot(t, y100); grid on;
title('Passe-haut d''ordre 100'); xlabel('Temps (s)');
subplot(2,1,2); freqz(b100, 1, 512, fs);
