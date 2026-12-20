# KUSTOM-SamsungA7
> Guide et scripts pour personnaliser, alléger et sécuriser un Samsung Galaxy A7, du niveau débutant à expert.

![Banner](assets/banner.png)

## Contenu
[![Lint](https://github.com/teremuhamblin/KUSTOM-SamsungA7/actions/workflows/lint.yml/badge.svg)](https://github.com/teremuhamblin/KUSTOM-SamsungA7/actions/workflows/lint.yml)
- `docs/` : guides par niveau (base → expert + sécurité)
- `scripts/` : `debloat.sh`, `optimize.sh`, `backup.sh` (via ADB)
- `.github/` : templates et règles de contribution

## Démarrage rapide
```bash
git clone https://github.com/<votre-compte>/KUSTOM-SamsungA7.git
cd KUSTOM-SamsungA7
chmod +x scripts/*.sh
./scripts/backup.sh
./scripts/debloat.sh --dry-run
```

## Prérequis
- ADB (Android platform-tools) installé sur le PC
- Débogage USB activé sur l'appareil

## Avertissement
Utilisation à vos risques. Sauvegardez toujours avant toute modification. Voir [docs/05-securite.md](docs/05-securite.md).

## Licence
MIT, voir [LICENSE](LICENSE).
