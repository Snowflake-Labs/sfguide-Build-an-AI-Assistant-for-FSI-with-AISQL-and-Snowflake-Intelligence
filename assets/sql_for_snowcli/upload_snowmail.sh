#!/bin/bash
# =====================================================
# FSI Cortex Assistant - Upload SnowMail Native App Files
# =====================================================
# This script uploads SnowMail native app files to Snowflake stages
# Run this AFTER 06_deploy_documentai.sql and BEFORE 07_deploy_snowmail.sql
# =====================================================

set -e

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

echo "📁 Project root: $PROJECT_ROOT"
echo "🚀 Starting SnowMail file uploads..."

# =====================================================
# SnowMail Native App Files
# =====================================================
echo ""
echo "📧 Uploading SnowMail native app files..."

snow stage put "$PROJECT_ROOT/assets/native_app_snowmail/manifest.yml" \
    @ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE --overwrite

snow stage put "$PROJECT_ROOT/assets/native_app_snowmail/setup.sql" \
    @ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE --overwrite

snow stage put "$PROJECT_ROOT/assets/native_app_snowmail/streamlit/email_viewer.py" \
    "@ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE/streamlit" --overwrite

echo "✅ SnowMail files uploaded!"

echo ""
echo "🎉 SnowMail files uploaded successfully!"
echo ""
echo "Next step:"
echo "  Run: snow sql -f assets/sql_for_snowcli/07_deploy_snowmail.sql"

