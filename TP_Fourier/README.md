# TP n°3 — Séries et Transformée de Fourier

## Description
Décomposition de signaux périodiques en séries de Fourier, analyse spectrale par DFT (`fft`) et observation de l'évolution des fréquences dans le temps avec le spectrogramme.

## Rappels théoriques
- **Série de Fourier :** x(t) = a₀ + Σ [aₙ cos(2πn f₀ t) + bₙ sin(2πn f₀ t)], avec aₙ = (2/T)∫x(t)cos(2πn f₀ t)dt et bₙ = (2/T)∫x(t)sin(2πn f₀ t)dt.
- **DFT :** X[k] = Σₙ x[n]·e^(−j2πkn/N) ; l'indice k correspond à la fréquence f = (k/N)·fs.
- **Spectrogramme :** découpe le signal en fenêtres et applique la DFT à chacune (représentation temps-fréquence).

## Contenu

| Fichier | Description | Concepts |
|---------|-------------|----------|
| `ex1_serie_carre.m` | Signal carré 5 Hz et approximation par 5 harmoniques ; effet du nombre d'harmoniques | Série de Fourier, effet de Gibbs |
| `ex2_dft_composite.m` | Signal à 15 Hz et 40 Hz, FFT et spectre | `fft`, axe fréquentiel f = k·fs/N |
| `ex3_spectrogramme.m` | Lecture d'un fichier audio et spectrogramme | `audioread`, `spectrogram` |
| `ex4_comparaison_spectres.m` | Spectres d'un sinus, d'un carré et d'un bruit blanc | Raie unique, harmoniques, spectre plat |

## Résultats attendus

### Exercice 1
Le signal carré d'amplitude 1 se décompose uniquement en harmoniques **impaires** :

x(t) ≈ (4/π) · Σ (1/k)·sin(2π·k·f·t), k = 1, 3, 5, 7, 9

Plus on ajoute d'harmoniques, plus l'approximation se rapproche du carré. Un dépassement d'environ 9 % persiste près des discontinuités quel que soit le nombre d'harmoniques : c'est l'**effet de Gibbs**.

![Série de Fourier](figures/fig01_serie_carre.png)
![Effet de Gibbs](figures/fig02_gibbs.png)

### Exercice 2
Avec fs = 200 Hz et N = 201 points, le spectre présente deux pics à **15 Hz** et **40 Hz**, le second valant la moitié du premier (amplitudes 1 et 0,5). `xlim([0 fs/2])` n'affiche que la moitié utile du spectre (critère de Shannon).

![DFT](figures/fig03_dft_composite.png)

### Exercice 3
Le spectrogramme affiche le temps en abscisse, la fréquence en ordonnée et l'intensité en couleur. Pour la parole ou la musique, il révèle les instants où certaines fréquences dominent. Avec le signal de test (chirp), on voit une droite montante de 200 à 3000 Hz.

![Spectrogramme](figures/fig05_spectrogramme.png)

### Exercice 4
| Signal | Spectre |
|--------|---------|
| Sinusoïdal | un pic unique à la fréquence fondamentale |
| Carré | pic à f₀ et harmoniques impaires (3f₀, 5f₀, …) d'amplitude décroissante en 1/k |
| Bruit blanc | spectre irrégulier mais de niveau moyen uniforme sur toute la bande |

![Comparaison](figures/fig04_comparaison_spectres.png)

## Remarques
- Le script d'origine de l'exercice 4 trace `abs(fft(...))` sans axe fréquentiel : ici l'axe est en Hz et limité à la moitié du spectre.
- `square` appartient à la Signal Processing Toolbox.

## Conclusions
La série de Fourier reconstruit des signaux périodiques complexes, avec des limites près des discontinuités. La DFT identifie les composantes fréquentielles d'un signal, et le spectrogramme ajoute la dimension temporelle.
