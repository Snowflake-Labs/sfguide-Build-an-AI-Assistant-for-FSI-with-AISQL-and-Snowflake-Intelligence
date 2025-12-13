#!/bin/bash
# =====================================================
# FSI Cortex Assistant - Full Deployment via Snow CLI
# =====================================================
# This script runs the complete deployment using Snowflake CLI
# No Git integration required!
# =====================================================

set -e

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

echo "🚀 FSI Cortex Assistant - Full Deployment"
echo "=========================================="
echo "📁 Project root: $PROJECT_ROOT"
echo ""

# Check if snow CLI is installed
if ! command -v snow &> /dev/null; then
    echo "❌ Error: Snowflake CLI (snow) is not installed."
    echo "   Install via: pip install snowflake-cli-labs"
    echo "   Or: brew install snowflake-cli"
    exit 1
fi

# Test connection
echo "🔗 Testing Snowflake connection..."
if ! snow connection test &> /dev/null; then
    echo "❌ Error: Snowflake connection failed."
    echo "   Configure with: snow connection add"
    exit 1
fi
echo "✅ Connection successful!"
echo ""

# =====================================================
# Step 1: Configure Account
# =====================================================
echo "📋 Step 1/8: Configuring account..."
snow sql -f "$SCRIPT_DIR/01_configure_account.sql"
echo "✅ Account configured!"
echo ""

# =====================================================
# Step 2: Upload Data Files
# =====================================================
echo "📤 Step 2/8: Uploading data files..."
"$SCRIPT_DIR/upload_files.sh"
echo "✅ Data files uploaded!"
echo ""

# =====================================================
# Step 3: Run Data Foundation
# =====================================================
echo "📊 Step 3/8: Running data foundation..."
snow sql -f "$SCRIPT_DIR/02_data_foundation.sql"
echo "✅ Data foundation complete!"
echo ""

# =====================================================
# Step 4: Deploy Cortex Analyst
# =====================================================
echo "🤖 Step 4/8: Deploying Cortex Analyst..."
snow sql -f "$SCRIPT_DIR/03_deploy_cortex_analyst.sql"
echo "✅ Cortex Analyst deployed!"
echo ""

# =====================================================
# Step 5: Deploy Streamlit
# =====================================================
echo "🎨 Step 5/8: Deploying Streamlit..."
snow sql -f "$SCRIPT_DIR/04_deploy_streamlit.sql"
echo "✅ Streamlit deployed!"
echo ""

# =====================================================
# Step 6: Deploy Notebooks
# =====================================================
echo "📓 Step 6/8: Deploying notebooks..."
snow sql -f "$SCRIPT_DIR/05_deploy_notebooks.sql"
echo "✅ Notebooks deployed!"
echo ""

# Optional: GPU Notebook
read -p "🎮 Deploy GPU notebook? (requires GPU compute pool) [y/N]: " deploy_gpu
if [[ "$deploy_gpu" =~ ^[Yy]$ ]]; then
    echo "📓 Deploying GPU notebook..."
    snow sql -f "$SCRIPT_DIR/05b_deploy_gpu_notebook.sql" || echo "⚠️ GPU notebook deployment failed (may not be available in your region)"
fi
echo ""

# =====================================================
# Step 7: Upload Documents & Deploy Document AI
# =====================================================
echo "📄 Step 7/8: Uploading documents and deploying Document AI..."
"$SCRIPT_DIR/upload_documents.sh"
snow sql -f "$SCRIPT_DIR/06_deploy_documentai.sql"
echo "✅ Document AI deployed!"
echo ""

# =====================================================
# Step 8: Deploy SnowMail
# =====================================================
echo "📧 Step 8/8: Deploying SnowMail..."
"$SCRIPT_DIR/upload_snowmail.sh"
snow sql -f "$SCRIPT_DIR/07_deploy_snowmail.sql"
echo "✅ SnowMail deployed!"
echo ""

# =====================================================
# Step 9: Deploy Custom Agent Tools
# =====================================================
echo "🔧 Bonus: Deploying custom agent tools..."
snow sql -f "$SCRIPT_DIR/08_custom_agent_tools.sql"
echo "✅ Custom agent tools deployed!"
echo ""

# =====================================================
# Deployment Complete!
# =====================================================
echo ""
echo "🎉 =============================================="
echo "   DEPLOYMENT COMPLETE!"
echo "   =============================================="
echo ""
echo "   📊 What's Deployed:"
echo "   - ACCELERATE_AI_IN_FSI database with all tables"
echo "   - 5 Cortex Search Services"
echo "   - 2 Semantic Views"
echo "   - 1 Snowflake Intelligence Agent (One Ticker)"
echo "   - 4-5 Notebooks"
echo "   - StockOne Streamlit App"
echo "   - SnowMail Native App"
echo ""
echo "   🚀 Next Steps:"
echo "   1. Open Snowsight and navigate to ACCELERATE_AI_IN_FSI"
echo "   2. Run the notebooks to process AI data"
echo "   3. Try the StockOne agent in Snowflake Intelligence"
echo ""
echo "   📚 Documentation:"
echo "   - README.md in this folder"
echo "   - https://quickstarts.snowflake.com/"
echo ""

