% Exercice 1 - Q3 : influence de Fe et de T
clc; clear; close all;

% (a) Influence de Fe (T = 0.5 s)
T = 0.5;

t1 = 0:1/2000:T-1/2000; N1 = length(t1);
x1 = sin(2*pi*10*t1) + 0.5*sin(2*pi*50*t1) + 0.2*randn(size(t1));
f1 = (0:N1-1)*2000/N1; A1 = 2*abs(fft(x1))/N1; n1 = floor(N1/2);

t2 = 0:1/500:T-1/500; N2 = length(t2);
x2 = sin(2*pi*10*t2) + 0.5*sin(2*pi*50*t2) + 0.2*randn(size(t2));
f2 = (0:N2-1)*500/N2; A2 = 2*abs(fft(x2))/N2; n2 = floor(N2/2);

t3 = 0:1/120:T-1/120; N3 = length(t3);
x3 = sin(2*pi*10*t3) + 0.5*sin(2*pi*50*t3) + 0.2*randn(size(t3));
f3 = (0:N3-1)*120/N3; A3 = 2*abs(fft(x3))/N3; n3 = floor(N3/2);

t4 = 0:1/80:T-1/80; N4 = length(t4);
x4 = sin(2*pi*10*t4) + 0.5*sin(2*pi*50*t4) + 0.2*randn(size(t4));
f4 = (0:N4-1)*80/N4; A4 = 2*abs(fft(x4))/N4; n4 = floor(N4/2);

figure;
subplot(2,2,1); plot(f1(1:n1), A1(1:n1)); grid on; title('Fe = 2000 Hz'); xlabel('Hz'); ylabel('Amplitude');
subplot(2,2,2); plot(f2(1:n2), A2(1:n2)); grid on; title('Fe = 500 Hz'); xlabel('Hz'); ylabel('Amplitude');
subplot(2,2,3); plot(f3(1:n3), A3(1:n3)); grid on; title('Fe = 120 Hz'); xlabel('Hz'); ylabel('Amplitude');
subplot(2,2,4); plot(f4(1:n4), A4(1:n4)); grid on; title('Fe = 80 Hz'); xlabel('Hz'); ylabel('Amplitude');

% (b) Influence de T (Fe = 2000 Hz)
Fe = 2000;

ta = 0:1/Fe:0.1-1/Fe; Na = length(ta);
xa = sin(2*pi*10*ta) + 0.5*sin(2*pi*50*ta) + 0.2*randn(size(ta));
fa = (0:Na-1)*Fe/Na; Aa = 2*abs(fft(xa))/Na; na = floor(Na/2);

tb = 0:1/Fe:0.13-1/Fe; Nb = length(tb);
xb = sin(2*pi*10*tb) + 0.5*sin(2*pi*50*tb) + 0.2*randn(size(tb));
fb = (0:Nb-1)*Fe/Nb; Ab = 2*abs(fft(xb))/Nb; nb = floor(Nb/2);

tc = 0:1/Fe:0.5-1/Fe; Nc = length(tc);
xc = sin(2*pi*10*tc) + 0.5*sin(2*pi*50*tc) + 0.2*randn(size(tc));
fc = (0:Nc-1)*Fe/Nc; Ac = 2*abs(fft(xc))/Nc; nc = floor(Nc/2);

td = 0:1/Fe:2-1/Fe; Nd = length(td);
xd = sin(2*pi*10*td) + 0.5*sin(2*pi*50*td) + 0.2*randn(size(td));
fd = (0:Nd-1)*Fe/Nd; Ad = 2*abs(fft(xd))/Nd; nd = floor(Nd/2);

figure;
subplot(2,2,1); plot(fa(1:na), Aa(1:na)); grid on; xlim([0 100]); title('T = 0.10 s'); xlabel('Hz'); ylabel('Amplitude');
subplot(2,2,2); plot(fb(1:nb), Ab(1:nb)); grid on; xlim([0 100]); title('T = 0.13 s'); xlabel('Hz'); ylabel('Amplitude');
subplot(2,2,3); plot(fc(1:nc), Ac(1:nc)); grid on; xlim([0 100]); title('T = 0.50 s'); xlabel('Hz'); ylabel('Amplitude');
subplot(2,2,4); plot(fd(1:nd), Ad(1:nd)); grid on; xlim([0 100]); title('T = 2.00 s'); xlabel('Hz'); ylabel('Amplitude');
