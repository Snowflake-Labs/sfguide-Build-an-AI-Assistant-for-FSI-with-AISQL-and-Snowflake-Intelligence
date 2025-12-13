# FSI Cortex Assistant - Snowflake CLI Deployment

This folder contains SQL scripts designed to work with the **Snowflake CLI (`snow`)** instead of Git integration.

## Prerequisites

1. **Snowflake CLI installed and configured**
   ```bash
   # Install via pip
   pip install snowflake-cli-labs
   
   # Or via homebrew
   brew install snowflake-cli
   
   # Configure connection
   snow connection add
   ```

2. **ACCOUNTADMIN role access** in your Snowflake account

3. **Clone this repository locally**
   ```bash
   git clone https://github.com/Snowflake-Labs/sfguide-Build-an-AI-Assistant-for-FSI-with-AISQL-and-Snowflake-Intelligence.git
   cd sfguide-Build-an-AI-Assistant-for-FSI-with-AISQL-and-Snowflake-Intelligence
   ```

## Deployment Steps

### Step 1: Configure Account (Run SQL)
```bash
snow sql -f assets/sql_for_snowcli/01_configure_account.sql
```

### Step 2: Upload Data Files & Run Data Foundation
```bash
# Upload data files first
./assets/sql_for_snowcli/upload_files.sh

# Then run the SQL
snow sql -f assets/sql_for_snowcli/02_data_foundation.sql
```

### Step 3: Deploy Cortex Analyst
```bash
# Upload semantic models
snow stage put assets/semantic_models/*.yaml @ACCELERATE_AI_IN_FSI.CORTEX_ANALYST.cortex_analyst --overwrite

# Run SQL
snow sql -f assets/sql_for_snowcli/03_deploy_cortex_analyst.sql
```

### Step 4: Deploy Streamlit
```bash
# Upload Streamlit files
snow stage put assets/Streamlit/2_cortex_agent_soph/app.py @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.STREAMLIT2 --overwrite
snow stage put assets/Streamlit/2_cortex_agent_soph/environment.yml @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.STREAMLIT2 --overwrite
snow stage put assets/Streamlit/2_cortex_agent_soph/styles.css @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.STREAMLIT2 --overwrite
snow stage put assets/Streamlit/2_cortex_agent_soph/config.toml @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.STREAMLIT2/.streamlit --overwrite

# Run SQL
snow sql -f assets/sql_for_snowcli/04_deploy_streamlit.sql
```

### Step 5: Deploy Notebooks
```bash
# Upload notebook files
snow stage put assets/Notebooks/1_EXTRACT_DATA_FROM_DOCUMENTS.ipynb @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK1 --overwrite
snow stage put assets/Notebooks/environment.yml @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK1 --overwrite

snow stage put assets/Notebooks/2_ANALYSE_SOUND.ipynb @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK2 --overwrite
snow stage put assets/Notebooks/environment.yml @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK2 --overwrite

snow stage put assets/Notebooks/3_BUILD_A_QUANTITIVE_MODEL.ipynb @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK3 --overwrite
snow stage put assets/Notebooks/ds_environment.yml @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK3 --overwrite

snow stage put assets/Notebooks/4_CREATE_SEARCH_SERVICE.ipynb @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK4 --overwrite
snow stage put assets/Notebooks/environment.yml @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK4 --overwrite

snow stage put assets/Notebooks/5_CORTEX_ANALYST.ipynb @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK5 --overwrite
snow stage put assets/Notebooks/environment.yml @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.NOTEBOOK5 --overwrite

# Run SQL
snow sql -f assets/sql_for_snowcli/05_deploy_notebooks.sql
```

### Step 5b: Deploy GPU Notebook (Optional)
```bash
# Only run if GPU is available in your region
snow sql -f assets/sql_for_snowcli/05b_deploy_gpu_notebook.sql
```

### Step 6: Deploy Document AI
```bash
# Upload documents (see upload_files.sh for full list)
./assets/sql_for_snowcli/upload_documents.sh

# Run SQL
snow sql -f assets/sql_for_snowcli/06_deploy_documentai.sql
```

### Step 7: Deploy SnowMail Native App
```bash
# Upload native app files
snow stage put assets/native_app_snowmail/manifest.yml @ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE --overwrite
snow stage put assets/native_app_snowmail/setup.sql @ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE --overwrite
snow stage put assets/native_app_snowmail/streamlit/email_viewer.py @ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE/streamlit --overwrite

# Run SQL
snow sql -f assets/sql_for_snowcli/07_deploy_snowmail.sql
```

### Step 8: Deploy Custom Agent Tools
```bash
# Upload FSI data
snow stage put assets/data/fsi_data.csv @ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.data_files_stage --overwrite

# Run SQL
snow sql -f assets/sql_for_snowcli/08_custom_agent_tools.sql
```

## One-Liner Deployment

For a complete deployment, you can run:

```bash
# Make scripts executable
chmod +x assets/sql_for_snowcli/*.sh

# Run full deployment
./assets/sql_for_snowcli/deploy_all.sh
```

## Key Differences from Git Integration Version

| Git Integration | Snowflake CLI |
|----------------|---------------|
| `COPY FILES FROM @GIT_REPO/...` | `snow stage put local_file @STAGE` |
| Requires Git API Integration | No integration needed |
| Files pulled from GitHub | Files pushed from local |
| One-time Git setup | No setup required |

## Troubleshooting

### Permission Denied
```bash
# Ensure you have ACCOUNTADMIN role
snow sql -q "USE ROLE ACCOUNTADMIN;"
```

### Stage Not Found
```bash
# Create the stage first by running the SQL script
snow sql -f assets/sql_for_snowcli/01_configure_account.sql
```

### File Upload Failed
```bash
# Check your connection
snow connection test

# Verify stage exists
snow sql -q "SHOW STAGES IN SCHEMA ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA;"
```

