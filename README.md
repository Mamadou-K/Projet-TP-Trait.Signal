# 📡 Théorie du Signal — TP et Projet sous MATLAB

![ISI](https://img.shields.io/badge/ISI-Ariana-1565C0?style=for-the-badge)
![Niveau](https://img.shields.io/badge/Niveau-L2SE-2E7D32?style=for-the-badge)
![Langage](https://img.shields.io/badge/Langage-MATLAB-E65100?style=for-the-badge)
![Toolboxes](https://img.shields.io/badge/Toolboxes-Symbolic%20%7C%20Control%20%7C%20Signal-0A2342?style=for-the-badge)

**Institut Supérieur Informatique — Ariana**
Module : Technologies multimédia / Théorie du signal · Année universitaire 2026 – 2027

---

## 📋 Description

Ce dépôt rassemble les **trois TP** (Fourier, Laplace, Filtres) et le **projet de TP** de Théorie du signal, avec pour chaque exercice : un script MATLAB commenté, les résultats attendus et leur interprétation.

| Partie | Thème | Fonctions MATLAB principales |
|--------|-------|------------------------------|
| **TP Fourier** (TP n°3) | Séries de Fourier, DFT, spectrogramme | `square`, `fft`, `spectrogram` |
| **TP Laplace** | Transformée de Laplace, pôles, stabilité, filtre RC | `laplace`, `ilaplace`, `tf`, `step`, `lsim`, `freqresp` |
| **TP Filtres** (TP n°4) | Filtres FIR passe-bas, passe-haut, passe-bande | `fir1`, `filter`, `freqz` |
| **Projet** | 4 exercices de synthèse (FFT, SLIT, filtres RC, Laplace + filtrage) | `conv`, `bode`, `bodeplot`, `stepinfo` |

---

## 📁 Structure du repository

```
Theorie-du-Signal/
│
├── 📄 README.md                          ← ce fichier
├── 📄 .gitignore
│
├── 📁 Documents/                         ← énoncés (PDF) et rapport
│   ├── README.md
│   └── Enonces/
│       ├── TP3_Series_et_Transformee_de_Fourier.pdf
│       ├── TP_Laplace_MATLAB.pdf
│       ├── TP4_Filtres.pdf
│       └── Projet_Theorie_du_Signal.pdf
│
├── 📁 TP_Fourier/                        ← séries de Fourier, DFT, spectrogramme
│   ├── README.md
│   ├── ex1_serie_carre.m
│   ├── ex2_dft_composite.m
│   ├── ex3_spectrogramme.m
│   ├── ex4_comparaison_spectres.m
│   └── figures/
│
├── 📁 TP_Laplace/                        ← Laplace et systèmes analogiques
│   ├── README.md
│   ├── ex1_transformees_usuelles.m
│   ├── ex2_systeme_ordre2.m
│   ├── ex3_poles_stabilite.m
│   ├── ex4_filtre_RC.m
│   └── figures/
│
├── 📁 TP_Filtres/                        ← filtres numériques FIR
│   ├── README.md
│   ├── ex1_passe_bas_fir.m
│   ├── ex2_passe_haut.m
│   ├── ex3_passe_bande.m
│   └── figures/
│
└── 📁 Projet/                            ← 🎯 PROJET PRINCIPAL
    ├── README.md
    ├── Exercice1_Fourier/                (+ spectre.m)
    ├── Exercice2_SLIT/
    ├── Exercice3_Filtres_RC/
    └── Exercice4_Laplace_Filtrage/
```

Chaque dossier d'exercice contient son `README.md`, ses scripts `.m` et ses `figures/`.

---

## 🔑 Résultats clés

| Grandeur | Valeur |
|----------|--------|
| Raies du signal composé du projet (Fe = 2000 Hz, T = 0,5 s) | 10 Hz (amplitude 1) et 50 Hz (0,5), résolution Δf = 2 Hz |
| Repliement si Fe = 80 Hz | la composante 50 Hz apparaît à 30 Hz |
| h(t) = 5e⁻⁵ᵗu(t) | H(p) = 5/(p+5), pôle −5, stable, τ = 0,2 s |
| Filtre RC (1 kΩ, 3,3 µF) | τ = 3,3 ms, fc ≈ 48,2 Hz |
| Filtre RC (1 kΩ, 6,8 µF) | τ = 6,8 ms, fc ≈ 23,4 Hz |
| Gain à 10 Hz / 50 Hz (3,3 µF) | 0,979 / 0,694 |
| Gain à 10 Hz / 50 Hz (6,8 µF) | 0,920 / 0,424 |
| FIR ordre 20 vs 100 (fc = 15 Hz, fs = 500 Hz) | gain à 50 Hz : 0,033 vs ≈ 0 |

---

## ⚙️ Exécuter les scripts

### Prérequis

- MATLAB R2016b ou plus récent
- **Symbolic Math Toolbox** : `syms`, `laplace`, `ilaplace`, `partfrac`, `limit`
- **Control System Toolbox** : `tf`, `step`, `lsim`, `bode`, `pole`, `pzmap`, `minreal`, `freqresp`, `stepinfo`
- **Signal Processing Toolbox** : `fir1`, `freqz`, `spectrogram`, `findpeaks`

> Pas de licence personnelle ? Utilisez la licence du collège, **MATLAB Online (basic)** (20 h/mois, gratuit) ou les ordinateurs du laboratoire.

### Lancer un script

```matlab
cd TP_Filtres
ex1_passe_bas_fir        % exécute le script
```

Dans VS Code : installer l'extension **MATLAB** (MathWorks), renseigner `matlab.installPath`, ouvrir le dossier de l'exercice puis cliquer sur **Run**.

> Pour `Projet/Exercice1_Fourier`, la fonction `spectre.m` doit rester dans le même dossier que les scripts.

### Fichier audio (TP Fourier, exercice 3)

Placez votre fichier `audio_sample.wav` dans `TP_Fourier/`. S'il est absent, le script utilise un signal de test (balayage de fréquence 200 → 3000 Hz).

---

## 🖼️ À propos des figures

Les images de `figures/` sont des **figures de référence** montrant l'allure attendue des résultats. Elles ne proviennent pas de MATLAB : pour le rapport, exécutez les scripts et utilisez **vos propres** figures et captures d'écran.

---

## 📝 Conventions de code

```matlab
% Nommage : snake_case (variables et fichiers)
% Un script = un exercice (ou une question du projet)
% En-tête de chaque script : clc; clear; close all;
% Graine fixée par rng(1) quand un bruit aléatoire est utilisé
% Ajouter les unités et un titre à chaque figure
```

---

## 📊 Progression

- [x] TP Fourier — séries, DFT, spectrogramme, comparaison de spectres
- [x] TP Laplace — transformées, système du 2e ordre, stabilité, filtre RC
- [x] TP Filtres — passe-bas, passe-haut, passe-bande (FIR)
- [x] Projet — exercices 1 à 4
- [ ] Rapport : insérer vos captures MATLAB et remettre avant le **27 décembre**

---

## 📧 Contact

**Étudiants :** Bouras Khalil Mahmoud | Bechaieb Mohamed Wassim
**Module :** Théorie du signal
**Année universitaire :** 2026 – 2027

---

*Réalisé dans le cadre du module Théorie du signal — ISI Ariana*
