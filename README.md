# WinPE SAM Bypass & Clé USB Bootable Autonome

## Description
Micro-système amorçable autonome (WinPE / boot USB) conçu pour la maintenance système Windows, le diagnostic de ruches SAM/SYSTEM, la réinitialisation de mots de passe de comptes locaux Windows et la sauvegarde automatique.

## Fonctionnement
1. **Détection touche `A` (5 secondes) :**
   - Si pressée : ouvre l'interface graphique de configuration et restauration (`config_gui.ps1`).
   - Sinon : exécution invisible du script de maintenance.
2. **Détection partition Windows :**
   - Recherche `\Windows\System32\config\SAM` sur disques C, D, E, F. Si absent : extinction immédiate.
3. **Contrôle compte Microsoft (MSA) :**
   - Si le compte est lié à un compte Microsoft Cloud : arrêt de sécurité pour éviter de corrompre le profil cloud.
4. **Backup & Réinitialisation :**
   - Sauvegarde de `SAM` vers `X:\Backup\SAM.bak`.
   - Remise à zéro du mot de passe local.
5. **Indication visuelle :**
   - Clignotement de la LED Verr Maj (Caps Lock).
   - Appui sur `Entrée` pour extinction propre et redémarrage.

## Fichiers
- `WindowsBypassMdp.txt` : Cahier des charges et architecture initiale.
- `boot.ps1` : Script d'orchestration WinPE.
