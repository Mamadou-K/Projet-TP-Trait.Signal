% TP Filtres - Exercice 3 : filtre FIR passe-bande (conserver 30 Hz)
clc; clear; close all;

fs = 500;
t = 0:1/fs:1;
signal = sin(2*pi*10*t) + sin(2*pi*30*t) + sin(2*pi*70*t);

order = 20;
f_low = 25;
f_high = 35;
b = fir1(order, [f_low f_high]/(fs/2), 'bandpass');
signal_filtered = filter(b, 1, signal);

figure;
subplot(2,1,1); plot(t, signal); title('Signal original');
xlabel('Temps (s)'); ylabel('Amplitude'); grid on;
subplot(2,1,2); plot(t, signal_filtered); title('Signal filtre (passe-bande)');
xlabel('Temps (s)'); ylabel('Amplitude'); grid on;

figure;
freqz(b, 1, 512, fs);
title('Reponse en frequence (ordre 20)');

% Verification spectrale avec ordre 100
b100 = fir1(100, [f_low f_high]/(fs/2), 'bandpass');
yf = filter(b100, 1, signal);
N = length(t);
f = (0:N-1)*fs/N;
X = 2*abs(fft(signal))/N;
Y = 2*abs(fft(yf))/N;

figure;
plot(f(1:floor(N/2)), X(1:floor(N/2)), 'b', f(1:floor(N/2)), Y(1:floor(N/2)), 'r');
xlim([0 100]); grid on;
legend('Avant', 'Apres (ordre 100)');
xlabel('Frequence (Hz)'); ylabel('Amplitude');
title('Spectres avant et apres filtrage');
