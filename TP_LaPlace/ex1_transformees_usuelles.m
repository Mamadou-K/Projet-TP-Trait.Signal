% TP Laplace - Exercice 1 : transformees usuelles et proprietes
clc; clear; close all;

syms t p
s1 = 3*heaviside(t);
s2 = 2*exp(-5*t)*heaviside(t);
s3 = heaviside(t - 2);
s4 = sin(3*t)*heaviside(t);

S1 = laplace(s1, t, p)
S2 = laplace(s2, t, p)
S3 = laplace(s3, t, p)
S4 = laplace(s4, t, p)

Su = laplace(heaviside(t), t, p);
verif_retard = simplify(S3 - exp(-2*p)*Su)

f = t*exp(-t);
F = laplace(f, t, p);
dF = laplace(diff(f, t), t, p);
verif_deriv = simplify(dF - (p*F - subs(f, t, 0)))

s2_retrouve = ilaplace(S2, p, t)