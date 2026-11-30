#!/usr/bin/env bash
# Aplica as falas PT-BR no data.unity3d (e os acentos das fontes). Chamado pelo install.sh e,
# com --auto, pelo serviço que roda sozinho quando a Steam atualiza o jogo.
# Uso: aplicar.sh "/caminho/Am I Nima" [--auto]
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
GAME="$1"; AUTO="${2:-}"
case "$GAME" in *Demo|*Demo/) PASTA=traducao; APPID=3317110;; *) PASTA=completo; APPID=3224600;; esac
DATA="$GAME/Am I Nima_Data"
MARCA="$DATA/.ptbr_instalado"
AA="$DATA/StreamingAssets/aa"
ARQS=("$DATA/data.unity3d" "$AA/catalog.json" "$AA/StandaloneWindows64/localization-assets-english(en)_assets_all.bundle")
UV="${UV:-uv}"
# um de cada vez: o serviço é disparado pelos próprios arquivos que a instalação escreve, então
# espera ela terminar e aí vê que nada é mais novo que a marca
exec 9>"$DATA/.ptbr_lock"; flock 9

if [ "$AUTO" = --auto ]; then
  # só age se a Steam trocou algum arquivo depois da última instalação (o próprio patch não conta)
  novo=0; for f in "${ARQS[@]}"; do [ -f "$f" ] && [ "$f" -nt "$MARCA" ] && novo=1; done
  [ "$novo" = 1 ] || exit 0
  # espera a Steam terminar de atualizar (StateFlags 4 = instalado e sem atualização em andamento)
  MAN="$GAME/../../appmanifest_$APPID.acf"
  for _ in $(seq 1 180); do grep -q '"StateFlags"[[:space:]]*"4"' "$MAN" 2>/dev/null && break; sleep 10; done
  sleep 15
fi

# Arquivo mais novo que a última instalação = a Steam atualizou o jogo; o .orig é da versão velha.
for f in "${ARQS[@]}"; do
  if [ -f "$MARCA" ] && [ -f "$f.orig" ] && [ "$f" -nt "$MARCA" ]; then echo "atualizado pela Steam: $(basename "$f")"; rm -f "$f.orig"; fi
done
[ -f "$DATA/data.unity3d.orig" ] || cp "$DATA/data.unity3d" "$DATA/data.unity3d.orig"
"$UV" run -q --with UnityPy --with numpy --with TypeTreeGeneratorAPI --with fonttools python "$HERE/patch.py" "$DATA/data.unity3d.orig" "$DATA/data.unity3d.tmp" "$PASTA"
mv "$DATA/data.unity3d.tmp" "$DATA/data.unity3d"
touch "$MARCA"

if [ "$AUTO" = --auto ] && command -v notify-send >/dev/null; then
  if [ -f "$DATA/ptbr_faltando.txt" ]; then
    notify-send "Am I Nima PT-BR" "O jogo atualizou e a tradução foi reaplicada. $(wc -l < "$DATA/ptbr_faltando.txt") textos novos ainda estão em inglês."
  else
    notify-send "Am I Nima PT-BR" "O jogo atualizou e a tradução foi reaplicada."
  fi
fi
