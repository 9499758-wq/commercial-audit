#!/bin/bash
# usage: scan.sh <project-dir> [out.md]
P="${1:?project dir}"; OUT="${2:-$P/commercial-inventory.md}"
{
echo "# 商业核验清单 $(date +%F) $P"
echo "## LICENSE文件"; find "$P" -iname "LICENSE*" -o -iname "NOTICE*" -o -iname "COPYING*" | head -100
echo "## 字体"; find "$P" \( -iname "*.ttf" -o -iname "*.otf" -o -iname "*.woff*" \) | head -50
echo "## 图片音频"; find "$P" \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.webp" -o -iname "*.mp3" -o -iname "*.wav" -o -iname "*.svg" \) | wc -l
echo "## 依赖清单"; ls "$P"/package.json "$P"/requirements*.txt "$P"/pyproject.toml "$P"/oh-package.json5 2>/dev/null
echo "## 疑似禁用词grep"; grep -rilE "GPL|AGPL|CC BY-NC|non-commercial|SSPL" "$P" --include="*.md" --include="*.json" --include="*.txt" 2>/dev/null | head -30
} > "$OUT"; echo "$OUT"
