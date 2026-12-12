#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# Installe les dépendances Node.js de MovieFinder (sans les outils de développement).
_moviefinder_npm_install() {
    pushd "$install_dir" >/dev/null
    ynh_hide_warnings ynh_exec_as_app npm ci --omit=dev --no-audit --no-fund --cache="$install_dir/.npm-cache"
    ynh_safe_rm "$install_dir/.npm-cache"
    popd >/dev/null
}

# Écrit le fichier .env lu par le service à partir des réglages de l'application.
_moviefinder_write_env() {
    ynh_config_add --template="env" --destination="$install_dir/.env"
    chmod 400 "$install_dir/.env"
    chown "$app:$app" "$install_dir/.env"
}

# Copie cohérente de la base SQLite, service démarré (utilisée par la sauvegarde).
_moviefinder_db_snapshot() {
    if [ -f "$data_dir/moviefinder.db" ]; then
        ynh_safe_rm "$data_dir/moviefinder.snapshot.db"
        sqlite3 "$data_dir/moviefinder.db" ".backup '$data_dir/moviefinder.snapshot.db'"
        chown "$app:$app" "$data_dir/moviefinder.snapshot.db"
    fi
}

# Après une restauration : la copie cohérente remplace la base et ses journaux.
_moviefinder_db_from_snapshot() {
    if [ -f "$data_dir/moviefinder.snapshot.db" ]; then
        mv -f "$data_dir/moviefinder.snapshot.db" "$data_dir/moviefinder.db"
        ynh_safe_rm "$data_dir/moviefinder.db-wal"
        ynh_safe_rm "$data_dir/moviefinder.db-shm"
    fi
}
