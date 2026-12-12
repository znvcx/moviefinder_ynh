### Settings

Everything specific to MovieFinder (TMDB key, AI engines, registrations, daily quota, monthly budget, accounts) is managed in the app itself, under **Administration** (avatar menu, top right).

Lost administrator access? Promote an account from the server:

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/make-admin.mjs person@example.org
```

The setup code (`__SETUP_CODE__`) only works while the instance has no administrator.

### YunoHost portal login

Someone already logged in to the YunoHost portal enters MovieFinder without a password: their account is created on their first visit. Someone who already had a regular account takes it over from **Réglages › Connexion** with its email and password: the app does not verify email addresses, so automatic linking would let anyone create an account with someone else's address and capture what they do afterwards. Logging out of the portal also closes the MovieFinder session. The user chosen at install (`__ADMIN__`) becomes administrator. Regular sign-up with an email and password still works for people without a YunoHost account.

### Stremio addon

Everyone can install MovieFinder as a Stremio addon from **Réglages › Dans Stremio**: their suggestions, watchlist, lists and searches show up as rows in Stremio, a wish typed into Stremio's search goes to the AI, and two links on each Stremio title page (watchlist, "seen it") open a MovieFinder page that records the opinion. Stremio does not go through the portal: the `__PATH__/stremio` path is open to visitors (the "stremio" permission, without a tile). Each addon address carries a secret token specific to the account; without it, nothing is served. Stremio requires https, which YunoHost already provides.

### Forgotten password

MovieFinder sends no email. In **Administration › Accounts**, "Lien de mot de passe" creates a link valid for 48 hours to pass on to the person. From the server:

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/reset-link.mjs person@example.org
```

### Data and backups

The SQLite database lives in `__DATA_DIR__`. YunoHost backups include it (a consistent copy is taken without stopping the service). The secret that encrypts API keys is stored in the app settings and travels with backups.

### Logs

```bash
journalctl -u __APP__ -n 100
```
