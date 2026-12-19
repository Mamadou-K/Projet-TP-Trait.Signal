% TP Filtres - Exercice 1 : filtre FIR passe-bas (signal 10 Hz + bruit 50 Hz)
clc; clear; close all;

fs = 500;
t = 0:1/fs:1;
f_signal = 10;
f_noise = 50;
signal = sin(2*pi*f_signal*t) + 0.5*sin(2*pi*f_noise*t);

fc = 15;
order = 20;
b = fir1(order, fc/(fs/2), 'low');
signal_filtered = filter(b, 1, signal);

figure;
subplot(2,1,1); plot(t, signal); title('Signal bruite avant filtrage');
xlabel('Temps (s)'); ylabel('Amplitude'); grid on;
subplot(2,1,2); plot(t, signal_filtered); title('Signal filtre (passe-bas)');
xlabel('Temps (s)'); ylabel('Amplitude'); grid on;

figure;
freqz(b, 1, 512, fs);
title('Reponse en frequence du filtre passe-bas');

% Variante ordre 100
b100 = fir1(100, fc/(fs/2), 'low');
[h100, f] = freqz(b100, 1, 512, fs);
[h20, f20] = freqz(b, 1, 512, fs);

figure;
plot(f, abs(h100), 'b', f20, abs(h20), 'r--');
grid on;
legend('ordre 100', 'ordre 20');
xlabel('Frequence (Hz)'); ylabel('|H|');
title('Influence de l''ordre du filtre FIR');
