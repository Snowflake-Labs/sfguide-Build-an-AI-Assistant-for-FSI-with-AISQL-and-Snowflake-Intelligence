#!/bin/bash
# =====================================================
# FSI Cortex Assistant - Upload Data Files via Snow CLI
# =====================================================
# This script uploads all required data files to Snowflake stages
# Run this AFTER 01_configure_account.sql and BEFORE 02_data_foundation.sql
# =====================================================

set -e

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

echo "📁 Project root: $PROJECT_ROOT"
echo "🚀 Starting file uploads to Snowflake stages..."

# =====================================================
# Data Files (for 02_data_foundation.sql)
# =====================================================
echo ""
echo "📊 Uploading data files..."

snow stage put "$PROJECT_ROOT/assets/data/email_previews_data.csv" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.data_files_stage --overwrite

snow stage put "$PROJECT_ROOT/assets/data/unique_transcripts.csv" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.data_files_stage --overwrite

snow stage put "$PROJECT_ROOT/assets/data/stock_price_timeseries_snow.parquet" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.data_files_stage --overwrite

snow stage put "$PROJECT_ROOT/assets/data/ai_transcripts_analysts_sentiments.csv" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.data_files_stage --overwrite

snow stage put "$PROJECT_ROOT/assets/data/social_media_nrnt_collapse.csv" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.data_files_stage --overwrite

echo "✅ Data files uploaded!"

# =====================================================
# Semantic Models (for 03_deploy_cortex_analyst.sql)
# =====================================================
echo ""
echo "📈 Uploading semantic models..."

snow stage put "$PROJECT_ROOT/assets/semantic_models/semantic_model.yaml" \
    @ACCELERATE_AI_IN_FSI.CORTEX_ANALYST.cortex_analyst --overwrite

snow stage put "$PROJECT_ROOT/assets/semantic_models/analyst_sentiments.yaml" \
    @ACCELERATE_AI_IN_FSI.CORTEX_ANALYST.cortex_analyst --overwrite

echo "✅ Semantic models uploaded!"

# =====================================================
# Streamlit Files (for 04_deploy_streamlit.sql)
# =====================================================
echo ""
echo "🎨 Uploading Streamlit files..."

snow stage put "$PROJECT_ROOT/assets/Streamlit/2_cortex_agent_soph/app.py" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.STREAMLIT2 --overwrite

snow stage put "$PROJECT_ROOT/assets/Streamlit/2_cortex_agent_soph/environment.yml" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.STREAMLIT2 --overwrite

snow stage put "$PROJECT_ROOT/assets/Streamlit/2_cortex_agent_soph/styles.css" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.STREAMLIT2 --overwrite

snow stage put "$PROJECT_ROOT/assets/Streamlit/2_cortex_agent_soph/config.toml" \
    "@ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.STREAMLIT2/.streamlit" --overwrite

echo "✅ Streamlit files uploaded!"

# =====================================================
# Notebook Files (for 05_deploy_notebooks.sql)
# =====================================================
echo ""
echo "📓 Uploading notebook files..."

# Notebook 1
snow stage put "$PROJECT_ROOT/assets/Notebooks/1_EXTRACT_DATA_FROM_DOCUMENTS.ipynb" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK1 --overwrite
snow stage put "$PROJECT_ROOT/assets/Notebooks/environment.yml" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK1 --overwrite

# Notebook 2
snow stage put "$PROJECT_ROOT/assets/Notebooks/2_ANALYSE_SOUND.ipynb" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK2 --overwrite
snow stage put "$PROJECT_ROOT/assets/Notebooks/environment.yml" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK2 --overwrite

# Notebook 3 (GPU)
snow stage put "$PROJECT_ROOT/assets/Notebooks/3_BUILD_A_QUANTITIVE_MODEL.ipynb" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK3 --overwrite
snow stage put "$PROJECT_ROOT/assets/Notebooks/ds_environment.yml" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK3 --overwrite

# Notebook 4
snow stage put "$PROJECT_ROOT/assets/Notebooks/4_CREATE_SEARCH_SERVICE.ipynb" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK4 --overwrite
snow stage put "$PROJECT_ROOT/assets/Notebooks/environment.yml" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK4 --overwrite

# Notebook 5
snow stage put "$PROJECT_ROOT/assets/Notebooks/5_CORTEX_ANALYST.ipynb" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK5 --overwrite
snow stage put "$PROJECT_ROOT/assets/Notebooks/environment.yml" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK5 --overwrite

echo "✅ Notebook files uploaded!"

# =====================================================
# FSI Data (for 08_custom_agent_tools.sql)
# =====================================================
echo ""
echo "💹 Uploading FSI data for ML predictions..."

snow stage put "$PROJECT_ROOT/assets/data/fsi_data.csv" \
    @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.data_files_stage --overwrite

echo "✅ FSI data uploaded!"

echo ""
echo "🎉 All data files uploaded successfully!"
echo ""
echo "Next steps:"
echo "  1. Run: snow sql -f assets/sql_for_snowcli/02_data_foundation.sql"
echo "  2. Run: snow sql -f assets/sql_for_snowcli/03_deploy_cortex_analyst.sql"
echo "  3. Continue with remaining scripts..."

