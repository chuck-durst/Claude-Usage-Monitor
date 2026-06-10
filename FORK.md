# Fork local — Claude Usage Monitor

Copie modifiée de [theDanButuc/Claude-Usage-Monitor](https://github.com/theDanButuc/Claude-Usage-Monitor),
auditée puis patchée localement (juin 2026). L'upstream reste accessible via `git remote -v` (`origin`).

## Pourquoi ce fork

Audit de sécurité avant installation → deux corrections + une fonctionnalité. Aucun code malveillant
trouvé dans l'upstream ; les seules destinations réseau sont `claude.ai` (tes données) et
`api.github.com` (vérif de mise à jour). Détails dans l'audit, résumé ici.

## Ce qu'on a changé vs upstream

| Fichier | Changement | Pourquoi |
|---------|-----------|----------|
| `Services/KeychainStore.swift` *(nouveau)* | Wrapper Keychain (`SecItem*`), accessibilité `kSecAttrAccessibleAfterFirstUnlock` | Stocker le token de session chiffré au repos |
| `Services/ClaudeAPIService.swift` | `sessionKey` lit/écrit dans le Keychain au lieu de `UserDefaults` | Sortir le token du plist en clair (`defaults read` ne montre plus rien) |
| `LoginWindowController.swift` | Commentaire de justification sur `.default()` | On a **gardé** le store persistant : un store `.nonPersistent()` ne remonte pas le cookie `sessionKey` (HttpOnly) → l'extraction échoue → la fenêtre de login reste ouverte et les stats ne s'affichent jamais. Piège documenté pour ne pas le refaire. |
| `AppDelegate.swift` | Toggle **« Start at Login »** dans le menu clic-droit, via `SMAppService` (macOS 13+) | Demandé : démarrage auto à l'ouverture de session |
| `README.md` | Doc auth mise à jour (Keychain) | Cohérence |

Voir le diff exact : `git diff` (les changements sont dans le working tree, non commités).

## Build

```bash
./scripts/build.sh --universal        # produit dist/ClaudeUsageMonitor-vX.Y.Z.dmg (arm64 + x86_64)
./scripts/build.sh                    # arch courante seulement
./scripts/build.sh --version 1.6.0    # override version
```

Nécessite seulement les **Xcode Command Line Tools** (pas Xcode.app). Le script compile avec `swiftc`,
assemble le `.app`, le signe en **ad-hoc**, et crée le DMG.

## Installer

1. `open dist/ClaudeUsageMonitor-v1.5.0.dmg`
2. Glisser l'app dans **Applications** (remplacer l'ancienne si besoin).
3. Premier lancement : **clic droit → Ouvrir** (app non notarisée).
4. Se connecter à Claude une fois dans la fenêtre qui s'ouvre → la popover de stats apparaît ensuite.

## Réserves connues (non bloquantes)

- **App signée ad-hoc, non notarisée** : Gatekeeper avertit au 1er lancement ; `SMAppService` (Start at
  Login) peut être capricieux sans notarisation — une alerte affiche l'erreur exacte si le toggle échoue.
- **Pas de sandbox** (entitlements vides) : accès fichiers niveau utilisateur, courant pour une app menubar.
- **Cookie `sessionKey` aussi dans le store WebKit sur disque** : le gros trou (plist lisible) est bouché
  par le Keychain ; le résidu cookie WebKit est une exposition équivalente à n'importe quel navigateur.
  Durcissement possible non implémenté : « wipe-after-extract » (effacer le store WebKit après extraction
  du token vers le Keychain).

## Suivre l'upstream

```bash
git fetch origin
git log --oneline HEAD..origin/main     # ce qui a bougé en amont
git diff                                # rappel de nos modifs locales avant de merger
```
