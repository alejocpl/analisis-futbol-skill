#!/usr/bin/env bash
# Instalador global de la skill "analisis-futbol" para macOS / Linux
# Uso:
#   ./install.sh all
#   ./install.sh claude | codex | cursor | gemini | antigravity | openclaw | kiro | snowflake | universal

set -euo pipefail

AGENT="${1:-all}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/skills/analisis-futbol"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: no se encontró la carpeta fuente en $SOURCE_DIR" >&2
  exit 1
fi

install_to() {
  local label="$1"
  local dest="$2"
  mkdir -p "$dest"
  cp -R "$SOURCE_DIR"/. "$dest"/
  echo "[OK] Instalada en ($label): $dest"
}

run_install() {
  case "$1" in
    universal)   install_to "universal (.agents)" "$HOME/.agents/skills/analisis-futbol" ;;
    claude)      install_to "Claude Code" "$HOME/.claude/skills/analisis-futbol" ;;
    codex)       install_to "OpenAI Codex" "$HOME/.codex/skills/analisis-futbol" ;;
    cursor)      install_to "Cursor" "$HOME/.cursor/skills/analisis-futbol" ;;
    gemini)      install_to "Gemini CLI" "$HOME/.gemini/skills/analisis-futbol" ;;
    antigravity) install_to "Google Antigravity" "$HOME/.gemini/config/skills/analisis-futbol" ;;
    openclaw)    install_to "OpenClaw" "$HOME/.openclaw/skills/analisis-futbol" ;;
    kiro)
      install_to "Kiro Skills" "$HOME/.kiro/skills/analisis-futbol"
      mkdir -p "$HOME/.kiro/steering"
      cp "$SCRIPT_DIR/.kiro/steering/analisis-futbol.md" "$HOME/.kiro/steering/analisis-futbol.md"
      echo "[OK] Steering de Kiro instalado en: $HOME/.kiro/steering/analisis-futbol.md"
      ;;
    snowflake)   install_to "Snowflake Cortex Code (CoCo)" "$HOME/.snowflake/cortex/skills/analisis-futbol" ;;
    all)
      for target in universal claude codex cursor gemini antigravity openclaw kiro snowflake; do
        run_install "$target"
      done
      ;;
    *)
      echo "Agente no reconocido: $1" >&2
      echo "Opciones válidas: all, universal, claude, codex, cursor, gemini, antigravity, openclaw, kiro, snowflake" >&2
      exit 1
      ;;
  esac
}

run_install "$AGENT"
echo ""
echo "Listo. Abre tu agente y prueba con: 'Analiza el partido Equipo A vs Equipo B'."
