% TP Fourier - Exercice 3 : spectrogramme d'un signal audio
clc; clear; close all;

fs = 8000;
t = 0:1/fs:3;
y = chirp(t, 200, 3, 3000);

figure;
spectrogram(y, 256, 200, 256, fs, 'yaxis');
title('Spectrogramme du signal audio');
