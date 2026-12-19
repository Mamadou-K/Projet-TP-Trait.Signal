% Exercice 4 - 1re partie, Q3 : influence de la constante de temps
clc; clear; close all;

t = 0:1e-5:0.05;

tau1 = 500*1e-6;
tau2 = 1000*3.3e-6;
tau3 = 1000*6.8e-6;
tau4 = 2000*3.3e-6;

y1 = step(tf(1, [tau1 1]), t);
y2 = step(tf(1, [tau2 1]), t);
y3 = step(tf(1, [tau3 1]), t);
y4 = step(tf(1, [tau4 1]), t);

figure;
plot(t*1e3, y1, 'b', t*1e3, y2, 'r', t*1e3, y3, 'g', t*1e3, y4, 'k');
grid on;
legend('R=500, C=1 uF, tau=0.50 ms', 'R=1k, C=3.3 uF, tau=3.30 ms', 'R=1k, C=6.8 uF, tau=6.80 ms', 'R=2k, C=3.3 uF, tau=6.60 ms', 'Location', 'southeast');
xlabel('Temps (ms)');
ylabel('Sortie');
title('Influence de la constante de temps');
