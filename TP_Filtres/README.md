# TP n°4 — Filtres (passe-bas, passe-haut, passe-bande)

## Description
Conception et application de filtres numériques **FIR** avec `fir1`, application avec `filter`, et vérification de la réponse en fréquence avec `freqz`.

## Rappels
| Filtre | Rôle |
|--------|------|
| Passe-bas | laisse passer les basses fréquences |
| Passe-haut | laisse passer les hautes fréquences |
| Passe-bande | conserve une plage de fréquences |
| Coupe-bande | élimine une plage de fréquences |

FIR : stables, phase linéaire, mais ordre élevé ; IIR (`butter`, `cheby1`, `cheby2`) : plus compacts mais phase non linéaire.

## Contenu

| Fichier | Description | Paramètres |
|---------|-------------|------------|
| `ex1_passe_bas_fir.m` | Sinus 10 Hz + bruit 50 Hz | fs = 500 Hz, fc = 15 Hz, ordre 20 |
| `ex2_passe_haut.m` | Sinus 50 Hz + dérive 5 Hz | fc = 20 Hz, ordre 20 |
| `ex3_passe_bande.m` | Signal 10 + 30 + 70 Hz, garder 30 Hz | bande 25–35 Hz, ordre 20 |

Chaque script contient aussi une **variante d'ordre 100** pour comparer.

## Résultats (gain du filtre en amplitude)

| Filtre | Fréquence | Ordre 20 | Ordre 100 |
|--------|-----------|----------|-----------|
| Passe-bas 15 Hz | 10 Hz (utile) | 0,89 | 0,92 |
| | 50 Hz (bruit) | 0,03 | ≈ 0 |
| Passe-haut 20 Hz | 5 Hz (parasite) | 0,28 | 0,002 |
| | 50 Hz (utile) | 0,96 | 1,00 |
| Passe-bande 25–35 Hz | 10 Hz | 0,67 | ≈ 0 |
| | 30 Hz (utile) | 1,00 | 1,00 |
| | 70 Hz | 0,09 | ≈ 0 |

![Passe-bas, temps](figures/fig01_passe_bas_temps.png)
![Passe-bas, fréquence](figures/fig02_passe_bas_freqz.png)
![Passe-haut](figures/fig03_passe_haut.png)
![Passe-bande](figures/fig04_passe_bande_spectres.png)

## Interprétation
- **Passe-bas :** la composante 50 Hz est quasi supprimée dès l'ordre 20 ; le 10 Hz est légèrement atténué car la fréquence de coupure de `fir1` correspond au point à −6 dB.
- **Passe-haut :** avec l'ordre 20 la zone de transition est large (la bande de transition d'un filtre FIR fenêtré varie en 1/ordre), donc le 5 Hz n'est supprimé qu'à 72 % : l'ordre 100 est nécessaire pour un nettoyage net.
- **Passe-bande :** à l'ordre 20, le 10 Hz reste à 67 % ; à l'ordre 100 seule la raie à 30 Hz subsiste.
- **Retard :** un FIR d'ordre N retarde le signal de N/2 échantillons (10 échantillons = 20 ms à l'ordre 20, 100 ms à l'ordre 100). La phase est linéaire, donc la forme du signal est conservée. Le début du signal filtré (régime transitoire) est aussi déformé.

## Conclusion
Le choix du type de filtre dépend du contenu fréquentiel à conserver. Un ordre trop faible donne une coupure molle ; augmenter l'ordre améliore la sélectivité au prix d'un retard plus long.
