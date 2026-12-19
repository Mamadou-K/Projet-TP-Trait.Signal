# Exercice 4 — Étude temporelle par Laplace et filtrage d'un signal

## Contenu

| Fichier | Question | Description |
|---------|----------|-------------|
| `ex1_reponse_indicielle.m` | Partie 1, Q1–Q2 | S(p), `ilaplace`, valeurs initiale/finale, `step` vs théorie |
| `ex2_influence_tau.m` | Partie 1, Q3 | Quatre valeurs de τ |
| `ex3_filtrage_signal.m` | Partie 2, Q4 | `lsim`, spectres avant/après, gain et phase |
| `ex4_comparaison_C.m` | Partie 2, Q5 | C = 3,3 µF contre C = 6,8 µF |

## Partie 1 — Réponse indicielle du RC passe-bas

### Q1 — Théorie
- E(p) = 1/p ; S(p) = 1/(p(1+τp)) = 1/p − 1/(p+1/τ).
- **s(t) = (1 − e⁻ᵗ/τ)·u(t)**, τ = 3,3 ms.
- Valeur initiale lim p·S(p) (p→∞) = 0 ; valeur finale lim p·S(p) (p→0) = **1**.
- 63 % atteints à t = τ ≈ **3,3 ms** ; 95 % à 3τ ≈ 9,9 ms.

### Q2 — Simulation
`step` et la formule théorique sont confondues (écart de l'ordre de la précision numérique). Aucun dépassement : pôle réel unique en −1/τ ≈ −303 rad/s. Établissement à 5 % ≈ 9,9 ms, temps de montée 10–90 % ≈ 7,3 ms.

![Step](figures/fig12_step.png)

### Q3 — Constante de temps

| R | C | τ (ms) | 63 % (ms) | 5 % ≈ 3τ (ms) |
|---|---|--------|-----------|-----------------|
| 500 Ω | 1 µF | 0,5 | 0,5 | 1,5 |
| 1 kΩ | 3,3 µF | 3,3 | 3,3 | 9,9 |
| 2 kΩ | 3,3 µF | 6,6 | 6,6 | 19,8 |
| 1 kΩ | 6,8 µF | 6,8 | 6,8 | 20,4 |

Plus τ est grand, plus la réponse est lente et plus f_c = 1/(2πτ) est basse.

![Tau](figures/fig13_tau.png)

## Partie 2 — Filtrage du signal composite (Fe = 2000 Hz, T = 0,5 s)

### Q4 — Résultats attendus (C = 3,3 µF, f_c ≈ 48,2 Hz)

| Composante | Entrée | \|H\| | dB | Phase | Sortie |
|------------|--------|-------|----|-------|--------|
| 10 Hz | 1 | 0,979 | −0,18 | −11,7° | ≈ 0,98 |
| 50 Hz | 0,5 | 0,694 | −3,17 | −46,0° | ≈ 0,35 |

Le 10 Hz est conservé ; le 50 Hz, proche de f_c, n'est réduit que d'environ 31 %. Le bruit large bande est atténué au-delà de f_c (−20 dB/décade). Le retard de phase vaut ≈ 3,3 ms à 10 Hz. Ces valeurs sont cohérentes avec le Bode de l'exercice 3.

![Temps](figures/fig14_filtrage_temps.png)
![Spectres](figures/fig15_filtrage_spectres.png)

### Q5 — Comparaison des deux capacités

| Configuration | f_c (Hz) | Gain 10 Hz | Sortie 10 Hz | Gain 50 Hz | Sortie 50 Hz | Phase 10 Hz |
|---------------|----------|------------|--------------|------------|--------------|-------------|
| C = 3,3 µF | 48,2 | 0,979 | 0,98 | 0,694 | 0,35 | −11,7° |
| C = 6,8 µF | 23,4 | 0,920 | 0,92 | 0,424 | 0,21 | −23,1° |

**Choix : C = 6,8 µF.** Elle atténue mieux le 50 Hz (−7,5 dB contre −3,2 dB) tout en gardant 92 % du 10 Hz. Le rapport 50 Hz / 10 Hz passe de 0,35 à 0,23. Le coût est un retard de phase plus grand (≈ 6,4 ms à 10 Hz). Un premier ordre reste peu sélectif : une fc ≈ 20 Hz est un bon compromis ici, et un ordre supérieur séparerait mieux les composantes.

![Comparaison](figures/fig16_comparaison_C.png)

**Conclusion :** la théorie (Laplace, Bode) et la simulation concordent, et le réglage de f_c arbitre entre atténuation du bruit, conservation du signal utile et retard.
