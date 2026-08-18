#!/bin/bash
set -e

echo "==> Instalando script extrator de thumbnail..."
sudo tee /usr/local/bin/affinity-thumbnailer > /dev/null << 'EOF'
#!/usr/bin/env python3
import sys

def main():
    if len(sys.argv) < 3:
        sys.exit(1)
    with open(sys.argv[1], "rb") as f:
        data = f.read()
    start = data.rfind(b"\x89PNG\r\n\x1a\n")
    if start == -1:
        sys.exit(1)
    end = data.find(b"IEND", start)
    if end == -1:
        sys.exit(1)
    end += 8
    with open(sys.argv[2], "wb") as f:
        f.write(data[start:end])

if __name__ == "__main__":
    main()
EOF
sudo chmod +x /usr/local/bin/affinity-thumbnailer

echo "==> Registrando thumbnailer..."
mkdir -p ~/.local/share/thumbnailers
cat > ~/.local/share/thumbnailers/affinity.thumbnailer << 'EOF'
[Thumbnailer Entry]
TryExec=affinity-thumbnailer
Exec=affinity-thumbnailer %i %o
MimeType=application/af;application/afdesign;application/afphoto;application/afpub;application/x-affinity;
EOF

echo "==> Registrando mimetype customizado (fallback)..."
mkdir -p ~/.local/share/mime/packages
cat > ~/.local/share/mime/packages/affinity.xml << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
  <mime-type type="application/x-affinity">
    <comment>Affinity document</comment>
    <glob pattern="*.af"/>
    <glob pattern="*.afphoto"/>
    <glob pattern="*.afdesign"/>
    <glob pattern="*.afpub"/>
    <glob pattern="*.aftemplate"/>
  </mime-type>
</mime-info>
EOF
update-mime-database ~/.local/share/mime

echo "==> Reconstruindo caches..."
kbuildsycoca6 --noincremental
rm -rf ~/.cache/thumbnails/*

echo "==> Pronto. Falta habilitar em Dolphin > Configurar > Geral > Visualizações"
echo "    (tentando automatizar isso agora...)"

# tenta habilitar o plugin de preview automaticamente
kwriteconfig6 --file dolphinrc --group PreviewSettings --key Plugins \
  "$(kreadconfig6 --file dolphinrc --group PreviewSettings --key Plugins 2>/dev/null),thumbnail" 2>/dev/null || true

echo "==> Feche e reabra o Dolphin para aplicar."
