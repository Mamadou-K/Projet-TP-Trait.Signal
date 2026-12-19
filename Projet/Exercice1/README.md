# Exercice 1 — Génération et analyse fréquentielle d'un signal

## Énoncé résumé
x(t) = sin(2π·10·t) + 0,5·sin(2π·50·t) + b(t) ; T = 0,5 s ; Fe = 2000 Hz ; bruit d'amplitude 0,2.

## Contenu

| Fichier | Question | Description |
|---------|----------|-------------|
| `spectre.m` | — | Fonction : génère le signal, renvoie f et le spectre normalisé 2\|X\|/N |
| `ex1_generation.m` | Q1 | Vecteur temps, composantes, bruit, signal composite |
| `ex2_analyse_fft.m` | Q2 | `fft`, vecteur fréquentiel, spectre, détection des pics |
| `ex3_echantillonnage.m` | Q3 | Influence de Fe et de T |
| `ex4_bruit.m` | Q4 | Influence de l'amplitude du bruit |

## Q1 — Génération
- N = Fe·T = 1000 points, Δt = 0,5 ms.
- Le 10 Hz a 5 périodes sur 0,5 s (période 0,1 s) ; le 50 Hz en a 25 (période 20 ms).
- Le bruit déforme la courbe et masque surtout le 50 Hz dans le domaine temporel.

![Signal](figures/fig01_signal.png)

## Q2 — Analyse fréquentielle
- Vecteur fréquentiel : f_k = k·Fe/N ; résolution **Δf = 2 Hz**.
- 10 Hz et 50 Hz sont des multiples de 2 Hz : chaque sinusoïde tombe sur une raie exacte, sans fuite spectrale.
- Normalisation 2\|X\|/N : amplitudes lues ≈ **1** (10 Hz) et ≈ **0,5** (50 Hz).
- Plancher de bruit de l'ordre de 0,01 à 0,05, réparti jusqu'à Fe/2 = 1000 Hz.

![Spectre](figures/fig02_spectre.png)

## Q3 — Paramètres d'échantillonnage

| Fe (Hz) | Résultat |
|---------|----------|
| 2000, 500 | raies correctes à 10 et 50 Hz |
| 120 | correct (Fe/2 = 60 Hz > 50 Hz) mais proche de la limite |
| 80 | **repliement** : le 50 Hz apparaît à \|50 − 80\| = 30 Hz |

| T (s) | Δf (Hz) | Résultat |
|-------|---------|----------|
| 0,1 | 10 | raies larges, peu précises |
| 0,13 | ≈ 7,7 | nombre non entier de périodes : **fuite spectrale** |
| 0,5 | 2 | raies nettes |
| 2 | 0,5 | raies très fines |

Règle : Fe > 2·f_max (Shannon) et T assez long pour que 1/T sépare les fréquences d'intérêt.

![Fe](figures/fig03_influence_Fe.png)
![T](figures/fig04_influence_T.png)

## Q4 — Bruit
Le plancher de bruit croît proportionnellement à l'amplitude du bruit ; les raies gardent leur hauteur (1 et 0,5). À 0,05 le spectre est presque propre, à 0,2 les deux raies sont nettes, à 1 le bruit est comparable à la raie 50 Hz, à 2 elle devient difficile à distinguer.

![Bruit](figures/fig05_influence_bruit.png)

**Conclusion :** l'énergie d'une sinusoïde se concentre dans une raie alors que celle du bruit blanc se répartit sur toutes les fréquences, d'où l'intérêt de la FFT. Quand le rapport signal/bruit baisse, il faut allonger T, moyenner des spectres ou filtrer.
