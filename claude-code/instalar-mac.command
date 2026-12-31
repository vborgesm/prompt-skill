#!/bin/bash
# Instala a skill /prompt no Claude Code. Sem admin e sem internet.
AQUI="$(cd "$(dirname "$0")" && pwd)"
ORIGEM="$AQUI/prompt/SKILL.md"
DESTINO="$HOME/.claude/skills/prompt"
BACKUPS="$HOME/.claude/skills-backup"

fim() {
  if [ -t 0 ]; then
    echo
    read -r -n 1 -p "Pressione qualquer tecla para fechar."
    echo
  fi
  exit "$1"
}
falha() { echo "ERRO: $1"; fim 1; }

[ -f "$ORIGEM" ] || falha "não achei prompt/SKILL.md ao lado do instalador. Extraia o zip inteiro e tente de novo."

# O backup fica fora de skills/ para não virar uma segunda skill.
if [ -e "$DESTINO" ] || [ -L "$DESTINO" ]; then
  mkdir -p "$BACKUPS" || falha "não consegui criar $BACKUPS"
  BACKUP="$BACKUPS/prompt-$(date +%Y%m%d-%H%M%S)-$$"
  mv "$DESTINO" "$BACKUP" || falha "não consegui fazer o backup. Nada foi alterado."
  echo "Já existia uma skill \"prompt\". Backup salvo em: $BACKUP"
fi

mkdir -p "$DESTINO" || falha "não consegui criar $DESTINO"
cp "$ORIGEM" "$DESTINO/SKILL.md" || falha "não consegui copiar a skill."

echo "Skill /prompt instalada em: $DESTINO"
echo "Abra uma sessão nova do Claude Code e digite /prompt."
fim 0
