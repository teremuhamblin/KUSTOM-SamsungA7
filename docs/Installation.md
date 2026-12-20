### Comment lancer le script sur mon Samsung A7

Les scripts s'exécutent depuis votre PC. Le téléphone y est relié en USB, et les commandes passent par ADB.

## 1. Préparer le téléphone
1. Allez dans **Paramètres > À propos du téléphone > Informations sur le logiciel**. Appuyez 7 fois sur **Numéro de build** pour activer le mode développeur.[1][2]
2. Revenez dans **Paramètres**. Ouvrez **Options pour les développeurs**, tout en bas de la liste. Activez **Débogage USB**.[2][3]
3. Branchez le téléphone au PC avec un bon câble USB. Acceptez la fenêtre « Autoriser le débogage USB depuis cet ordinateur ? ». Cochez « toujours autoriser » si vous le souhaitez.[4][5]

## 2. Installer ADB sur le PC
Il suffit des Platform Tools de Google, sans Android Studio.[6][7]
- **Windows** : téléchargez les Platform Tools et décompressez-les, par exemple dans `C:\platform-tools`. Utilisez ensuite Git Bash ou WSL pour lancer les scripts `.sh`.[6]
- **macOS** : `brew install android-platform-tools`[7]
- **Linux (Debian/Ubuntu)** : `sudo apt install adb`[7]

## 3. Vérifier la connexion
```bash
adb devices
```
Votre appareil doit apparaître avec le statut `device`. S'il indique `unauthorized`, débranchez le câble, rebranchez-le et acceptez à nouveau la fenêtre sur le téléphone.[2]

## 4. Lancer les scripts
Depuis le dossier du projet :
```bash
chmod +x scripts/*.sh
./scripts/backup.sh              # toujours en premier
./scripts/debloat.sh --dry-run   # simulation, rien n'est modifié
./scripts/debloat.sh             # application réelle
./scripts/optimize.sh            # animations + recompilation ART
```
`optimize.sh` peut durer plusieurs minutes. Le téléphone doit rester branché et déverrouillé pendant ce temps.

Pour réinstaller une application désactivée par `debloat.sh` :
```bash
adb shell cmd package install-existing <nom.du.paquet>
```

### Citations :
[1] Comment activer les options de développement et le débogage USB sur les appareils Samsung https://www.coolmuster.com/fr/enable-usb-debugging-on-samsung.html

[2] Comment activer les options de développeur sur Samsung Galaxy (One UI 6 & 7) https://anexplorer.io/fr/devmode/android/samsung-galaxy

[3] Comment Activer Le Débogage USB Sur Android Selon La Marque https://drfone.wondershare.fr/solutions/enable-usb-debugging-android.html

[4] Comment utiliser ADB et Fastboot sous Windows, macOS et Linux, étape par étape https://fr.androidayuda.com/Android/Tutoriales/Guide-complet-sur-la-fa%C3%A7on-d'activer-et-d'utiliser-ADB-et-Fastboot-sur-Windows--macOS-et-Linux./

[5] Using ADB and fastboot https://wiki.lineageos.org/adb_fastboot_guide

[6] ADB sur Android : installation, commandes et pièges - TakTik Bot https://taktik-bot.com/fr/blog/adb-android-installer-commandes-pieges

[7] Installer ADB sur Windows, macOS et Linux https://justatv.eu/fr/guides/installer-adb-sur-windows-macos-et-linux

[8] Comment activer le débogage USB sur Samsung? https://help.airdroid.com/hc/fr/articles/360045374013-Comment-activer-le-d%C3%A9bogage-USB-sur-Samsung

[9] Android Debug Bridge (adb) | Android Studio | Android Developers https://developer.android.com/tools/adb?hl=fr

[10] Installing ADB - Thunderbird for Android - Developer Documentation https://thunderbird.github.io/thunderbird-android/docs/latest/user-guide/setup/installing-adb.html

[11] Comment installer les drivers Android ADB et Fastboot ? https://www.nextpit.fr/installer-drivers-android-adb-fastboot-windows

[12] Configurer Android Debug Bridge https://hub.relution.io/fr/docs/whiteboards/android-classic/knowledge-base/android-debug-bridge/

[13] Comment activer le débogage USB ? https://cast.flashget.com/fr/help/how-to-enable-usb-debugging/amp

[14] [GlideX] Comment activer le débogage USB pour les appareils Android ? https://www.asus.com/ch-fr/support/faq/1046846/

[15] Comment activer les options de développeur sur les téléphones Android https://anexplorer.io/fr/devmode/android/phone
