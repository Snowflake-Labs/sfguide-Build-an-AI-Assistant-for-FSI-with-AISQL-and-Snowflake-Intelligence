-- ========================================
-- Deploy SnowMail Native App
-- ========================================
-- SNOWFLAKE CLI VERSION - Files uploaded via snow stage put
-- PREREQUISITE: Run upload_snowmail.sh first to upload native app files!
-- ========================================
-- This script deploys SnowMail as a Snowflake Native Application
-- providing a Gmail-style email viewer for FSI Cortex Assistant demos

-- Use ACCOUNTADMIN for creating application packages and granting permissions
USE ROLE ACCOUNTADMIN;
USE WAREHOUSE DEFAULT_WH;

-- ========================================
-- Step 1: Create Application Package Infrastructure
-- ========================================

CREATE DATABASE IF NOT EXISTS ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG;
CREATE SCHEMA IF NOT EXISTS ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE;

CREATE STAGE IF NOT EXISTS ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE
    DIRECTORY = (ENABLE = TRUE)
    COMMENT = 'Stage for SnowMail Native App artifacts';

-- ========================================
-- Step 2: Upload Application Files via Snow CLI
-- ========================================

-- NOTE: Files should already be uploaded via: ./upload_snowmail.sh
-- If not, run:
--   snow stage put assets/native_app_snowmail/manifest.yml @ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE --overwrite
--   snow stage put assets/native_app_snowmail/setup.sql @ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE --overwrite
--   snow stage put assets/native_app_snowmail/streamlit/email_viewer.py "@ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE/streamlit" --overwrite

-- Verify files uploaded
LIST @ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE;

-- ========================================
-- Step 3: Clean Deployment - Drop and Recreate Package
-- ========================================

-- Drop the application first
DROP APPLICATION IF EXISTS SNOWMAIL;

-- Drop and recreate the application package completely
-- This is the cleanest approach to avoid version accumulation issues
DROP APPLICATION PACKAGE IF EXISTS SNOWMAIL_PKG;

CREATE APPLICATION PACKAGE SNOWMAIL_PKG
    COMMENT = 'SnowMail - Gmail-style email viewer for FSI Cortex Assistant'
    ENABLE_RELEASE_CHANNELS = FALSE;

-- Add the version (simpler syntax when release channels are disabled)
ALTER APPLICATION PACKAGE SNOWMAIL_PKG 
    ADD VERSION V1_0
    USING '@ACCELERATE_AI_IN_FSI_SNOWMAIL_PKG.APP_CODE.SNOWMAIL_STAGE'
    LABEL = 'SnowMail v1.0 - Snow CLI Deployment';

-- Set as the default version
ALTER APPLICATION PACKAGE SNOWMAIL_PKG
    SET DEFAULT RELEASE DIRECTIVE
    VERSION = V1_0
    PATCH = 0;

-- ========================================
-- Step 4: Create Application Instance
-- ========================================

-- Create the application from the package
CREATE APPLICATION SNOWMAIL
    FROM APPLICATION PACKAGE SNOWMAIL_PKG
    COMMENT = 'SnowMail Email Viewer for FSI Cortex Assistant Demos';

-- ========================================
-- Step 5: Grant Permissions to SnowMail Application
-- ========================================

-- Ensure EMAIL_PREVIEWS table exists (should be created in script 02)
-- If script 02 hasn't been run, create a minimal version for SnowMail to work
CREATE TABLE IF NOT EXISTS ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.EMAIL_PREVIEWS (
    EMAIL_ID VARCHAR(100) PRIMARY KEY,
    RECIPIENT_EMAIL VARCHAR(500),
    SUBJECT VARCHAR(1000),
    HTML_CONTENT VARCHAR,
    CREATED_AT TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP(),
    TICKER VARCHAR(50),
    RATING VARCHAR(50),
    SENTIMENT VARCHAR(50)
)
COMMENT = 'Email previews for SnowMail Native App - populated by SEND_EMAIL_NOTIFICATION procedure';

-- Grant database and schema access
GRANT USAGE ON DATABASE ACCELERATE_AI_IN_FSI TO APPLICATION SNOWMAIL;
GRANT USAGE ON SCHEMA ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA TO APPLICATION SNOWMAIL;

-- Grant table permissions on EMAIL_PREVIEWS
-- SELECT: Read emails for display in UI
-- DELETE: Allow users to delete emails from inbox
-- Note: INSERT is handled by SEND_EMAIL_NOTIFICATION procedure, not by the app
GRANT SELECT, DELETE ON TABLE ACCELERATE_AI_IN_FSI.DEFAULT_SCHEMA.EMAIL_PREVIEWS TO APPLICATION SNOWMAIL;

-- Grant warehouse access for Streamlit execution
GRANT USAGE ON WAREHOUSE DEFAULT_WH TO APPLICATION SNOWMAIL;

-- ========================================
-- Deployment Complete
-- ========================================

SELECT 'SnowMail Native App deployed successfully!' as STATUS,
       'Application: SNOWMAIL' as APP_NAME,
       'Package: SNOWMAIL_PKG' as PACKAGE_NAME,
       'Version: V1_0' as VERSION,
       'Deployment: Snow CLI' as DEPLOYMENT_METHOD,
       'Access URL: https://app.snowflake.com/<org>/<account>/#/apps/application/SNOWMAIL/schema/APP_SCHEMA/streamlit/EMAIL_VIEWER' as URL;

