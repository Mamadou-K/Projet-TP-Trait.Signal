% TP Laplace - Exercice 2 : reponse d'un systeme du 2e ordre H(p) = 2/(p^2+3p+2)
clc; clear; close all;

syms p t
Hs = 2/(p^2 + 3*p + 2);
Ys = Hs/p;
Ys_pf = partfrac(Ys, p)             % 1/p - 2/(p+1) + 1/(p+2)
y_ana = ilaplace(Ys_pf, p, t)       % 1 - 2*exp(-t) + exp(-2*t)
h_ana = ilaplace(Hs, p, t)          % 2*exp(-t) - 2*exp(-2*t)

s = tf('s');
H = 2/(s^2 + 3*s + 2);
tt = 0:0.01:6;
y_num = step(H, tt);

% Expression theorique ecrite directement (sans matlabFunction)
y_th = 1 - 2*exp(-tt) + exp(-2*tt);

figure;
plot(tt, y_num, 'b', tt, y_th, 'r--');
grid on;
xlabel('Temps (s)');
ylabel('y(t)');
title('Reponse indicielle : simulation et theorie');
legend('step(H)', 'y(t) theorique');

erreur_max = max(abs(y_num(:) - y_th(:)))

valeur_finale = limit(p*Ys, p, 0)
H0 = dcgain(H)
info = stepinfo(H, 'SettlingTimeThreshold', 0.05);
t_etablissement = info.SettlingTime
