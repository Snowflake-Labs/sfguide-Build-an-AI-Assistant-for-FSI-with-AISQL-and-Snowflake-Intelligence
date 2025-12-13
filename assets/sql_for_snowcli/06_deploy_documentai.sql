-- =====================================================
-- FSI Cortex Assistant - Deploy Document AI Stages
-- =====================================================
-- SNOWFLAKE CLI VERSION - Files uploaded via snow stage put
-- PREREQUISITE: Run upload_documents.sh first to upload document files!
-- =====================================================

ALTER SESSION SET QUERY_TAG = '''{"origin":"sf_sit-is", "name":"Build an AI Assistant for FSI using AISQL and Snowflake Intelligence", "version":{"major":1, "minor":0},"attributes":{"is_quickstart":1, "source":"sql"}}''';
USE ROLE ACCOUNTADMIN;
GRANT DATABASE ROLE SNOWFLAKE.DOCUMENT_INTELLIGENCE_CREATOR TO ROLE ACCOUNTADMIN;

-- Continue with ACCOUNTADMIN for all operations
GRANT CREATE snowflake.ml.document_intelligence on schema ACCELERATE_AI_IN_FSI.DOCUMENT_AI to role ACCOUNTADMIN;
GRANT CREATE MODEL ON SCHEMA ACCELERATE_AI_IN_FSI.DOCUMENT_AI TO ROLE ACCOUNTADMIN;

-- =====================================================
-- Create Stages for Document Uploads
-- =====================================================
-- NOTE: All document files should be uploaded BEFORE running this script
-- Run: ./upload_documents.sh

CREATE OR REPLACE STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.analyst_reports
  DIRECTORY = (enable = true)
  ENCRYPTION = (type = 'snowflake_sse');

-- NOTE: Files uploaded via: snow stage put assets/documents/analyst_reports/*.pdf @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.analyst_reports --overwrite

ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.analyst_reports REFRESH;

CREATE OR REPLACE STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.earnings_calls
  DIRECTORY = (enable = true)
  ENCRYPTION = (type = 'snowflake_sse');

-- NOTE: Files uploaded via: snow stage put assets/documents/audio/*.mp3 @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.earnings_calls --overwrite

ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.earnings_calls REFRESH;

CREATE OR REPLACE STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.financial_reports
  DIRECTORY = (enable = true)
  ENCRYPTION = (type = 'snowflake_sse');

-- NOTE: Files uploaded via: snow stage put assets/documents/financial_reports/*.pdf @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.financial_reports --overwrite

ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.financial_reports REFRESH;

CREATE OR REPLACE STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.infographics
  DIRECTORY = (enable = true)
  ENCRYPTION = (type = 'snowflake_sse');

-- NOTE: Files uploaded via: snow stage put assets/documents/infographics/*.png @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.infographics --overwrite

ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.infographics REFRESH;

-- =====================================================
-- Investment Management Documents Stage
-- =====================================================
-- Stage for authoritative investment management research papers
-- Sources: Federal Reserve Board, NBER
-- Topics: Portfolio management, asset allocation, risk management, ESG investing
-- =====================================================

CREATE OR REPLACE STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.investment_management
  DIRECTORY = (enable = true)
  ENCRYPTION = (type = 'snowflake_sse')
  COMMENT = 'Investment management research papers from Federal Reserve and NBER - portfolio optimization, asset allocation, risk management, ESG investing';

-- NOTE: Files uploaded via: snow stage put assets/documents/investment_research/*.pdf @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.investment_management --overwrite

ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.investment_management REFRESH;

-- Verify uploaded files
LIST @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.investment_management;

-- =====================================================
-- Annual Reports Stage (FY2024 and FY2025)
-- =====================================================
-- Stage for comprehensive annual reports with charts
-- Includes 22 PDFs: 11 companies × 2 fiscal years
-- Features: Financial highlights, competitive analysis, NRNT collapse narrative
-- =====================================================

CREATE OR REPLACE STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.ANNUAL_REPORTS
  DIRECTORY = (enable = true)
  ENCRYPTION = (type = 'snowflake_sse')
  COMMENT = 'Annual Reports FY2024 and FY2025 - 11 companies with financial data, charts, competitive analysis, and NRNT collapse storyline';

-- NOTE: Files uploaded via upload_documents.sh to FY2024/ and FY2025/ subdirectories

ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.ANNUAL_REPORTS REFRESH;

-- Verify annual reports uploaded
LIST @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.ANNUAL_REPORTS;

-- =====================================================
-- Executive Team Bios Stage
-- =====================================================
-- Stage for executive leadership team biographies with AI-generated portraits
-- Includes 11 PDFs: One per company with all executives
-- Features: Professional bios, experience, achievements, AI-generated headshots
-- =====================================================

CREATE OR REPLACE STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_BIOS
  DIRECTORY = (enable = true)
  ENCRYPTION = (type = 'snowflake_sse')
  COMMENT = 'Executive team biographies with AI-generated portraits - Leadership bios for all 11 companies (~30 executives total)';

-- NOTE: Files uploaded via: snow stage put assets/documents/executive_bios/*.pdf @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_BIOS --overwrite

ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_BIOS REFRESH;

-- Verify executive bios uploaded
LIST @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_BIOS;

-- =====================================================
-- Executive Portraits Stage
-- =====================================================
-- Stage for AI-generated executive headshot portraits
-- Organized by company directory for easy browsing
-- Features: Gemini-generated professional headshots (~30 executives)
-- =====================================================

CREATE OR REPLACE STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_PORTRAITS
  DIRECTORY = (enable = true)
  ENCRYPTION = (type = 'snowflake_sse')
  COMMENT = 'AI-generated executive portraits organized by company - Professional headshots for ~30 executives across 11 companies';

-- NOTE: Files uploaded via upload_documents.sh to company subdirectories (SNOW/, NRNT/, etc.)

ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_PORTRAITS REFRESH;

-- Verify executive portraits uploaded
LIST @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.EXECUTIVE_PORTRAITS;

-- =====================================================
-- Interviews Stage
-- =====================================================
-- Stage for executive interviews and special content
-- Features: NRNT CEO post-collapse interview, investigative journalism pieces
-- Format: MP3 audio files for AI_TRANSCRIBE processing
-- =====================================================

CREATE OR REPLACE STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.INTERVIEWS
  DIRECTORY = (enable = true)
  ENCRYPTION = (type = 'snowflake_sse')
  COMMENT = 'Executive interviews and investigative journalism - MP3 audio files including NRNT CEO post-collapse interview';

-- NOTE: Files uploaded via upload_documents.sh

ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.INTERVIEWS REFRESH;

-- Verify interviews uploaded
LIST @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.INTERVIEWS;

-- =====================================================
-- SOCIAL MEDIA IMAGES STAGE
-- =====================================================
-- Purpose: Store product/user-generated images referenced in social media posts
-- Content: 7 PNG images showing complete NRNT lifecycle from hype to bankruptcy
-- Usage: Can be linked to SOCIAL_MEDIA_NRNT table via IMAGE_FILENAME column
-- Timeline & Images:
--   EARLY HYPE (Aug-Sept 2024):
--     - dev_team_icecream.png (teams using product)
--     - eating_icecream.png (general consumption)
--     - icecream_brainfog_gone.png (before/after success)
--     - neuro_icecream.png (product shots)
--   CRISIS (Sept-Nov 2024):
--     - icecream_in_landfill_recall.png (waste/recall/side effects)
--     - chinese_man_not_happy_angry_icecream.png (VIRAL STORY: Chinese man's mother hospitalized)
--   COLLAPSE & AFTERMATH (Nov-Dec 2024):
--     - ceo_neuro_nectar_leaving_office_gone_bust.png (bankruptcy/executive departure)
-- Viral Story: ~83 posts reference Chinese man who bought NRNT for his elderly mother's
--   memory issues; she developed brain damage + gastric problems and was hospitalized.
--   Story went viral during crisis period, shared/reposted extensively.
-- =====================================================

CREATE OR REPLACE STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.SOCIAL_MEDIA_IMAGES
  DIRECTORY = (enable = true)
  ENCRYPTION = (type = 'snowflake_sse')
  COMMENT = 'Social media images - 7 PNG files showing complete NRNT narrative arc including viral Chinese mother story (~338 posts with images, visual story of rise and fall)';

-- NOTE: Files uploaded via upload_documents.sh

ALTER STAGE ACCELERATE_AI_IN_FSI.DOCUMENT_AI.SOCIAL_MEDIA_IMAGES REFRESH;

-- Verify images uploaded
LIST @ACCELERATE_AI_IN_FSI.DOCUMENT_AI.SOCIAL_MEDIA_IMAGES;

-- =====================================================
-- DEPLOYMENT COMPLETE
-- =====================================================

SELECT '✅ Document AI stages created!' AS status,
       '📄 10 stages ready for documents' AS stages,
       '📤 Make sure you ran upload_documents.sh first!' AS reminder,
       'Next: Run 07_deploy_snowmail.sql' AS next_step;

