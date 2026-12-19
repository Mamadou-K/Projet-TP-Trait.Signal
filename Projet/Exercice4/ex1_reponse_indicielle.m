% Exercice 4 - 1re partie, Q1/Q2 : reponse indicielle du RC passe-bas
clc; clear; close all;

R = 1e3;
C = 3.3e-6;
tau = R*C

syms p t_s
S = 1/(p*(1 + tau*p));
s_t = ilaplace(partfrac(S, p), p, t_s)
s_inf = limit(p*S, p, 0)
s_0 = limit(p*S, p, inf)

HA = tf(1, [tau 1]);
t = 0:1e-5:0.025;
y_sim = step(HA, t);
y_th = 1 - exp(-t/tau);

figure;
plot(t*1e3, y_sim, 'b', t*1e3, y_th, 'r--');
hold on;
plot(tau*1e3, 1 - exp(-1), 'ko');
yline(0.632, ':');
grid on;
xlabel('Temps (ms)');
ylabel('Sortie');
legend('step', 'theorie', 't = \tau');
title('Reponse indicielle du filtre RC');

erreur = max(abs(y_sim(:) - y_th(:)))
info = stepinfo(HA, 'SettlingTimeThreshold', 0.05)
