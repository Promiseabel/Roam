#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# deploy_firebase.sh — Deploys Firestore rules, indexes, storage rules,
#                       and optionally Cloud Functions to a target environment.
#
# Usage:
#   ./scripts/deploy_firebase.sh <staging|prod> [--functions]
#
# Examples:
#   ./scripts/deploy_firebase.sh staging              # rules + indexes only
#   ./scripts/deploy_firebase.sh staging --functions   # rules + indexes + functions
#   ./scripts/deploy_firebase.sh prod --functions      # full prod deploy
# ---------------------------------------------------------------------------
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# ---------------------------------------------------------------------------
# Parse arguments
# ---------------------------------------------------------------------------
ENV="${1:-}"
DEPLOY_FUNCTIONS=false

if [[ "$ENV" != "staging" && "$ENV" != "prod" ]]; then
  echo "Usage: $0 <staging|prod> [--functions]"
  echo ""
  echo "Environments:"
  echo "  staging  — deploys to roam-staging"
  echo "  prod     — deploys to roam-prod (requires confirmation)"
  exit 1
fi

shift
while [[ $# -gt 0 ]]; do
  case "$1" in
    --functions) DEPLOY_FUNCTIONS=true ;;
    *) echo "Unknown flag: $1"; exit 1 ;;
  esac
  shift
done

# ---------------------------------------------------------------------------
# Safety gate for production
# ---------------------------------------------------------------------------
if [[ "$ENV" == "prod" ]]; then
  echo "⚠️  You are about to deploy to PRODUCTION (roam-prod)."
  read -r -p "Type 'yes' to continue: " confirm
  if [[ "$confirm" != "yes" ]]; then
    echo "Aborted."
    exit 0
  fi
fi

# ---------------------------------------------------------------------------
# Select Firebase project
# ---------------------------------------------------------------------------
echo "→ Selecting Firebase project for '$ENV'..."
cd "$PROJECT_ROOT"
firebase use "$ENV"

# ---------------------------------------------------------------------------
# Deploy Firestore rules + indexes
# ---------------------------------------------------------------------------
echo ""
echo "→ Deploying Firestore rules..."
firebase deploy --only firestore:rules

echo ""
echo "→ Deploying Firestore indexes..."
firebase deploy --only firestore:indexes

# ---------------------------------------------------------------------------
# Deploy Storage rules
# ---------------------------------------------------------------------------
echo ""
echo "→ Deploying Storage rules..."
firebase deploy --only storage

# ---------------------------------------------------------------------------
# Deploy Cloud Functions (optional)
# ---------------------------------------------------------------------------
if [[ "$DEPLOY_FUNCTIONS" == "true" ]]; then
  echo ""
  echo "→ Building Cloud Functions..."
  cd "$PROJECT_ROOT/functions"
  npm run build

  echo ""
  echo "→ Deploying Cloud Functions..."
  cd "$PROJECT_ROOT"
  firebase deploy --only functions
fi

# ---------------------------------------------------------------------------
# Done
# ---------------------------------------------------------------------------
echo ""
echo "✅ Deployment to '$ENV' complete."
