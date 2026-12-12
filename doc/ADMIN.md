### Settings

Everything specific to MovieFinder (TMDB key, AI engines, registrations, daily quota, monthly budget, accounts) is managed in the app itself, under **Administration** (avatar menu, top right).

Lost administrator access? Promote an account from the server:

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/make-admin.mjs person@example.org
```

The setup code (`__SETUP_CODE__`) only works while the instance has no administrator.

### Data and backups

The SQLite database lives in `__DATA_DIR__`. YunoHost backups include it (a consistent copy is taken without stopping the service). The secret that encrypts API keys is stored in the app settings and travels with backups.

### Logs

```bash
journalctl -u __APP__ -n 100
```
