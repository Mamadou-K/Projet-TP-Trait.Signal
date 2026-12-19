% TP Laplace - Exercice 3 : position des poles et stabilite
clc; clear; close all;

s = tf('s');
H1 = (s + 1)/(s^2 + 3*s + 2);
H2 = 1/(s^2 + 4);
H3 = 1/(s^2 - s - 6);
H4 = 1/(s^2 + 2*s + 5);

pole(H1)
isstable(H1)
pole(H2)
isstable(H2)
pole(H3)
isstable(H3)
pole(H4)
isstable(H4)

figure;
subplot(2,2,1); pzmap(H1); grid on; title('H1');
subplot(2,2,2); pzmap(H2); grid on; title('H2');
subplot(2,2,3); pzmap(H3); grid on; title('H3');
subplot(2,2,4); pzmap(H4); grid on; title('H4');

figure;
subplot(2,2,1); step(H1, 6); grid on; title('Reponse indicielle de H1');
subplot(2,2,2); step(H2, 10); grid on; title('Reponse indicielle de H2');
subplot(2,2,3); step(H3, 2); grid on; title('Reponse indicielle de H3');
subplot(2,2,4); step(H4, 8); grid on; title('Reponse indicielle de H4');

H1_simplifie = minreal(H1)

t = 0:0.01:20;
x = sin(2*t);
y = lsim(H2, x, t);

figure;
plot(t, y); grid on;
xlabel('Temps (s)'); ylabel('y(t)');
title('H2 : reponse a sin(2t)');
