#!/bin/bash
# =====================================================
# FSI Cortex Assistant - Upload Document Files via Snow CLI
# =====================================================
# This script uploads all document files (PDFs, MP3s, PNGs) to Snowflake stages
# Run this AFTER 05_deploy_notebooks.sql and BEFORE 06_deploy_documentai.sql
# =====================================================

set -e

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

echo "📁 Project root: $PROJECT_ROOT"
echo "🚀 Starting document uploads to Snowflake stages..."

# =====================================================
# Analyst Reports (PDFs)
# =====================================================
echo ""
echo "📄 Uploading analyst reports..."
for file in "$PROJECT_ROOT/assets/documents/analyst_reports/"*.pdf; do
    if [ -f "$file" ]; then
        snow stage put "$file" @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.analyst_reports --overwrite
    fi
done
echo "✅ Analyst reports uploaded!"

# =====================================================
# Audio Files (MP3s for earnings calls)
# =====================================================
echo ""
echo "🎵 Uploading audio files..."
for file in "$PROJECT_ROOT/assets/documents/audio/"*.mp3; do
    if [ -f "$file" ]; then
        snow stage put "$file" @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.earnings_calls --overwrite
        snow stage put "$file" @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.INTERVIEWS --overwrite
    fi
done
echo "✅ Audio files uploaded!"

# =====================================================
# Financial Reports (PDFs)
# =====================================================
echo ""
echo "💰 Uploading financial reports..."
for file in "$PROJECT_ROOT/assets/documents/financial_reports/"*.pdf; do
    if [ -f "$file" ]; then
        snow stage put "$file" @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.financial_reports --overwrite
    fi
done
echo "✅ Financial reports uploaded!"

# =====================================================
# Infographics (PNGs)
# =====================================================
echo ""
echo "📊 Uploading infographics..."
for file in "$PROJECT_ROOT/assets/documents/infographics/"*.png; do
    if [ -f "$file" ]; then
        snow stage put "$file" @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.infographics --overwrite
    fi
done
echo "✅ Infographics uploaded!"

# =====================================================
# Investment Management Research (PDFs)
# =====================================================
echo ""
echo "📈 Uploading investment research..."
for file in "$PROJECT_ROOT/assets/documents/investment_research/"*.pdf; do
    if [ -f "$file" ]; then
        snow stage put "$file" @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.investment_management --overwrite
    fi
done
echo "✅ Investment research uploaded!"

# =====================================================
# Annual Reports (PDFs) - FY2024 and FY2025
# =====================================================
echo ""
echo "📋 Uploading annual reports..."
for file in "$PROJECT_ROOT/assets/documents/annual_reports/"*FY2025*.pdf; do
    if [ -f "$file" ]; then
        snow stage put "$file" "@ACCELERATE_AI_IN_FSI.DOCUMENT_AI.ANNUAL_REPORTS/FY2025" --overwrite
    fi
done
for file in "$PROJECT_ROOT/assets/documents/annual_reports/"*FY2024*.pdf; do
    if [ -f "$file" ]; then
        snow stage put "$file" "@ACCELERATE_AI_IN_FSI.DOCUMENT_AI.ANNUAL_REPORTS/FY2024" --overwrite
    fi
done
echo "✅ Annual reports uploaded!"

# =====================================================
# Executive Bios (PDFs)
# =====================================================
echo ""
echo "👤 Uploading executive bios..."
for file in "$PROJECT_ROOT/assets/documents/executive_bios/"*.pdf; do
    if [ -f "$file" ]; then
        snow stage put "$file" @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_BIOS --overwrite
    fi
done
echo "✅ Executive bios uploaded!"

# =====================================================
# Executive Portraits (organized by company)
# =====================================================
echo ""
echo "🖼️ Uploading executive portraits..."
for company in SNOW NRNT ICBG QRYQ DFLX STRM VLTA CTLG PROP GAME MKTG; do
    if [ -d "$PROJECT_ROOT/assets/documents/portraits/$company" ]; then
        for file in "$PROJECT_ROOT/assets/documents/portraits/$company/"*; do
            if [ -f "$file" ]; then
                snow stage put "$file" "@ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_PORTRAITS/$company" --overwrite
            fi
        done
    fi
done
echo "✅ Executive portraits uploaded!"

# =====================================================
# Social Media Images (PNGs)
# =====================================================
echo ""
echo "📱 Uploading social media images..."
for file in "$PROJECT_ROOT/assets/documents/social_media_images/"*; do
    if [ -f "$file" ]; then
        snow stage put "$file" @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.SOCIAL_MEDIA_IMAGES --overwrite
    fi
done
echo "✅ Social media images uploaded!"

# =====================================================
# Refresh all stages
# =====================================================
echo ""
echo "🔄 Refreshing stages..."
snow sql -q "ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.analyst_reports REFRESH;"
snow sql -q "ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.earnings_calls REFRESH;"
snow sql -q "ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.financial_reports REFRESH;"
snow sql -q "ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.infographics REFRESH;"
snow sql -q "ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.investment_management REFRESH;"
snow sql -q "ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.ANNUAL_REPORTS REFRESH;"
snow sql -q "ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_BIOS REFRESH;"
snow sql -q "ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_PORTRAITS REFRESH;"
snow sql -q "ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.INTERVIEWS REFRESH;"
snow sql -q "ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.SOCIAL_MEDIA_IMAGES REFRESH;"

echo ""
echo "🎉 All documents uploaded successfully!"
echo ""
echo "Next step:"
echo "  Run: snow sql -f assets/sql_for_snowcli/06_deploy_documentai.sql"

