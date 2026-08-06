#!/usr/bin/env bash
# Script tu dong tao khung thu muc + file .java rong cho backend VietJob
# Chay script nay TU BEN TRONG thu muc backend/ (ngang hang pom.xml)
set -e
JAVA_ROOT="src/main/java/com/vietjob/backend"
TEST_ROOT="src/test/java/com/vietjob/backend"

if [ ! -f "pom.xml" ]; then
  echo "LOI: khong thay pom.xml. Hay chay script nay tu ben trong thu muc backend/"
  exit 1
fi

echo "Dang tao khung thu muc + file .java rong..."

mkdir -p "$JAVA_ROOT/config"
cat > "$JAVA_ROOT/config/SecurityConfig.java" << 'JAVA_EOF'
package com.vietjob.backend.config;

public class SecurityConfig {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/config"
cat > "$JAVA_ROOT/config/JwtConfig.java" << 'JAVA_EOF'
package com.vietjob.backend.config;

public class JwtConfig {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/config"
cat > "$JAVA_ROOT/config/RedisConfig.java" << 'JAVA_EOF'
package com.vietjob.backend.config;

public class RedisConfig {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/config"
cat > "$JAVA_ROOT/config/WebSocketConfig.java" << 'JAVA_EOF'
package com.vietjob.backend.config;

public class WebSocketConfig {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/config"
cat > "$JAVA_ROOT/config/OpenApiConfig.java" << 'JAVA_EOF'
package com.vietjob.backend.config;

public class OpenApiConfig {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/config"
cat > "$JAVA_ROOT/config/MailConfig.java" << 'JAVA_EOF'
package com.vietjob.backend.config;

public class MailConfig {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/config"
cat > "$JAVA_ROOT/config/StripeConfig.java" << 'JAVA_EOF'
package com.vietjob.backend.config;

public class StripeConfig {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/config"
cat > "$JAVA_ROOT/config/OpenAiConfig.java" << 'JAVA_EOF'
package com.vietjob.backend.config;

public class OpenAiConfig {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/config"
cat > "$JAVA_ROOT/config/SchedulerConfig.java" << 'JAVA_EOF'
package com.vietjob.backend.config;

public class SchedulerConfig {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/config"
cat > "$JAVA_ROOT/config/AuditLogAspect.java" << 'JAVA_EOF'
package com.vietjob.backend.config;

public class AuditLogAspect {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/exception"
cat > "$JAVA_ROOT/shared/exception/GlobalExceptionHandler.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.exception;

public class GlobalExceptionHandler {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/exception"
cat > "$JAVA_ROOT/shared/exception/ResourceNotFoundException.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.exception;

public class ResourceNotFoundException {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/exception"
cat > "$JAVA_ROOT/shared/exception/ForbiddenException.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.exception;

public class ForbiddenException {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/exception"
cat > "$JAVA_ROOT/shared/exception/ConflictException.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.exception;

public class ConflictException {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/exception"
cat > "$JAVA_ROOT/shared/exception/BadRequestException.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.exception;

public class BadRequestException {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/exception"
cat > "$JAVA_ROOT/shared/exception/PaymentException.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.exception;

public class PaymentException {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/response"
cat > "$JAVA_ROOT/shared/response/ApiResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.response;

public class ApiResponse {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/response"
cat > "$JAVA_ROOT/shared/response/PageResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.response;

public class PageResponse {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/moderation"
cat > "$JAVA_ROOT/shared/moderation/ModerationStatus.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.moderation;

public enum ModerationStatus {
    // TODO: define enum values
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/moderation"
cat > "$JAVA_ROOT/shared/moderation/Moderatable.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.moderation;

public interface Moderatable {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/util"
cat > "$JAVA_ROOT/shared/util/SlugUtil.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.util;

public class SlugUtil {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/shared/util"
cat > "$JAVA_ROOT/shared/util/TokenUtil.java" << 'JAVA_EOF'
package com.vietjob.backend.shared.util;

public class TokenUtil {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/User.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class User {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/OAuthAccount.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class OAuthAccount {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/OtpVerification.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class OtpVerification {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/PasswordResetToken.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class PasswordResetToken {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/CandidateProfile.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class CandidateProfile {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/CvTemplate.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class CvTemplate {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Cv.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Cv {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Education.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Education {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Experience.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Experience {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Skill.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Skill {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/CvSkill.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class CvSkill {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Certificate.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Certificate {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Project.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Project {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Language.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Language {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/CvLanguage.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class CvLanguage {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/CvFile.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class CvFile {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/CompanyProfile.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class CompanyProfile {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/CompanyImage.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class CompanyImage {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/CompanyBenefit.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class CompanyBenefit {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/JobCategory.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class JobCategory {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/JobPost.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class JobPost {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/JobSkill.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class JobSkill {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/JobTag.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class JobTag {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/JobTagMapping.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class JobTagMapping {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/SavedJob.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class SavedJob {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Application.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Application {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/ApplicationHistory.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class ApplicationHistory {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/InterviewSchedule.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class InterviewSchedule {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/SavedCandidate.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class SavedCandidate {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/CandidateReview.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class CandidateReview {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Conversation.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Conversation {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Message.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Message {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/AiRecommendation.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class AiRecommendation {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/AiSuggestion.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class AiSuggestion {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/ServicePlan.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class ServicePlan {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Subscription.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Subscription {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Transaction.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Transaction {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/Notification.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class Notification {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/domain"
cat > "$JAVA_ROOT/domain/AuditLog.java" << 'JAVA_EOF'
package com.vietjob.backend.domain;

public class AuditLog {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/UserRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.User;

public interface UserRepository extends JpaRepository<User, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/OAuthAccountRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.OAuthAccount;

public interface OAuthAccountRepository extends JpaRepository<OAuthAccount, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/OtpVerificationRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.OtpVerification;

public interface OtpVerificationRepository extends JpaRepository<OtpVerification, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/PasswordResetTokenRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.PasswordResetToken;

public interface PasswordResetTokenRepository extends JpaRepository<PasswordResetToken, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CandidateProfileRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CandidateProfile;

public interface CandidateProfileRepository extends JpaRepository<CandidateProfile, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CvTemplateRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CvTemplate;

public interface CvTemplateRepository extends JpaRepository<CvTemplate, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CvRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Cv;

public interface CvRepository extends JpaRepository<Cv, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/EducationRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Education;

public interface EducationRepository extends JpaRepository<Education, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/ExperienceRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Experience;

public interface ExperienceRepository extends JpaRepository<Experience, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/SkillRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Skill;

public interface SkillRepository extends JpaRepository<Skill, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CvSkillRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CvSkill;

public interface CvSkillRepository extends JpaRepository<CvSkill, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CertificateRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Certificate;

public interface CertificateRepository extends JpaRepository<Certificate, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/ProjectRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Project;

public interface ProjectRepository extends JpaRepository<Project, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/LanguageRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Language;

public interface LanguageRepository extends JpaRepository<Language, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CvLanguageRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CvLanguage;

public interface CvLanguageRepository extends JpaRepository<CvLanguage, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CvFileRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CvFile;

public interface CvFileRepository extends JpaRepository<CvFile, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CompanyProfileRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CompanyProfile;

public interface CompanyProfileRepository extends JpaRepository<CompanyProfile, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CompanyImageRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CompanyImage;

public interface CompanyImageRepository extends JpaRepository<CompanyImage, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CompanyBenefitRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CompanyBenefit;

public interface CompanyBenefitRepository extends JpaRepository<CompanyBenefit, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/JobCategoryRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.JobCategory;

public interface JobCategoryRepository extends JpaRepository<JobCategory, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/JobPostRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.JobPost;

public interface JobPostRepository extends JpaRepository<JobPost, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/JobSkillRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.JobSkill;

public interface JobSkillRepository extends JpaRepository<JobSkill, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/JobTagRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.JobTag;

public interface JobTagRepository extends JpaRepository<JobTag, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/JobTagMappingRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.JobTagMapping;

public interface JobTagMappingRepository extends JpaRepository<JobTagMapping, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/SavedJobRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.SavedJob;

public interface SavedJobRepository extends JpaRepository<SavedJob, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/ApplicationRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Application;

public interface ApplicationRepository extends JpaRepository<Application, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/ApplicationHistoryRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.ApplicationHistory;

public interface ApplicationHistoryRepository extends JpaRepository<ApplicationHistory, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/InterviewScheduleRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.InterviewSchedule;

public interface InterviewScheduleRepository extends JpaRepository<InterviewSchedule, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/SavedCandidateRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.SavedCandidate;

public interface SavedCandidateRepository extends JpaRepository<SavedCandidate, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/CandidateReviewRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CandidateReview;

public interface CandidateReviewRepository extends JpaRepository<CandidateReview, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/ConversationRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Conversation;

public interface ConversationRepository extends JpaRepository<Conversation, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/MessageRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Message;

public interface MessageRepository extends JpaRepository<Message, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/AiRecommendationRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.AiRecommendation;

public interface AiRecommendationRepository extends JpaRepository<AiRecommendation, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/AiSuggestionRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.AiSuggestion;

public interface AiSuggestionRepository extends JpaRepository<AiSuggestion, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/ServicePlanRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.ServicePlan;

public interface ServicePlanRepository extends JpaRepository<ServicePlan, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/SubscriptionRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Subscription;

public interface SubscriptionRepository extends JpaRepository<Subscription, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/TransactionRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Transaction;

public interface TransactionRepository extends JpaRepository<Transaction, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/NotificationRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Notification;

public interface NotificationRepository extends JpaRepository<Notification, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/repository"
cat > "$JAVA_ROOT/repository/AuditLogRepository.java" << 'JAVA_EOF'
package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.AuditLog;

public interface AuditLogRepository extends JpaRepository<AuditLog, Long> {
    // TODO: custom query methods
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/controller"
cat > "$JAVA_ROOT/auth/controller/AuthController.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.controller;

public class AuthController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/controller"
cat > "$JAVA_ROOT/auth/controller/UserController.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.controller;

public class UserController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/service"
cat > "$JAVA_ROOT/auth/service/AuthService.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.service;

public class AuthService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/service"
cat > "$JAVA_ROOT/auth/service/OAuthService.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.service;

public class OAuthService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/service"
cat > "$JAVA_ROOT/auth/service/OtpService.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.service;

public class OtpService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/service"
cat > "$JAVA_ROOT/auth/service/UserService.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.service;

public class UserService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/dto"
cat > "$JAVA_ROOT/auth/dto/RegisterRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.dto;

public record RegisterRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/dto"
cat > "$JAVA_ROOT/auth/dto/LoginRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.dto;

public record LoginRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/dto"
cat > "$JAVA_ROOT/auth/dto/LoginResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.dto;

public record LoginResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/dto"
cat > "$JAVA_ROOT/auth/dto/ForgotPasswordRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.dto;

public record ForgotPasswordRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/dto"
cat > "$JAVA_ROOT/auth/dto/ResetPasswordRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.dto;

public record ResetPasswordRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/dto"
cat > "$JAVA_ROOT/auth/dto/OtpRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.dto;

public record OtpRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/dto"
cat > "$JAVA_ROOT/auth/dto/UpdateProfileRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.dto;

public record UpdateProfileRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/dto"
cat > "$JAVA_ROOT/auth/dto/ChangePasswordRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.dto;

public record ChangePasswordRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/dto"
cat > "$JAVA_ROOT/auth/dto/UserResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.dto;

public record UserResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/security"
cat > "$JAVA_ROOT/auth/security/JwtAuthFilter.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.security;

public class JwtAuthFilter {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/security"
cat > "$JAVA_ROOT/auth/security/UserDetailsServiceImpl.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.security;

public class UserDetailsServiceImpl {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/auth/security"
cat > "$JAVA_ROOT/auth/security/CustomOAuth2UserService.java" << 'JAVA_EOF'
package com.vietjob.backend.auth.security;

public class CustomOAuth2UserService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidate/controller"
cat > "$JAVA_ROOT/candidate/controller/CandidateProfileController.java" << 'JAVA_EOF'
package com.vietjob.backend.candidate.controller;

public class CandidateProfileController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidate/controller"
cat > "$JAVA_ROOT/candidate/controller/CandidatePublicController.java" << 'JAVA_EOF'
package com.vietjob.backend.candidate.controller;

public class CandidatePublicController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidate/service"
cat > "$JAVA_ROOT/candidate/service/CandidateProfileService.java" << 'JAVA_EOF'
package com.vietjob.backend.candidate.service;

public class CandidateProfileService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidate/dto"
cat > "$JAVA_ROOT/candidate/dto/CandidateProfileRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.candidate.dto;

public record CandidateProfileRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidate/dto"
cat > "$JAVA_ROOT/candidate/dto/CandidateProfileResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.candidate.dto;

public record CandidateProfileResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/controller"
cat > "$JAVA_ROOT/cv/controller/CVController.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.controller;

public class CVController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/controller"
cat > "$JAVA_ROOT/cv/controller/EducationController.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.controller;

public class EducationController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/controller"
cat > "$JAVA_ROOT/cv/controller/ExperienceController.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.controller;

public class ExperienceController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/controller"
cat > "$JAVA_ROOT/cv/controller/CVSkillController.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.controller;

public class CVSkillController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/controller"
cat > "$JAVA_ROOT/cv/controller/CertificateController.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.controller;

public class CertificateController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/controller"
cat > "$JAVA_ROOT/cv/controller/ProjectController.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.controller;

public class ProjectController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/controller"
cat > "$JAVA_ROOT/cv/controller/CVLanguageController.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.controller;

public class CVLanguageController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/controller"
cat > "$JAVA_ROOT/cv/controller/CVTemplateController.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.controller;

public class CVTemplateController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/controller"
cat > "$JAVA_ROOT/cv/controller/CVPublicController.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.controller;

public class CVPublicController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/service"
cat > "$JAVA_ROOT/cv/service/CVService.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.service;

public class CVService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/service"
cat > "$JAVA_ROOT/cv/service/EducationService.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.service;

public class EducationService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/service"
cat > "$JAVA_ROOT/cv/service/ExperienceService.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.service;

public class ExperienceService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/service"
cat > "$JAVA_ROOT/cv/service/CVSkillService.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.service;

public class CVSkillService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/service"
cat > "$JAVA_ROOT/cv/service/CertificateService.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.service;

public class CertificateService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/service"
cat > "$JAVA_ROOT/cv/service/ProjectService.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.service;

public class ProjectService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/service"
cat > "$JAVA_ROOT/cv/service/CVLanguageService.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.service;

public class CVLanguageService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/service"
cat > "$JAVA_ROOT/cv/service/CVExportService.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.service;

public class CVExportService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/service"
cat > "$JAVA_ROOT/cv/service/CVImportService.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.service;

public class CVImportService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/CVRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record CVRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/CVResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record CVResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/EducationRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record EducationRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/EducationResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record EducationResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/ExperienceRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record ExperienceRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/ExperienceResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record ExperienceResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/CVSkillRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record CVSkillRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/CVSkillResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record CVSkillResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/CertificateRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record CertificateRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/CertificateResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record CertificateResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/ProjectRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record ProjectRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/ProjectResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record ProjectResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/CVLanguageRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record CVLanguageRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/CVLanguageResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record CVLanguageResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/CVTemplateResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record CVTemplateResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/cv/dto"
cat > "$JAVA_ROOT/cv/dto/CVImportResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.cv.dto;

public record CVImportResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/company/controller"
cat > "$JAVA_ROOT/company/controller/CompanyController.java" << 'JAVA_EOF'
package com.vietjob.backend.company.controller;

public class CompanyController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/company/controller"
cat > "$JAVA_ROOT/company/controller/CompanyImageController.java" << 'JAVA_EOF'
package com.vietjob.backend.company.controller;

public class CompanyImageController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/company/controller"
cat > "$JAVA_ROOT/company/controller/CompanyBenefitController.java" << 'JAVA_EOF'
package com.vietjob.backend.company.controller;

public class CompanyBenefitController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/company/controller"
cat > "$JAVA_ROOT/company/controller/CompanyPublicController.java" << 'JAVA_EOF'
package com.vietjob.backend.company.controller;

public class CompanyPublicController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/company/service"
cat > "$JAVA_ROOT/company/service/CompanyService.java" << 'JAVA_EOF'
package com.vietjob.backend.company.service;

public class CompanyService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/company/dto"
cat > "$JAVA_ROOT/company/dto/CompanyProfileRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.company.dto;

public record CompanyProfileRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/company/dto"
cat > "$JAVA_ROOT/company/dto/CompanyProfileResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.company.dto;

public record CompanyProfileResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/company/dto"
cat > "$JAVA_ROOT/company/dto/CompanyImageRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.company.dto;

public record CompanyImageRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/company/dto"
cat > "$JAVA_ROOT/company/dto/CompanyBenefitRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.company.dto;

public record CompanyBenefitRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/controller"
cat > "$JAVA_ROOT/job/controller/JobController.java" << 'JAVA_EOF'
package com.vietjob.backend.job.controller;

public class JobController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/controller"
cat > "$JAVA_ROOT/job/controller/JobCategoryController.java" << 'JAVA_EOF'
package com.vietjob.backend.job.controller;

public class JobCategoryController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/controller"
cat > "$JAVA_ROOT/job/controller/JobTagController.java" << 'JAVA_EOF'
package com.vietjob.backend.job.controller;

public class JobTagController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/controller"
cat > "$JAVA_ROOT/job/controller/SavedJobController.java" << 'JAVA_EOF'
package com.vietjob.backend.job.controller;

public class SavedJobController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/service"
cat > "$JAVA_ROOT/job/service/JobService.java" << 'JAVA_EOF'
package com.vietjob.backend.job.service;

public class JobService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/service"
cat > "$JAVA_ROOT/job/service/SavedJobService.java" << 'JAVA_EOF'
package com.vietjob.backend.job.service;

public class SavedJobService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/spec"
cat > "$JAVA_ROOT/job/spec/JobSpecification.java" << 'JAVA_EOF'
package com.vietjob.backend.job.spec;

public class JobSpecification {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/dto"
cat > "$JAVA_ROOT/job/dto/JobPostRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.job.dto;

public record JobPostRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/dto"
cat > "$JAVA_ROOT/job/dto/JobPostResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.job.dto;

public record JobPostResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/dto"
cat > "$JAVA_ROOT/job/dto/JobSearchRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.job.dto;

public record JobSearchRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/dto"
cat > "$JAVA_ROOT/job/dto/JobCategoryResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.job.dto;

public record JobCategoryResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/dto"
cat > "$JAVA_ROOT/job/dto/JobTagResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.job.dto;

public record JobTagResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/job/dto"
cat > "$JAVA_ROOT/job/dto/SavedJobResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.job.dto;

public record SavedJobResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/controller"
cat > "$JAVA_ROOT/application/controller/ApplicationController.java" << 'JAVA_EOF'
package com.vietjob.backend.application.controller;

public class ApplicationController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/controller"
cat > "$JAVA_ROOT/application/controller/InterviewController.java" << 'JAVA_EOF'
package com.vietjob.backend.application.controller;

public class InterviewController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/service"
cat > "$JAVA_ROOT/application/service/ApplicationService.java" << 'JAVA_EOF'
package com.vietjob.backend.application.service;

public class ApplicationService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/service"
cat > "$JAVA_ROOT/application/service/InterviewService.java" << 'JAVA_EOF'
package com.vietjob.backend.application.service;

public class InterviewService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/event"
cat > "$JAVA_ROOT/application/event/ApplicationStatusChangedEvent.java" << 'JAVA_EOF'
package com.vietjob.backend.application.event;

public class ApplicationStatusChangedEvent {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/event"
cat > "$JAVA_ROOT/application/event/InterviewCreatedEvent.java" << 'JAVA_EOF'
package com.vietjob.backend.application.event;

public class InterviewCreatedEvent {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/dto"
cat > "$JAVA_ROOT/application/dto/ApplyRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.application.dto;

public record ApplyRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/dto"
cat > "$JAVA_ROOT/application/dto/ApplicationResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.application.dto;

public record ApplicationResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/dto"
cat > "$JAVA_ROOT/application/dto/UpdateStatusRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.application.dto;

public record UpdateStatusRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/dto"
cat > "$JAVA_ROOT/application/dto/InterviewRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.application.dto;

public record InterviewRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/application/dto"
cat > "$JAVA_ROOT/application/dto/InterviewResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.application.dto;

public record InterviewResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidatepool/controller"
cat > "$JAVA_ROOT/candidatepool/controller/SavedCandidateController.java" << 'JAVA_EOF'
package com.vietjob.backend.candidatepool.controller;

public class SavedCandidateController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidatepool/controller"
cat > "$JAVA_ROOT/candidatepool/controller/CandidateReviewController.java" << 'JAVA_EOF'
package com.vietjob.backend.candidatepool.controller;

public class CandidateReviewController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidatepool/service"
cat > "$JAVA_ROOT/candidatepool/service/SavedCandidateService.java" << 'JAVA_EOF'
package com.vietjob.backend.candidatepool.service;

public class SavedCandidateService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidatepool/service"
cat > "$JAVA_ROOT/candidatepool/service/CandidateReviewService.java" << 'JAVA_EOF'
package com.vietjob.backend.candidatepool.service;

public class CandidateReviewService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidatepool/dto"
cat > "$JAVA_ROOT/candidatepool/dto/SavedCandidateRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.candidatepool.dto;

public record SavedCandidateRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidatepool/dto"
cat > "$JAVA_ROOT/candidatepool/dto/CandidateReviewRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.candidatepool.dto;

public record CandidateReviewRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/candidatepool/dto"
cat > "$JAVA_ROOT/candidatepool/dto/CandidateReviewResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.candidatepool.dto;

public record CandidateReviewResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/messaging/controller"
cat > "$JAVA_ROOT/messaging/controller/ConversationController.java" << 'JAVA_EOF'
package com.vietjob.backend.messaging.controller;

public class ConversationController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/messaging/controller"
cat > "$JAVA_ROOT/messaging/controller/MessageController.java" << 'JAVA_EOF'
package com.vietjob.backend.messaging.controller;

public class MessageController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/messaging/websocket"
cat > "$JAVA_ROOT/messaging/websocket/ChatWebSocketController.java" << 'JAVA_EOF'
package com.vietjob.backend.messaging.websocket;

public class ChatWebSocketController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/messaging/service"
cat > "$JAVA_ROOT/messaging/service/ConversationService.java" << 'JAVA_EOF'
package com.vietjob.backend.messaging.service;

public class ConversationService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/messaging/service"
cat > "$JAVA_ROOT/messaging/service/MessageService.java" << 'JAVA_EOF'
package com.vietjob.backend.messaging.service;

public class MessageService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/messaging/dto"
cat > "$JAVA_ROOT/messaging/dto/ConversationResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.messaging.dto;

public record ConversationResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/messaging/dto"
cat > "$JAVA_ROOT/messaging/dto/MessageRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.messaging.dto;

public record MessageRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/messaging/dto"
cat > "$JAVA_ROOT/messaging/dto/MessageResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.messaging.dto;

public record MessageResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/ai/service"
cat > "$JAVA_ROOT/ai/service/AIScoreService.java" << 'JAVA_EOF'
package com.vietjob.backend.ai.service;

public class AIScoreService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/ai/service"
cat > "$JAVA_ROOT/ai/service/AIRecommendationService.java" << 'JAVA_EOF'
package com.vietjob.backend.ai.service;

public class AIRecommendationService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/ai/controller"
cat > "$JAVA_ROOT/ai/controller/AIController.java" << 'JAVA_EOF'
package com.vietjob.backend.ai.controller;

public class AIController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/ai/dto"
cat > "$JAVA_ROOT/ai/dto/AIScoreResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.ai.dto;

public record AIScoreResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/ai/dto"
cat > "$JAVA_ROOT/ai/dto/AIRecommendationResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.ai.dto;

public record AIRecommendationResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/controller"
cat > "$JAVA_ROOT/payment/controller/ServicePlanController.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.controller;

public class ServicePlanController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/controller"
cat > "$JAVA_ROOT/payment/controller/PaymentController.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.controller;

public class PaymentController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/controller"
cat > "$JAVA_ROOT/payment/controller/SubscriptionController.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.controller;

public class SubscriptionController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/service"
cat > "$JAVA_ROOT/payment/service/ServicePlanService.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.service;

public class ServicePlanService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/service"
cat > "$JAVA_ROOT/payment/service/StripeService.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.service;

public class StripeService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/service"
cat > "$JAVA_ROOT/payment/service/SubscriptionService.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.service;

public class SubscriptionService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/service"
cat > "$JAVA_ROOT/payment/service/InvoiceService.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.service;

public class InvoiceService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/scheduler"
cat > "$JAVA_ROOT/payment/scheduler/SubscriptionScheduler.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.scheduler;

public class SubscriptionScheduler {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/dto"
cat > "$JAVA_ROOT/payment/dto/ServicePlanResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.dto;

public record ServicePlanResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/dto"
cat > "$JAVA_ROOT/payment/dto/CheckoutRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.dto;

public record CheckoutRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/dto"
cat > "$JAVA_ROOT/payment/dto/CheckoutResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.dto;

public record CheckoutResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/dto"
cat > "$JAVA_ROOT/payment/dto/SubscriptionResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.dto;

public record SubscriptionResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/payment/dto"
cat > "$JAVA_ROOT/payment/dto/TransactionResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.payment.dto;

public record TransactionResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/notification/controller"
cat > "$JAVA_ROOT/notification/controller/NotificationController.java" << 'JAVA_EOF'
package com.vietjob.backend.notification.controller;

public class NotificationController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/notification/service"
cat > "$JAVA_ROOT/notification/service/NotificationService.java" << 'JAVA_EOF'
package com.vietjob.backend.notification.service;

public class NotificationService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/notification/service"
cat > "$JAVA_ROOT/notification/service/EmailService.java" << 'JAVA_EOF'
package com.vietjob.backend.notification.service;

public class EmailService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/notification/listener"
cat > "$JAVA_ROOT/notification/listener/ApplicationEventListener.java" << 'JAVA_EOF'
package com.vietjob.backend.notification.listener;

public class ApplicationEventListener {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/notification/listener"
cat > "$JAVA_ROOT/notification/listener/InterviewEventListener.java" << 'JAVA_EOF'
package com.vietjob.backend.notification.listener;

public class InterviewEventListener {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/notification/dto"
cat > "$JAVA_ROOT/notification/dto/NotificationResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.notification.dto;

public record NotificationResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/notification/dto"
cat > "$JAVA_ROOT/notification/dto/UnreadCountResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.notification.dto;

public record UnreadCountResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/controller"
cat > "$JAVA_ROOT/admin/controller/AdminUserController.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.controller;

public class AdminUserController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/controller"
cat > "$JAVA_ROOT/admin/controller/AdminModerationController.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.controller;

public class AdminModerationController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/controller"
cat > "$JAVA_ROOT/admin/controller/AdminDashboardController.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.controller;

public class AdminDashboardController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/controller"
cat > "$JAVA_ROOT/admin/controller/AdminAuditLogController.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.controller;

public class AdminAuditLogController {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/service"
cat > "$JAVA_ROOT/admin/service/AdminUserService.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.service;

public class AdminUserService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/service"
cat > "$JAVA_ROOT/admin/service/ModerationService.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.service;

public class ModerationService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/service"
cat > "$JAVA_ROOT/admin/service/AdminReportService.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.service;

public class AdminReportService {
    // TODO: implement
}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/dto"
cat > "$JAVA_ROOT/admin/dto/AdminUserResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.dto;

public record AdminUserResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/dto"
cat > "$JAVA_ROOT/admin/dto/ModerationItemResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.dto;

public record ModerationItemResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/dto"
cat > "$JAVA_ROOT/admin/dto/ModerationDecisionRequest.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.dto;

public record ModerationDecisionRequest(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/dto"
cat > "$JAVA_ROOT/admin/dto/DashboardStatsResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.dto;

public record DashboardStatsResponse(
    // TODO: define fields
) {}
JAVA_EOF

mkdir -p "$JAVA_ROOT/admin/dto"
cat > "$JAVA_ROOT/admin/dto/AuditLogResponse.java" << 'JAVA_EOF'
package com.vietjob.backend.admin.dto;

public record AuditLogResponse(
    // TODO: define fields
) {}
JAVA_EOF

echo "Da tao xong 242 file .java."
echo "Kiem tra: find $JAVA_ROOT -name \"*.java\" | wc -l"