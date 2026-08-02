#!/usr/bin/env sh
# Add custom JVM arguments (such as RAM allocation) to the user_jvm_args.txt

# Optional Playit tunnel support.
# Example:
#   PLAYIT_TOKEN=tu_token_aqui ./run.sh
if [ -n "${PLAYIT_TOKEN:-}" ]; then
    if command -v playit >/dev/null 2>&1; then
        echo "Iniciando tunnel de Playit..."
        playit start > playit.log 2>&1 || true
        playit setup > playit.log 2>&1 || true
        echo "$PLAYIT_TOKEN" > ~/.playit-secret 2>/dev/null || true
        echo "Playit listo para usar con la secret key proporcionada."
    else
        echo "No se encontró el comando playit. Instálalo o define PLAYIT_TOKEN correctamente."
    fi
fi

if [ -f "world/session.lock" ]; then
    echo "Se encontró un bloqueo antiguo del mundo; se eliminará antes de iniciar."
    rm -f "world/session.lock" || true
fi

java -jar forge-1.20.4-49.1.4-shim.jar --onlyCheckJava || exit 1

# Add custom program arguments (such as nogui) to the next line before the "$@" or pass them to this script directly
java @user_jvm_args.txt @libraries/net/minecraftforge/forge/1.20.4-49.1.4/unix_args.txt "$@"
