#!/usr/bin/env bash
set -e

if [ -z "$GITHUB_TOKEN" ]; then
  echo "Export GITHUB_TOKEN first"
  exit 1
fi
if [ -z "$GITHUB_REPO" ]; then
  echo "Set GITHUB_REPO=owner/repo"
  exit 1
fi

ngrok http 8080 --log=stdout > ngrok.log 2>&1 & 
NGROK_PID=$!
sleep 2

PUBLIC_URL=$(curl --silent http://127.0.0.1:4040/api/tunnels | jq -r '.tunnels[0].public_url')
HOOK_URL="${PUBLIC_URL}/github-webhook/"

BODY=$(jq -n --arg url "$HOOK_URL" '{
  name: "web",
  active: true,
  events: ["push","pull_request"],
  config: {
    url: $url,
    content_type: "json",
    insecure_ssl: "0"
  }
}')

curl -s -X POST -H "Authorization: token ${GITHUB_TOKEN}"   -H "Accept: application/vnd.github.v3+json"   https://api.github.com/repos/${GITHUB_REPO}/hooks   -d "$BODY"

echo "Webhook created at $HOOK_URL"
echo "Stop ngrok with: kill $NGROK_PID"
