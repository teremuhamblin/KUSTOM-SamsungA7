# 03 - Avancé

## Debloat via ADB
```bash
./scripts/debloat.sh --dry-run
./scripts/debloat.sh
```
La commande `pm uninstall -k --user 0` désactive l'app pour l'utilisateur sans toucher à la partition système : réversible avec `cmd package install-existing <paquet>`.

## Optimisation
`./scripts/optimize.sh` : animations réduites et recompilation ART.

## Bonnes pratiques
- Un paquet à la fois pour les cas douteux
- Noter chaque changement
