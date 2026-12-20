# KUSTOM-SamsungA7
> Guide et scripts pour personnaliser, alléger et sécuriser un Samsung Galaxy A7, du niveau débutant à expert.

![Banner](assets/banner.png)

## Contenu
[![Lint](https://github.com/teremuhamblin/KUSTOM-SamsungA7/actions/workflows/lint.yml/badge.svg)](https://github.com/teremuhamblin/KUSTOM-SamsungA7/actions/workflows/lint.yml)
- `docs/` : guides par niveau (base → expert + sécurité)
- `scripts/` : `debloat.sh`, `optimize.sh`, `backup.sh` (via ADB)
- `.github/` : templates et règles de contribution

---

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

## 🙏 Remerciements

Merci à toutes les personnes et à tous les outils qui font vivre **KUSTOM-SamsungA7**.

### 👥 Contributeurs
Merci à celles et ceux qui participent au projet (code, documentation, tests, idées, signalements de bugs).
Voir la [liste des contributeurs](../../graphs/contributors) et le guide [CONTRIBUTING.md](./CONTRIBUTING.md).

### 🤖 Automatisation
| Outil | Rôle |
|-------|------|
| [Dependabot](https://docs.github.com/fr/code-security/dependabot) | Mises à jour automatiques des dépendances et alertes de sécurité |
| [GitHub Actions](https://docs.github.com/fr/actions) | Intégration continue et automatisation des workflows |
| [GitHub Releases](https://docs.github.com/fr/repositories/releasing-projects-on-github) | Publication et notes de version |

### 📚 Ressources et standards
- [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/) pour le format du `CHANGELOG.md`
- [Versionnage Sémantique](https://semver.org/lang/fr/) pour la numérotation des versions

### 💬 Communauté
Merci aux testeurs et aux utilisateurs qui remontent leurs retours via les [issues](../../issues).

### <sub>Un oubli ?
- **Ouvre une issue ou une PR, ton nom ou ton outil sera ajouté avec plaisir**.</sub>

## Licence
MIT, voir [LICENSE](LICENSE).
