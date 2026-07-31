#!/usr/bin/env bash
set -e

ENCRYPTION_KEY=$(openssl rand -hex 32)

read -p "Enter your Oracle VM public IP: " VM_IP

cat > .env <<EOF
# n8n config
N8N_PORT=5678
N8N_PROTOCOL=http
N8N_HOST=${VM_IP}:5678
WEBHOOK_URL=http://${VM_IP}:5678/
N8N_ENCRYPTION_KEY=${ENCRYPTION_KEY}
N8N_SECURE_COOKIE=false

# MongoDB
MONGODB_URL=mongodb://mongo:27017
MONGODB_DATABASE=AI-code-reviewer
EOF

echo "Starting n8n + MongoDB..."
docker compose up -d

echo "----------------------------------------"
echo "  n8n is running at: http://${VM_IP}:5678"
echo "----------------------------------------"
echo ""
echo "Next steps:"
echo "  1. Open http://${VM_IP}:5678 in your browser"
echo "  2. Create an n8n account (local login)"
echo "  3. Go to Settings > Import and upload final-ver-code-reviewer.json"
echo "  4. Re-create the credentials:"
echo "     - Google Gemini: get API key from https://aistudio.google.com/"
echo "     - MongoDB: mongodb://mongo:27017/AI-code-reviewer"
echo "     - GitHub: personal access token (optional for public repos)"
echo "     - Gmail OAuth2: requires Google Cloud Console setup"
echo "  5. Update the webhook URL in index.html line 109 to:"
echo "     http://${VM_IP}:5678/webhook/5a24e585-3c40-4047-8877-b56da689fd37"
echo "  6. Activate the workflow"
