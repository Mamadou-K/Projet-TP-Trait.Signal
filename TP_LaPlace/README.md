# TP — Transformée de Laplace et systèmes analogiques

## Description
Calcul de transformées de Laplace, réponses temporelles de systèmes, lien entre position des pôles et stabilité, analyse d'un filtre RC passe-bas.

## Contenu

| Fichier | Description | Fonctions |
|---------|-------------|-----------|
| `ex1_transformees_usuelles.m` | Transformées usuelles, propriétés du retard et de la dérivation | `syms`, `laplace`, `ilaplace`, `heaviside` |
| `ex2_systeme_ordre2.m` | Réponse indicielle de H(p) = 2/(p²+3p+2) | `partfrac`, `step`, `dcgain`, `stepinfo` |
| `ex3_poles_stabilite.m` | Quatre systèmes : pôles, stabilité, résonance | `tf`, `pole`, `isstable`, `pzmap`, `minreal`, `lsim` |
| `ex4_filtre_RC.m` | Filtre RC passe-bas, gain, phase, superposition | `freqresp`, `lsim` |

## Résultats attendus

### Exercice 1
| Signal | Transformée |
|--------|-------------|
| s₁(t) = 3u(t) | 3/p |
| s₂(t) = 2e⁻⁵ᵗu(t) | 2/(p+5) |
| s₃(t) = u(t−2) | e⁻²ᵖ/p |
| s₄(t) = sin(3t)u(t) | 3/(p²+9) |

- **Retard :** un retard de 2 s multiplie la transformée par e⁻²ᵖ ; la forme du signal est inchangée.
- **Dérivation :** pour f(t) = t·e⁻ᵗ, f(0) = 0 donc L{f'} = pF(p). La dérivée de e⁻ᵗu(t) contient δ(t) car ce signal présente un saut en t = 0 ; t·e⁻ᵗ est continu.

### Exercice 2
Pôles −1 et −2 (stable). Y(p) = 1/p − 2/(p+1) + 1/(p+2), donc **y(t) = (1 − 2e⁻ᵗ + e⁻²ᵗ)u(t)** et h(t) = (2e⁻ᵗ − 2e⁻²ᵗ)u(t). Valeur finale = gain statique H(0) = 1. Temps d'établissement à 5 % ≈ 3,7 s. Le pôle −1, plus proche de l'axe imaginaire, domine la rapidité.

![Réponse du 2e ordre](figures/fig01_reponse_ordre2.png)

### Exercice 3
| Système | Pôles | Comportement indiciel | Verdict |
|---------|-------|-----------------------|---------|
| H₁ = (p+1)/(p²+3p+2) | −1, −2 (→ −2 après simplification) | montée exponentielle vers 0,5 | stable |
| H₂ = 1/(p²+4) | ±2j | oscillation entretenue | non BIBO-stable (marginal) |
| H₃ = 1/(p²−p−6) | 3, −2 | divergence | instable |
| H₄ = 1/(p²+2p+5) | −1 ± 2j | oscillations amorties vers 0,2 | stable |

`minreal(H1)` donne 1/(s+2) : le zéro en −1 annule le pôle en −1. Pour H₂, une entrée sin(2t) à la pulsation propre donne y(t) = [sin(2t) − 2t·cos(2t)]/8 (amplitude croissante, résonance) : une réponse indicielle bornée ne suffit pas à conclure à la stabilité BIBO.

![Stabilité](figures/fig02_stabilite.png)
![Résonance](figures/fig03_resonance_H2.png)

### Exercice 4
R = 1,6 kΩ, C = 1 µF : H(p) = 625/(p+625), fc ≈ 99,5 Hz.

| Fréquence | Gain | Gain (dB) | Phase |
|-----------|------|-----------|-------|
| 20 Hz | ≈ 0,980 | ≈ −0,17 | ≈ −11,4° |
| 500 Hz | ≈ 0,195 | ≈ −14,2 | ≈ −78,7° |

Le 20 Hz est conservé, le 500 Hz est atténué (≈ 19,5 % de son amplitude). Le filtre est linéaire : la réponse au signal complet est la somme des réponses aux composantes (écart ≈ 0).

![Filtre RC](figures/fig04_filtre_RC.png)

## Conclusions
Les pôles déterminent la stabilité (partie réelle) et la fréquence d'oscillation (partie imaginaire). Un filtre RC du premier ordre sélectionne les fréquences selon sa fréquence de coupure, et la linéarité permet d'analyser séparément chaque composante.
