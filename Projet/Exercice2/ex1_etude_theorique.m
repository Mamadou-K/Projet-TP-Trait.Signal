% Exercice 2 - Q1 : reponse impulsionnelle, H(p), poles, reponse a l'echelon
clc; clear; close all;

dt = 0.001;
t = 0:dt:5;
h = 5*exp(-5*t);

figure;
plot(t, h);
grid on;
xlabel('Temps (s)');
ylabel('h(t)');
title('h(t) = 5e^{-5t}u(t)');

syms tt p
H = laplace(5*exp(-5*tt), tt, p)
Hs = tf(5, [1 5]);
pole(Hs)
isstable(Hs)        
y_ech = ilaplace(H/p, p, tt)
