#!/bin/bash
# Baixa as fotos da 46graus para ./fotos e passa o index.html a usar as cópias locais.
set -e
cd "$(dirname "$0")"
mkdir -p fotos
grep -oE "https://cdn-sites-images\.46graus\.com/files/photos/dcf76676/[^\"']+\.(jpg|png)" index.html | sort -u > /tmp/fotos46.txt
grep -oE "'[0-9a-f-]{36}/[^']+\.(jpg|png)'" index.html | tr -d "'" | sed 's#^#https://cdn-sites-images.46graus.com/files/photos/dcf76676/#' >> /tmp/fotos46.txt
sort -u /tmp/fotos46.txt | while read -r url; do
  nome=$(basename "$url")
  [ -f "fotos/$nome" ] || { echo "Baixando $nome"; curl -fsSL "$url" -o "fotos/$nome"; }
done
cp index.html index.backup.html
sed -i '' -E "s#https://cdn-sites-images\.46graus\.com/files/photos/dcf76676/[0-9a-f-]{36}/#fotos/#g; s#const B='https://cdn-sites-images\.46graus\.com/files/photos/dcf76676/'#const B='fotos/'#; s#'[0-9a-f-]{36}/#'#g" index.html
echo "Pronto. Fotos em ./fotos e index.html atualizado (backup em index.backup.html)."
