# 05 - Sécurité

## Avant toute modification
1. Sauvegarde complète (`./scripts/backup.sh`, Samsung Smart Switch, cloud)
2. Batterie > 50 %, câble USB de qualité
3. Noter les paquets supprimés

## Ne pas supprimer
Services Google Play, SystemUI, Package Installer, Téléphone, Contacts, Paramètres, WebView.

## Hygiène
- Mises à jour de sécurité mensuelles
- Désactiver le débogage USB après usage
- Télécharger outils et firmwares depuis les sources officielles uniquement
- Chiffrement + verrouillage d'écran robuste

## Récupération
- Réinstaller un paquet : `adb shell cmd package install-existing <paquet>`
- Dernier recours : réinitialisation d'usine ou flash du firmware officiel
