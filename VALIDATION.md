# Validation de l'ET SEBAL — Bagoué (calcul du 3 décembre 2026)

Scripts : `scripts/validation_sebal.py` (→ `validation/validation_sebal.json`) et
`scripts/sensibilite_sebal.py` (→ `validation/sensibilite_sebal.json`). Aucune mesure de flux
(tour à covariance turbulente, lysimètre) n'existe dans la région ; les plus proches en climat
soudanien sont au Bénin, au Burkina Faso et au Ghana. On juge donc la cohérence physique, la
stabilité, les contrastes attendus et l'accord avec un autre produit, pas l'exactitude absolue.
Code et réglages identiques à ceux de la Marahoué (dépôt `sebal-marahoue`).

## 1. Images disponibles (avril 2013 – août 2026)
- 256 dates Landsat 8/9 (chemin 198, lignes 053–054) avec au moins une ligne < 40 % de nuages ;
  223 retenues, 26 écartées (< 30 % de la région dégagée), 7 rejetées pour contraste thermique
  < 6 K (brume ou nuages fins). Les dates les plus récentes attendent le rayonnement NASA POWER,
  publié avec plusieurs semaines de retard.
- Toutes les saisons sont échantillonnées : 154 dates de novembre à avril, 69 de mai à octobre
  (7 en juillet, 4 en août). Saison sèche presque sans nuages (part dégagée médiane 0,98–1,00).

## 2. Cohérence physique
| Indicateur | Valeur (médiane ; extrêmes) |
|---|---|
| Ts pixel froid | 31,1 °C (25,3–41,1) ; NDVI 0,69 (0,43–0,86) |
| Ts pixel chaud | 43,1 °C (34,2–62,8) ; NDVI 0,30 ; albédo 0,17 |
| Écart Ts chaud − froid | 11,7 K (6,1–27,8) |
| Air − Ts froid | +1,8 K (−7,4 à +3,9) |
| ET régionale | 3,24 mm/j en moyenne (1,97–5,39) |
| ET / ETo (FAO-56) | 0,59 (p10 0,38 ; p90 0,82) ; mini en février (0,40), maxi en août–septembre (0,81) |
| Pixels ET > 1,2 ETo | 0 % par date en médiane (max 28 % sur une date) |

En fin de saison sèche (janvier–mars), le pixel froid n'est plus une végétation pleinement
verte (NDVI 0,56–0,62 : forêts galeries, vergers, bas-fonds) mais il reste en général plus froid
que l'air.

## 3. Sensibilité (10 dates, 2013–2026)
Écart moyen de l'ET régionale par rapport au réglage de base : percentiles du pixel chaud
−3,3 à +4,0 % ; du pixel froid −2,1 à +1,6 % ; vent ±30 % : +3,2/−2,2 % ; rayonnement
instantané ±10 % ou « tous ciels » POWER : < 0,3 % ; température de l'air −2 K : −2,7 %,
+2 K : +4,3 % (jusqu'à +10,6 % sur une date). Même stabilité qu'en Marahoué.

## 4. Contrastes attendus
- ET médiane par classe WorldCover : arbres 3,86 ; arbustes 3,19 ; herbacées 2,88 ; cultures
  (23 % de la région) 2,44 ; bâti 2,28 ; eau 5,43 mm/j.
- Arbres > herbacées sur 223/223 dates (+1,00 mm/j médian) ; arbres > cultures sur 223/223
  (+1,44 mm/j) ; cultures < herbacées sur 92 % des dates.
- L'ET de chaque classe augmente de 0,7 à 1,1 mm/j entre le début de la saison sèche et la
  saison des pluies.

## 5. Comparaison avec FAO WaPOR v3 (AETI décadaire, 300 m, 2018–2026, 163 dates)
| | n | r | Biais (mm/j) | RMSD (mm/j) |
|---|---|---|---|---|
| Pixels 300 m, toutes dates | 13,6 M | 0,29 | +0,36 | 1,37 |
| Moyennes régionales par date | 163 | −0,09 | +0,43 | 1,00 |
| Moyennes régionales en ET/ETo | 163 | 0,55 | — | — |

Corrélation spatiale par date : médiane 0,53 (p10 0,21 ; p90 0,73). Corrélation des pixels
regroupés par mois : 0,50–0,61 de novembre à février, 0,10–0,25 d'août à octobre. Biais moyen des pixels par mois : −0,45 à +0,14 mm/j d'octobre à février,
+1,25 (mars), +1,78 (avril), +1,62 (mai), +1,09 (juin), environ +0,8 de juillet à septembre.

Effet « jour dégagé » : Landsat ne voit que les jours sans nuages, qui reçoivent plus de
rayonnement que la moyenne de la décade WaPOR (rapport médian 1,01 en nov.–janv., 1,05 en
févr.–avr., 1,12 en mai–oct., d'après NASA POWER). Une fois cet effet retiré, le biais médian par
date vaut −0,41 (nov.–janv.), +0,72 (févr.–avr.) et +0,49 mm/j (mai–oct.), et la corrélation des
moyennes régionales en ET/ETo passe de 0,55 à 0,61.

Lecture : bon accord en début de saison sèche, sur la géographie et sur la dynamique de
l'ET relative. SEBAL reste plus élevé que WaPOR en fin de saison sèche (de mars à juin surtout). Deux explications restent possibles : la calibration
de SEBAL date par date (le pixel froid reçoit toujours toute l'énergie disponible, même quand la
région entière est sèche) ou une sous-estimation par WaPOR. Le NDVI du pixel froid n'explique
pas le biais (corrélation de rang +0,12, non significative).

## 6. Ce qui reste à faire
Une tour de flux en savane soudanienne ivoirienne permettrait de trancher entre les deux
explications ; un essai d'ancrage de type METRIC (ET du pixel froid fixée par rapport à l'ETo)
est la première modification à tester.
