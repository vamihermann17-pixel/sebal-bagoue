#!/usr/bin/env bash
# Relance le calcul SEBAL Bagoué jusqu'à ce que toutes les dates soient lues (8 passes max).
# Avant chaque passe, attend que le stockage Landsat et le catalogue STAC répondent.
# Une passe n'est réussie que si Python se termine sans erreur ET sans date « non lue ».
cd "$(dirname "$0")"
for passe in 1 2 3 4 5 6 7 8; do
  until curl -s -o /dev/null --max-time 20 "https://landsateuwest.blob.core.windows.net/landsat-c2?restype=container" \
        && curl -sf -o /dev/null --max-time 30 "https://planetarycomputer.microsoft.com/api/stac/v1/collections/landsat-c2-l2"; do
    echo "$(date +%H:%M) stockage ou catalogue injoignable, nouvel essai dans 5 min" >> log_relance.txt
    for i in $(seq 1 30); do sleep 10; done   # petites attentes : robuste à la mise en veille
  done
  echo "$(date +%H:%M) passe $passe" >> log_relance.txt
  python -u sebal_bagoue.py > log_sebal_passe$passe.txt 2>&1
  code=$?
  n=$(grep -c "non lue" log_sebal_passe$passe.txt)
  echo "$(date +%H:%M) passe $passe terminée (code $code), dates non lues : $n" >> log_relance.txt
  [ "$code" -eq 0 ] && [ "$n" -eq 0 ] && break
  for i in $(seq 1 30); do sleep 10; done
done
echo "$(date +%H:%M) fin" >> log_relance.txt
