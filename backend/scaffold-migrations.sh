#!/usr/bin/env bash
# Script tao 13 file Flyway migration RONG (chi co header comment) cho backend VietJob
# Chay TU BEN TRONG thu muc backend/ (ngang hang pom.xml)
set -e

if [ ! -f "pom.xml" ]; then
  echo "LOI: khong thay pom.xml. Hay chay script nay tu ben trong thu muc backend/"
  exit 1
fi

DIR="src/main/resources/db/migration"
mkdir -p "$DIR"

declare -A migrations=(
  ["V1__create_user_auth.sql"]="USER, OAUTH_ACCOUNT, OTP_VERIFICATION, PASSWORD_RESET_TOKEN"
  ["V2__create_candidate_profile.sql"]="CANDIDATE_PROFILE (co cot moderation)"
  ["V3__create_cv_core.sql"]="CV_TEMPLATE, CV, CV_FILE + seed templates"
  ["V4__create_cv_detail.sql"]="EDUCATION, EXPERIENCE, SKILL, CV_SKILL, CERTIFICATE, PROJECT, LANGUAGE, CV_LANGUAGE"
  ["V5__create_company_profile.sql"]="COMPANY_PROFILE (co cot moderation), COMPANY_IMAGE, COMPANY_BENEFIT"
  ["V6__create_job_post.sql"]="JOB_CATEGORY, JOB_POST (co cot moderation), JOB_SKILL, JOB_TAG, JOB_TAG_MAPPING, SAVED_JOB"
  ["V7__create_application_interview.sql"]="APPLICATION, APPLICATION_HISTORY, INTERVIEW_SCHEDULE"
  ["V8__create_candidate_pool.sql"]="SAVED_CANDIDATE, CANDIDATE_REVIEW"
  ["V9__create_messaging.sql"]="CONVERSATION, MESSAGE"
  ["V10__create_ai_tables.sql"]="AI_RECOMMENDATION, AI_SUGGESTION"
  ["V11__create_payment.sql"]="SERVICE_PLAN, SUBSCRIPTION, TRANSACTION + seed plans"
  ["V12__create_notif_audit.sql"]="NOTIFICATION, AUDIT_LOG"
  ["V13__create_indexes.sql"]="Toan bo index hieu nang (search, moderation...)"
)

for fname in "V1__create_user_auth.sql" "V2__create_candidate_profile.sql" "V3__create_cv_core.sql" \
  "V4__create_cv_detail.sql" "V5__create_company_profile.sql" "V6__create_job_post.sql" \
  "V7__create_application_interview.sql" "V8__create_candidate_pool.sql" "V9__create_messaging.sql" \
  "V10__create_ai_tables.sql" "V11__create_payment.sql" "V12__create_notif_audit.sql" \
  "V13__create_indexes.sql"; do
  desc="${migrations[$fname]}"
  cat > "$DIR/$fname" << SQLEOF
-- ============================================================
-- $fname
-- Bang: $desc
-- TODO: viet CREATE TABLE theo cu phap PostgreSQL
-- ============================================================
SQLEOF
done

echo "Da tao xong 13 file Flyway migration trong $DIR"
ls "$DIR"
