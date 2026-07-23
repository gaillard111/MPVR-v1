#!/usr/bin/env bash
set -euo pipefail

VERSION="v1.0.0"
CSV="experiments/MPVR-v1/hardware/results_power.csv"
HTML="experiments/MPVR-v1/observability/dashboard.html"

echo "==> Vérification gh auth"
gh auth status

echo "==> Vérification des fichiers"
test -f "$CSV" || { echo "ERREUR: $CSV manquant"; exit 1; }
test -f "$HTML" || { echo "ERREUR: $HTML manquant"; exit 1; }

echo "==> Création de la release MPVR-v1"
gh release create "$VERSION" \
  --title "MPVR-v1: Hardware Validation -42% Power" \
  --notes "## MPVR-v1 Hardware Results

| Mode | Power vs Raft |
| --- | --- |
| Normal | **-42.0%** |
| Degraded | **-47.6%** |

Validated on 5-node Raspberry Pi cluster. 10/10 checks passed." \
  --latest \
  "$CSV" \
  "$HTML"

echo "==> Release $VERSION créée avec succès"
