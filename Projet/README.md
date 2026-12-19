# 🎯 Projet de TP — Analyse, modélisation et traitement des signaux

Énoncé : `../Documents/Enonces/Projet_Theorie_du_Signal.pdf` · Remise du rapport : **avant le 27 décembre**.

| Dossier | Thème | Questions | Scripts |
|---------|-------|-----------|---------|
| `Exercice1_Fourier/` | Signal bruité et transformée de Fourier | Q1–Q4 | `ex1` à `ex4` + `spectre.m` |
| `Exercice2_SLIT/` | Réponse impulsionnelle et convolution | Q1–Q4 | `ex1` à `ex3` |
| `Exercice3_Filtres_RC/` | Fonctions de transfert et diagrammes de Bode | Q1–Q4 | `ex1`, `ex2` |
| `Exercice4_Laplace_Filtrage/` | Réponse indicielle et filtrage du signal | Q1–Q6 | `ex1` à `ex4` |

## Ordre de travail conseillé
1. Exécuter les scripts de l'exercice, observer et capturer l'écran MATLAB.
2. Comparer vos résultats aux valeurs attendues du `README.md` de l'exercice.
3. Rédiger les interprétations avec vos propres mots dans le rapport.

## Question 6 — Synthèse générale (à rédiger dans le rapport)
1. **Fourier et analyse fréquentielle :** la DFT révèle fréquences et amplitudes, même dans un signal bruité ; Δf = 1/T et la bande utile va jusqu'à Fe/2.
2. **Réponse impulsionnelle :** elle caractérise un SLIT (y = x * h) et renseigne sur la stabilité et la rapidité.
3. **Laplace :** la convolution devient un produit S(p) = H(p)E(p) ; les pôles donnent la stabilité et la transformée inverse la réponse temporelle.
4. **Fonction de transfert, Bode, filtre RC :** p = jω donne H(jω), dont le module en dB et la phase forment le diagramme de Bode ; le pôle −1/τ relie constante de temps et fréquence de coupure.
5. **Conclusions :** théorie et simulation concordent ; le réglage de R et C arbitre entre atténuation du bruit, rapidité et retard de phase.
