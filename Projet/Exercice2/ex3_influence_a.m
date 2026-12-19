% Exercice 2 - Q4 : influence du parametre a (h_a(t) = a e^{-at} u(t))
clc; clear; close all;

dt = 0.001;
t = 0:dt:5;
x = double(t >= 0 & t < 1);

h2 = 2*exp(-2*t);   y2 = conv(x, h2)*dt;   y2 = y2(1:length(t));
h5 = 5*exp(-5*t);   y5 = conv(x, h5)*dt;   y5 = y5(1:length(t));
h10 = 10*exp(-10*t); y10 = conv(x, h10)*dt; y10 = y10(1:length(t));

figure;
subplot(2,1,1);
plot(t, h2, 'b', t, h5, 'r', t, h10, 'g');
grid on; xlim([0 2]); title('h_a(t)'); legend('a=2', 'a=5', 'a=10');

subplot(2,1,2);
plot(t, y2, 'b', t, y5, 'r', t, y10, 'g');
grid on; title('Sorties y_a(t)'); legend('a=2', 'a=5', 'a=10'); xlabel('Temps (s)');
