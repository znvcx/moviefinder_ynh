### Réglages

Tout ce qui est propre à MovieFinder (clé TMDB, moteurs IA, inscriptions, quota quotidien, budget mensuel, comptes) se règle dans l'application elle-même, page **Administration** (menu de l'avatar, en haut à droite).

Accès administrateur perdu ? Nomme un compte depuis le serveur :

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/make-admin.mjs personne@exemple.org
```

Le code d'installation (`__SETUP_CODE__`) ne sert que tant que l'instance n'a aucun administrateur.

### Connexion par le portail YunoHost

Une personne déjà connectée au portail YunoHost entre dans MovieFinder sans mot de passe : son compte est créé à sa première visite. Si elle avait déjà un compte classique, elle le reprend depuis **Réglages › Connexion** avec son adresse et son mot de passe : l'application ne vérifie pas les adresses, un rattachement automatique permettrait à quelqu'un de créer un compte à l'adresse d'une autre personne pour récupérer ce qu'elle fera ensuite. Se déconnecter du portail ferme aussi la session MovieFinder. Le compte choisi à l'installation (`__ADMIN__`) devient administrateur. Les inscriptions classiques, avec adresse et mot de passe, restent possibles pour les personnes sans compte YunoHost.

### Addon Stremio

Chaque personne peut installer MovieFinder comme addon Stremio depuis **Réglages › Dans Stremio** : ses suggestions, sa liste « à voir », ses listes et ses recherches apparaissent en rangées dans Stremio, une envie tapée dans la recherche de Stremio part à l'IA, et deux liens sur chaque fiche Stremio (« à voir », « je l'ai vu ») ouvrent une page de MovieFinder qui enregistre l'avis. Stremio ne passe pas par le portail : le chemin `__PATH__/stremio` est ouvert aux visiteurs (permission « stremio », sans tuile). Chaque adresse d'addon porte un jeton secret propre au compte ; sans lui, rien n'est servi. Stremio exige le https, ce que YunoHost fournit déjà.

### Mot de passe oublié

MovieFinder n'envoie pas d'e-mails. Dans **Administration › Comptes**, « Lien de mot de passe » crée un lien valable 48 heures à transmettre à la personne. Depuis le serveur :

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/reset-link.mjs personne@exemple.org
```

### Données et sauvegardes

La base SQLite se trouve dans `__DATA_DIR__`. Les sauvegardes YunoHost l'incluent (copie cohérente prise sans arrêter le service). Le secret qui chiffre les clés API est conservé dans les réglages de l'application et suit les sauvegardes.

### Journaux

```bash
journalctl -u __APP__ -n 100
```
