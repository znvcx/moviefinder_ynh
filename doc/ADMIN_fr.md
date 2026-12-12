### Réglages

Tout ce qui est propre à MovieFinder (clé TMDB, moteurs IA, inscriptions, quota quotidien, budget mensuel, comptes) se règle dans l'application elle-même, page **Administration** (menu de l'avatar, en haut à droite).

Accès administrateur perdu ? Nomme un compte depuis le serveur :

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/make-admin.mjs personne@exemple.org
```

Le code d'installation (`__SETUP_CODE__`) ne sert que tant que l'instance n'a aucun administrateur.

### Données et sauvegardes

La base SQLite se trouve dans `__DATA_DIR__`. Les sauvegardes YunoHost l'incluent (copie cohérente prise sans arrêter le service). Le secret qui chiffre les clés API est conservé dans les réglages de l'application et suit les sauvegardes.

### Journaux

```bash
journalctl -u __APP__ -n 100
```
