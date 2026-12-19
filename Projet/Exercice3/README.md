# Exercice 3 — Modélisation et étude fréquentielle des filtres RC

## Énoncé résumé
R = 1 kΩ, C = 3,3 µF. Configuration A : sortie aux bornes de C ; configuration B : sortie aux bornes de R.

## Contenu

| Fichier | Question | Description |
|---------|----------|-------------|
| `ex1_bode.m` | Q1–Q3 | `tf`, `bodeplot` en Hz, gain et phase à fc |
| `ex2_influence_composants.m` | Q4 | Variation de R et de C |

## Q1 — Modélisation
- Maille : e(t) = R·i(t) + v_C(t), avec i = C·dv_C/dt.
- A : RC·ds/dt + s = e → **H_A(p) = 1/(1+RCp)** : passe-bas.
- B : s = R·i → **H_B(p) = RCp/(1+RCp)** : passe-haut.
- En basse fréquence C est un circuit ouvert (la tension se retrouve sur C) ; en haute fréquence c'est un court-circuit (elle se retrouve sur R).
- τ = RC = 3,3 ms ; **f_c = 1/(2πRC) ≈ 48,2 Hz** (ω_c ≈ 303 rad/s).

## Q2–Q3 — Bode et comparaison

| | H_A (passe-bas) | H_B (passe-haut) |
|---|-----------------|------------------|
| f ≪ f_c | 0 dB | +20 dB/décade, gain faible |
| f = f_c | −3 dB (0,707) | −3 dB (0,707) |
| f ≫ f_c | −20 dB/décade | 0 dB |
| Phase | 0° → −90°, **−45° à f_c** | +90° → 0°, **+45° à f_c** |

Pour H_A : phase ≈ −5,7° à f_c/10, −45° à f_c, ≈ −84° à 10·f_c.

![Bode A et B](figures/fig09_bode_AB.png)

## Q4 — Influence de R et de C

| R | C | τ (ms) | f_c (Hz) |
|---|---|--------|----------|
| 500 Ω | 3,3 µF | 1,65 | 96,5 |
| 1 kΩ | 3,3 µF | 3,3 | 48,2 |
| 2 kΩ | 3,3 µF | 6,6 | 24,1 |
| 1 kΩ | 1 µF | 1,0 | 159,2 |
| 1 kΩ | 6,8 µF | 6,8 | 23,4 |
| 1 kΩ | 10 µF | 10 | 15,9 |

f_c est inversement proportionnelle à R et à C. Augmenter R ou C décale la courbe vers les basses fréquences (bande passante plus étroite) ; la pente et l'allure de la phase restent identiques.

![R](figures/fig10_bode_R.png)
![C](figures/fig11_bode_C.png)

**Conclusion :** le diagramme de Bode donne la nature du filtre et sa fréquence de coupure, réglable par le choix de R et C.
