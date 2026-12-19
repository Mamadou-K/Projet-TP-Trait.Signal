% TP Fourier - Exercice 1 : serie de Fourier d'un signal carre (5 Hz, amplitude 1)
clc; clear; close all;

t = 0:0.001:1;
f = 5;
square_wave = square(2*pi*f*t);

% 5 premieres harmoniques impaires (k = 1, 3, 5, 7, 9)
x_approx = (4/pi)*(sin(2*pi*f*t) + (1/3)*sin(2*pi*3*f*t) + (1/5)*sin(2*pi*5*f*t) + (1/7)*sin(2*pi*7*f*t) + (1/9)*sin(2*pi*9*f*t));

figure;
plot(t, square_wave, 'b', t, x_approx, 'r');
grid on;
xlabel('Temps (s)'); ylabel('Amplitude');
title('Signal carre et approximation par 5 harmoniques');
legend('Signal carre', 'Approximation serie de Fourier');

% Comparaison 1, 3 et 5 harmoniques impaires (sans boucle)
xa1 = (4/pi)*sin(2*pi*f*t);
xa3 = xa1 + (4/pi)*(1/3)*sin(2*pi*3*f*t) + (4/pi)*(1/5)*sin(2*pi*5*f*t);
xa5 = x_approx;

figure;
subplot(3,1,1); plot(t, square_wave, 'b', t, xa1, 'r'); grid on; title('1 harmonique impaire'); ylim([-1.4 1.4]);
subplot(3,1,2); plot(t, square_wave, 'b', t, xa3, 'r'); grid on; title('3 harmoniques impaires'); ylim([-1.4 1.4]);
subplot(3,1,3); plot(t, square_wave, 'b', t, xa5, 'r'); grid on; title('5 harmoniques impaires'); ylim([-1.4 1.4]);
