#!/bin/bash
echo "🔄 Matando cloudflared..."
pkill cloudflared
sleep 2

echo "🚇 Levantando túnel nuevo..."
cloudflared tunnel --url http://localhost:5678 &
sleep 5

# Captura la URL nueva
NUEVA_URL=$(journalctl -u cloudflared 2>/dev/null | grep -o 'https://[a-z-]*.trycloudflare.com' | tail -1)
echo "✅ URL nueva: $NUEVA_URL"
