#!/bin/bash

# Simple deployment verification for cremat-sample
echo "🔍 Verifying Cremat-Sample Deployment"
echo "====================================="

DOMAIN="golden-sample.dev-creamat.fds-1.com"
API_URL="https://${DOMAIN}/api"

echo "Testing application endpoints..."

# Test main app
echo -n "Main app: "
if curl -s -I "${DOMAIN}" | head -1 | grep -q "200\|301\|302"; then
    echo "✅ OK"
else
    echo "❌ Failed"
fi

# Test API health
echo -n "API health: "
if curl -s "${API_URL}/health" | grep -q "status\|health"; then
    echo "✅ OK"
else
    echo "❌ Failed"
fi

echo ""
echo "🌐 Application URL: https://${DOMAIN}/"
echo "📚 API Docs: ${API_URL}/docs"
echo "🔐 Login: admin@example.com / admin123"
