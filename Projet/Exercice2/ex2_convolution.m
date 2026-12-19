% Exercice 2 - Q2/Q3 : sortie par convolution et comparaison a la theorie
clc; clear; close all;

dt = 0.001;
t = 0:dt:5;
h = 5*exp(-5*t);
x = double(t >= 0 & t < 1);

y = conv(x, h)*dt;
y = y(1:length(t));

y_th = (t < 1).*(1 - exp(-5*t)) + (t >= 1).*((1 - exp(-5))*exp(-5*(t - 1)));

figure;
subplot(3,1,1); plot(t, x); grid on; ylim([-0.1 1.2]); title('Entree x(t)');
subplot(3,1,2); plot(t, h); grid on; title('Reponse impulsionnelle h(t)');
subplot(3,1,3); plot(t, y, 'b', t, y_th, 'r--'); grid on; xlabel('Temps (s)'); title('Sortie y(t)'); legend('conv', 'theorie');

erreur_max = max(abs(y - y_th))
