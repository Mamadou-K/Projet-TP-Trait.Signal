# Exercice 2 — Système linéaire invariant dans le temps (SLIT)

## Énoncé résumé
h(t) = 5e⁻⁵ᵗu(t) ; entrée x(t) = u(t) − u(t−1) ; pas Δt = 0,001 s.

## Contenu

| Fichier | Question | Description |
|---------|----------|-------------|
| `ex1_etude_theorique.m` | Q1 | h(t), H(p), pôle, stabilité, réponse à l'échelon |
| `ex2_convolution.m` | Q2–Q3 | `conv(x,h)*dt` et comparaison avec la théorie |
| `ex3_influence_a.m` | Q4 | h_a(t) = a·e⁻ᵃᵗu(t), a = 2, 5, 10 |

## Q1 — Étude théorique
- **Laplace :** H(p) = ∫₀^∞ 5e⁻⁵ᵗe⁻ᵖᵗdt = **5/(p+5)**, pour Re(p) > −5.
- **Pôle :** p = −5 → système stable ; ∫\|h\|dt = 1 (stabilité BIBO).
- **Échelon :** Y(p) = 5/(p(p+5)) = 1/p − 1/(p+5) → **y(t) = 1 − e⁻⁵ᵗ**.
- Premier ordre : gain statique 1, constante de temps τ = 0,2 s.

![h(t)](figures/fig06_h.png)

## Q2 — Convolution
- Relation : y(t) = x(t) * h(t) = ∫x(τ)h(t−τ)dτ.
- Comme x = u(t) − u(t−1) : y(t) = y_éch(t) − y_éch(t−1), soit
  - 0 ≤ t ≤ 1 : **y = 1 − e⁻⁵ᵗ**
  - t > 1 : **y = (1 − e⁻⁵)·e⁻⁵⁽ᵗ⁻¹⁾** ≈ 0,9933·e⁻⁵⁽ᵗ⁻¹⁾
- Le facteur `dt` est indispensable : `conv` donne une somme discrète, l'intégrale vaut cette somme × Δt (sans lui, la sortie serait ×1000).

![Convolution](figures/fig07_convolution.png)

## Q3 — Interprétation
- Pendant l'impulsion : montée exponentielle ; 63 % à t = τ = 0,2 s ; ≈ 0,9933 à t = 1 s.
- Après l'impulsion : décroissance exponentielle avec la même constante de temps.
- Écart maximal avec la théorie ≈ **5·10⁻³** (méthode des rectangles, Δt = 1 ms ; divisé par 10 si Δt = 0,1 ms).
- La réponse impulsionnelle caractérise entièrement un SLIT : elle donne la sortie à toute entrée par convolution, la stabilité et la rapidité.

## Q4 — Influence de a

| a | Pôle | τ = 1/a (s) | y(1 s) | Établissement 5 % ≈ 3/a (s) |
|---|------|-------------|--------|------------------------------|
| 2 | −2 | 0,5 | 0,865 | 1,5 |
| 5 | −5 | 0,2 | 0,993 | 0,6 |
| 10 | −10 | 0,1 | 1,000 | 0,3 |

Le gain statique reste 1 (aire de h_a = 1) ; seule la rapidité change.

![Influence de a](figures/fig08_influence_a.png)

**Conclusion :** pour un premier ordre, h(t) = a·e⁻ᵃᵗ fixe tout le comportement dynamique ; plus le pôle −a s'éloigne de l'axe imaginaire, plus le système est rapide.
