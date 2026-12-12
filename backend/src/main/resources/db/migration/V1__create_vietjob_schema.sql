-- V1: Initial SQL Server schema based on the VietJob database design.
-- Database creation is handled separately by database/create_vietjob_database.sql.
/****** Object:  Table [dbo].[AI_RECOMMENDATION]    Script Date: 13/08/2026 19:51:56 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AI_RECOMMENDATION](
	[recommendation_id] [bigint] IDENTITY(1,1) NOT NULL,
	[candidate_id] [bigint] NOT NULL,
	[job_id] [bigint] NOT NULL,
	[matching_score] [decimal](5, 2) NOT NULL,
	[reason] [nvarchar](max) NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[recommendation_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_airec] UNIQUE NONCLUSTERED
(
	[candidate_id] ASC,
	[job_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AI_SUGGESTION]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AI_SUGGESTION](
	[suggestion_id] [bigint] IDENTITY(1,1) NOT NULL,
	[cv_id] [bigint] NOT NULL,
	[section] [nvarchar](100) NOT NULL,
	[old_content] [nvarchar](max) NULL,
	[suggested_content] [nvarchar](max) NOT NULL,
	[accepted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[suggestion_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[APPLICATION]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[APPLICATION](
	[application_id] [bigint] IDENTITY(1,1) NOT NULL,
	[job_id] [bigint] NOT NULL,
	[candidate_id] [bigint] NOT NULL,
	[cv_id] [bigint] NOT NULL,
	[cover_letter] [nvarchar](max) NULL,
	[status] [nvarchar](20) NOT NULL,
	[ai_matching_score] [decimal](5, 2) NULL,
	[applied_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[application_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_application] UNIQUE NONCLUSTERED
(
	[job_id] ASC,
	[candidate_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[APPLICATION_HISTORY]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[APPLICATION_HISTORY](
	[history_id] [bigint] IDENTITY(1,1) NOT NULL,
	[application_id] [bigint] NOT NULL,
	[old_status] [nvarchar](20) NULL,
	[new_status] [nvarchar](20) NOT NULL,
	[changed_by] [bigint] NULL,
	[note] [nvarchar](max) NULL,
	[changed_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[history_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AUDIT_LOG]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AUDIT_LOG](
	[log_id] [bigint] IDENTITY(1,1) NOT NULL,
	[actor_id] [bigint] NULL,
	[action] [nvarchar](100) NOT NULL,
	[table_name] [nvarchar](100) NULL,
	[record_id] [bigint] NULL,
	[ip_address] [nvarchar](45) NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[log_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CANDIDATE_PROFILE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CANDIDATE_PROFILE](
	[candidate_id] [bigint] IDENTITY(1,1) NOT NULL,
	[user_id] [bigint] NOT NULL,
	[headline] [nvarchar](255) NULL,
	[career_objective] [nvarchar](max) NULL,
	[date_of_birth] [date] NULL,
	[gender] [nvarchar](10) NULL,
	[address] [nvarchar](max) NULL,
	[portfolio_url] [nvarchar](max) NULL,
	[github_url] [nvarchar](max) NULL,
	[linkedin_url] [nvarchar](max) NULL,
	[expected_salary] [decimal](15, 2) NULL,
	[experience_year] [int] NULL,
	[moderation_status] [nvarchar](20) NOT NULL,
	[moderation_note] [nvarchar](max) NULL,
	[moderated_by] [bigint] NULL,
	[moderated_at] [datetime2](7) NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[candidate_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_candidate_user] UNIQUE NONCLUSTERED
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CANDIDATE_REVIEW]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CANDIDATE_REVIEW](
	[review_id] [bigint] IDENTITY(1,1) NOT NULL,
	[application_id] [bigint] NOT NULL,
	[candidate_id] [bigint] NOT NULL,
	[reviewed_by] [bigint] NOT NULL,
	[rating] [tinyint] NOT NULL,
	[comment] [nvarchar](max) NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[review_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_review_application] UNIQUE NONCLUSTERED
(
	[application_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CERTIFICATE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CERTIFICATE](
	[certificate_id] [bigint] IDENTITY(1,1) NOT NULL,
	[cv_id] [bigint] NOT NULL,
	[certificate_name] [nvarchar](255) NOT NULL,
	[organization] [nvarchar](255) NULL,
	[issue_date] [date] NULL,
	[expire_date] [date] NULL,
	[credential_url] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED
(
	[certificate_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[COMPANY_BENEFIT]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[COMPANY_BENEFIT](
	[benefit_id] [bigint] IDENTITY(1,1) NOT NULL,
	[company_id] [bigint] NOT NULL,
	[benefit_name] [nvarchar](255) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[benefit_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[COMPANY_IMAGE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[COMPANY_IMAGE](
	[image_id] [bigint] IDENTITY(1,1) NOT NULL,
	[company_id] [bigint] NOT NULL,
	[image_url] [nvarchar](max) NOT NULL,
	[caption] [nvarchar](255) NULL,
	[uploaded_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[image_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[COMPANY_PROFILE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[COMPANY_PROFILE](
	[company_id] [bigint] IDENTITY(1,1) NOT NULL,
	[user_id] [bigint] NOT NULL,
	[company_name] [nvarchar](300) NOT NULL,
	[logo_url] [nvarchar](max) NULL,
	[banner_url] [nvarchar](max) NULL,
	[website] [nvarchar](500) NULL,
	[industry] [nvarchar](150) NULL,
	[company_size] [nvarchar](10) NULL,
	[address] [nvarchar](max) NULL,
	[city] [nvarchar](100) NULL,
	[country] [nvarchar](100) NULL,
	[description] [nvarchar](max) NULL,
	[tax_code] [nvarchar](50) NULL,
	[verified] [bit] NOT NULL,
	[moderation_status] [nvarchar](20) NOT NULL,
	[moderation_note] [nvarchar](max) NULL,
	[moderated_by] [bigint] NULL,
	[moderated_at] [datetime2](7) NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[company_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_company_user] UNIQUE NONCLUSTERED
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CONVERSATION]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CONVERSATION](
	[conversation_id] [bigint] IDENTITY(1,1) NOT NULL,
	[company_id] [bigint] NOT NULL,
	[candidate_id] [bigint] NOT NULL,
	[application_id] [bigint] NULL,
	[last_message_at] [datetime2](7) NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[conversation_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_conversation_pair] UNIQUE NONCLUSTERED
(
	[company_id] ASC,
	[candidate_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CV]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CV](
	[cv_id] [bigint] IDENTITY(1,1) NOT NULL,
	[candidate_id] [bigint] NOT NULL,
	[template_id] [int] NULL,
	[title] [nvarchar](255) NOT NULL,
	[summary] [nvarchar](max) NULL,
	[is_public] [bit] NOT NULL,
	[public_slug] [nvarchar](100) NULL,
	[status] [nvarchar](20) NOT NULL,
	[ai_score] [decimal](5, 2) NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[cv_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_cv_public_slug] UNIQUE NONCLUSTERED
(
	[public_slug] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CV_FILE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CV_FILE](
	[file_id] [bigint] IDENTITY(1,1) NOT NULL,
	[cv_id] [bigint] NOT NULL,
	[file_name] [nvarchar](255) NOT NULL,
	[file_url] [nvarchar](max) NOT NULL,
	[file_type] [nvarchar](10) NULL,
	[uploaded_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[file_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CV_LANGUAGE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CV_LANGUAGE](
	[cv_language_id] [bigint] IDENTITY(1,1) NOT NULL,
	[cv_id] [bigint] NOT NULL,
	[language_id] [int] NOT NULL,
	[level] [nvarchar](20) NULL,
PRIMARY KEY CLUSTERED
(
	[cv_language_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_cvlanguage] UNIQUE NONCLUSTERED
(
	[cv_id] ASC,
	[language_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CV_SKILL]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CV_SKILL](
	[cv_skill_id] [bigint] IDENTITY(1,1) NOT NULL,
	[cv_id] [bigint] NOT NULL,
	[skill_id] [int] NOT NULL,
	[level] [nvarchar](20) NULL,
	[years_of_experience] [decimal](3, 1) NULL,
PRIMARY KEY CLUSTERED
(
	[cv_skill_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_cvskill] UNIQUE NONCLUSTERED
(
	[cv_id] ASC,
	[skill_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[CV_TEMPLATE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CV_TEMPLATE](
	[template_id] [int] IDENTITY(1,1) NOT NULL,
	[name] [nvarchar](150) NOT NULL,
	[thumbnail_url] [nvarchar](max) NULL,
	[html_structure] [nvarchar](max) NOT NULL,
	[category] [nvarchar](100) NULL,
	[is_premium] [bit] NOT NULL,
	[sort_order] [int] NULL,
PRIMARY KEY CLUSTERED
(
	[template_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[EDUCATION]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EDUCATION](
	[education_id] [bigint] IDENTITY(1,1) NOT NULL,
	[cv_id] [bigint] NOT NULL,
	[school_name] [nvarchar](255) NOT NULL,
	[major] [nvarchar](150) NULL,
	[degree] [nvarchar](100) NULL,
	[gpa] [decimal](3, 2) NULL,
	[start_date] [date] NULL,
	[end_date] [date] NULL,
	[description] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED
(
	[education_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[EXPERIENCE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EXPERIENCE](
	[experience_id] [bigint] IDENTITY(1,1) NOT NULL,
	[cv_id] [bigint] NOT NULL,
	[company_name] [nvarchar](255) NOT NULL,
	[position] [nvarchar](150) NULL,
	[employment_type] [nvarchar](20) NULL,
	[start_date] [date] NULL,
	[end_date] [date] NULL,
	[description] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED
(
	[experience_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[INTERVIEW_SCHEDULE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[INTERVIEW_SCHEDULE](
	[interview_id] [bigint] IDENTITY(1,1) NOT NULL,
	[application_id] [bigint] NOT NULL,
	[interview_type] [nvarchar](10) NOT NULL,
	[scheduled_at] [datetime2](7) NOT NULL,
	[duration_min] [int] NULL,
	[location] [nvarchar](500) NULL,
	[meeting_url] [nvarchar](max) NULL,
	[note] [nvarchar](max) NULL,
	[status] [nvarchar](20) NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[interview_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[JOB_CATEGORY]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[JOB_CATEGORY](
	[category_id] [int] IDENTITY(1,1) NOT NULL,
	[category_name] [nvarchar](150) NOT NULL,
	[description] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED
(
	[category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_category_name] UNIQUE NONCLUSTERED
(
	[category_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[JOB_POST]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[JOB_POST](
	[job_id] [bigint] IDENTITY(1,1) NOT NULL,
	[company_id] [bigint] NOT NULL,
	[category_id] [int] NULL,
	[title] [nvarchar](300) NOT NULL,
	[description] [nvarchar](max) NOT NULL,
	[requirement] [nvarchar](max) NULL,
	[benefit] [nvarchar](max) NULL,
	[salary_min] [decimal](15, 2) NULL,
	[salary_max] [decimal](15, 2) NULL,
	[currency] [nvarchar](10) NOT NULL,
	[location] [nvarchar](300) NULL,
	[work_type] [nvarchar](20) NULL,
	[experience_required] [nvarchar](100) NULL,
	[education_required] [nvarchar](150) NULL,
	[vacancy] [int] NOT NULL,
	[deadline] [date] NULL,
	[status] [nvarchar](20) NOT NULL,
	[moderation_status] [nvarchar](20) NOT NULL,
	[moderation_note] [nvarchar](max) NULL,
	[moderated_by] [bigint] NULL,
	[moderated_at] [datetime2](7) NULL,
	[view_count] [int] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[job_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[JOB_SKILL]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[JOB_SKILL](
	[job_skill_id] [bigint] IDENTITY(1,1) NOT NULL,
	[job_id] [bigint] NOT NULL,
	[skill_id] [int] NOT NULL,
	[required_level] [nvarchar](20) NULL,
PRIMARY KEY CLUSTERED
(
	[job_skill_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_jobskill] UNIQUE NONCLUSTERED
(
	[job_id] ASC,
	[skill_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[JOB_TAG]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[JOB_TAG](
	[tag_id] [int] IDENTITY(1,1) NOT NULL,
	[tag_name] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_tag_name] UNIQUE NONCLUSTERED
(
	[tag_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[JOB_TAG_MAPPING]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[JOB_TAG_MAPPING](
	[mapping_id] [bigint] IDENTITY(1,1) NOT NULL,
	[job_id] [bigint] NOT NULL,
	[tag_id] [int] NOT NULL,
PRIMARY KEY CLUSTERED
(
	[mapping_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_jobtagmap] UNIQUE NONCLUSTERED
(
	[job_id] ASC,
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LANGUAGE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LANGUAGE](
	[language_id] [int] IDENTITY(1,1) NOT NULL,
	[language_name] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[language_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_language_name] UNIQUE NONCLUSTERED
(
	[language_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[MESSAGE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MESSAGE](
	[message_id] [bigint] IDENTITY(1,1) NOT NULL,
	[conversation_id] [bigint] NOT NULL,
	[sender_id] [bigint] NOT NULL,
	[content] [nvarchar](max) NOT NULL,
	[is_read] [bit] NOT NULL,
	[sent_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[message_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[NOTIFICATION]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[NOTIFICATION](
	[notification_id] [bigint] IDENTITY(1,1) NOT NULL,
	[user_id] [bigint] NOT NULL,
	[type] [nvarchar](20) NOT NULL,
	[title] [nvarchar](300) NOT NULL,
	[content] [nvarchar](max) NOT NULL,
	[is_read] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[notification_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OAUTH_ACCOUNT]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OAUTH_ACCOUNT](
	[oauth_id] [bigint] IDENTITY(1,1) NOT NULL,
	[user_id] [bigint] NOT NULL,
	[provider] [nvarchar](20) NOT NULL,
	[provider_user_id] [nvarchar](255) NOT NULL,
	[access_token] [nvarchar](max) NULL,
	[refresh_token] [nvarchar](max) NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[oauth_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_oauth_provider_account] UNIQUE NONCLUSTERED
(
	[provider] ASC,
	[provider_user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OTP_VERIFICATION]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OTP_VERIFICATION](
	[otp_id] [bigint] IDENTITY(1,1) NOT NULL,
	[user_id] [bigint] NOT NULL,
	[otp_code] [nvarchar](10) NOT NULL,
	[otp_type] [nvarchar](30) NOT NULL,
	[expired_at] [datetime2](7) NOT NULL,
	[used] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[otp_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PASSWORD_RESET_TOKEN]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PASSWORD_RESET_TOKEN](
	[reset_token_id] [bigint] IDENTITY(1,1) NOT NULL,
	[user_id] [bigint] NOT NULL,
	[token] [nvarchar](255) NOT NULL,
	[expired_at] [datetime2](7) NOT NULL,
	[used] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[reset_token_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_prt_token] UNIQUE NONCLUSTERED
(
	[token] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PROJECT]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PROJECT](
	[project_id] [bigint] IDENTITY(1,1) NOT NULL,
	[cv_id] [bigint] NOT NULL,
	[project_name] [nvarchar](255) NOT NULL,
	[description] [nvarchar](max) NULL,
	[technology] [nvarchar](255) NULL,
	[github_url] [nvarchar](max) NULL,
	[demo_url] [nvarchar](max) NULL,
	[start_date] [date] NULL,
	[end_date] [date] NULL,
PRIMARY KEY CLUSTERED
(
	[project_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SAVED_CANDIDATE]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SAVED_CANDIDATE](
	[saved_candidate_id] [bigint] IDENTITY(1,1) NOT NULL,
	[company_id] [bigint] NOT NULL,
	[candidate_id] [bigint] NOT NULL,
	[note] [nvarchar](500) NULL,
	[saved_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[saved_candidate_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_savedcandidate] UNIQUE NONCLUSTERED
(
	[company_id] ASC,
	[candidate_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SAVED_JOB]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SAVED_JOB](
	[saved_id] [bigint] IDENTITY(1,1) NOT NULL,
	[candidate_id] [bigint] NOT NULL,
	[job_id] [bigint] NOT NULL,
	[saved_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[saved_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_savedjob] UNIQUE NONCLUSTERED
(
	[candidate_id] ASC,
	[job_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SERVICE_PLAN]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SERVICE_PLAN](
	[plan_id] [int] IDENTITY(1,1) NOT NULL,
	[plan_name] [nvarchar](100) NOT NULL,
	[plan_type] [nvarchar](20) NOT NULL,
	[price] [decimal](15, 2) NOT NULL,
	[duration_days] [int] NOT NULL,
	[max_job_posts] [int] NOT NULL,
	[ai_matching] [bit] NOT NULL,
	[featured_job] [bit] NOT NULL,
	[description] [nvarchar](max) NULL,
	[is_active] [bit] NOT NULL,
PRIMARY KEY CLUSTERED
(
	[plan_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SKILL]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SKILL](
	[skill_id] [int] IDENTITY(1,1) NOT NULL,
	[skill_name] [nvarchar](150) NOT NULL,
	[description] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED
(
	[skill_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_skill_name] UNIQUE NONCLUSTERED
(
	[skill_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SUBSCRIPTION]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SUBSCRIPTION](
	[subscription_id] [bigint] IDENTITY(1,1) NOT NULL,
	[company_id] [bigint] NOT NULL,
	[plan_id] [int] NOT NULL,
	[start_date] [date] NOT NULL,
	[end_date] [date] NOT NULL,
	[remaining_posts] [int] NULL,
	[status] [nvarchar](20) NOT NULL,
	[auto_renew] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[subscription_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TRANSACTION]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TRANSACTION](
	[transaction_id] [bigint] IDENTITY(1,1) NOT NULL,
	[subscription_id] [bigint] NOT NULL,
	[amount] [decimal](15, 2) NOT NULL,
	[currency] [nvarchar](10) NOT NULL,
	[payment_method] [nvarchar](20) NULL,
	[transaction_code] [nvarchar](200) NULL,
	[status] [nvarchar](20) NOT NULL,
	[paid_at] [datetime2](7) NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[transaction_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_transaction_code] UNIQUE NONCLUSTERED
(
	[transaction_code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[USER]    Script Date: 13/08/2026 19:51:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[USER](
	[user_id] [bigint] IDENTITY(1,1) NOT NULL,
	[email] [nvarchar](255) NOT NULL,
	[password_hash] [nvarchar](512) NULL,
	[full_name] [nvarchar](200) NOT NULL,
	[phone] [nvarchar](20) NULL,
	[avatar_url] [nvarchar](max) NULL,
	[role] [nvarchar](20) NOT NULL,
	[status] [nvarchar](20) NOT NULL,
	[email_verified] [bit] NOT NULL,
	[two_fa_enabled] [bit] NOT NULL,
	[two_fa_secret] [nvarchar](100) NULL,
	[last_login_at] [datetime2](7) NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [uq_user_email] UNIQUE NONCLUSTERED
(
	[email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [idx_application_candidate]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_application_candidate] ON [dbo].[APPLICATION]
(
	[candidate_id] ASC,
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [idx_application_job]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_application_job] ON [dbo].[APPLICATION]
(
	[job_id] ASC,
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_apphistory_timeline]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_apphistory_timeline] ON [dbo].[APPLICATION_HISTORY]
(
	[application_id] ASC,
	[changed_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_auditlog_actor_time]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_auditlog_actor_time] ON [dbo].[AUDIT_LOG]
(
	[actor_id] ASC,
	[created_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [idx_candidate_moderation]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_candidate_moderation] ON [dbo].[CANDIDATE_PROFILE]
(
	[moderation_status] ASC,
	[created_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [idx_company_moderation]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_company_moderation] ON [dbo].[COMPANY_PROFILE]
(
	[moderation_status] ASC,
	[created_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_conversation_candidate]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_conversation_candidate] ON [dbo].[CONVERSATION]
(
	[candidate_id] ASC,
	[last_message_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_conversation_company]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_conversation_company] ON [dbo].[CONVERSATION]
(
	[company_id] ASC,
	[last_message_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [idx_cv_candidate_status]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_cv_candidate_status] ON [dbo].[CV]
(
	[candidate_id] ASC,
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [idx_jobpost_company_status]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_jobpost_company_status] ON [dbo].[JOB_POST]
(
	[company_id] ASC,
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [idx_jobpost_moderation]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_jobpost_moderation] ON [dbo].[JOB_POST]
(
	[moderation_status] ASC,
	[created_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [idx_jobpost_search]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_jobpost_search] ON [dbo].[JOB_POST]
(
	[status] ASC,
	[deadline] ASC,
	[category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_message_conversation]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_message_conversation] ON [dbo].[MESSAGE]
(
	[conversation_id] ASC,
	[sent_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_message_unread]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_message_unread] ON [dbo].[MESSAGE]
(
	[conversation_id] ASC,
	[is_read] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [idx_notification_unread]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_notification_unread] ON [dbo].[NOTIFICATION]
(
	[user_id] ASC,
	[is_read] ASC,
	[created_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [idx_subscription_active]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_subscription_active] ON [dbo].[SUBSCRIPTION]
(
	[company_id] ASC,
	[status] ASC,
	[end_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [idx_user_role_status]    Script Date: 13/08/2026 19:51:57 ******/
CREATE NONCLUSTERED INDEX [idx_user_role_status] ON [dbo].[USER]
(
	[role] ASC,
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[AI_RECOMMENDATION] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[AI_SUGGESTION] ADD  DEFAULT ((0)) FOR [accepted]
GO
ALTER TABLE [dbo].[AI_SUGGESTION] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[APPLICATION] ADD  DEFAULT ('submitted') FOR [status]
GO
ALTER TABLE [dbo].[APPLICATION] ADD  DEFAULT (sysdatetime()) FOR [applied_at]
GO
ALTER TABLE [dbo].[APPLICATION] ADD  DEFAULT (sysdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[APPLICATION_HISTORY] ADD  DEFAULT (sysdatetime()) FOR [changed_at]
GO
ALTER TABLE [dbo].[AUDIT_LOG] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE] ADD  DEFAULT ('approved') FOR [moderation_status]
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE] ADD  DEFAULT (sysdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[CANDIDATE_REVIEW] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[COMPANY_IMAGE] ADD  DEFAULT (sysdatetime()) FOR [uploaded_at]
GO
ALTER TABLE [dbo].[COMPANY_PROFILE] ADD  DEFAULT ((0)) FOR [verified]
GO
ALTER TABLE [dbo].[COMPANY_PROFILE] ADD  DEFAULT ('pending') FOR [moderation_status]
GO
ALTER TABLE [dbo].[COMPANY_PROFILE] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[COMPANY_PROFILE] ADD  DEFAULT (sysdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[CONVERSATION] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[CV] ADD  DEFAULT ((0)) FOR [is_public]
GO
ALTER TABLE [dbo].[CV] ADD  DEFAULT ('draft') FOR [status]
GO
ALTER TABLE [dbo].[CV] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[CV] ADD  DEFAULT (sysdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[CV_FILE] ADD  DEFAULT (sysdatetime()) FOR [uploaded_at]
GO
ALTER TABLE [dbo].[CV_TEMPLATE] ADD  DEFAULT ((0)) FOR [is_premium]
GO
ALTER TABLE [dbo].[INTERVIEW_SCHEDULE] ADD  DEFAULT ('pending') FOR [status]
GO
ALTER TABLE [dbo].[INTERVIEW_SCHEDULE] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[JOB_POST] ADD  DEFAULT ('VND') FOR [currency]
GO
ALTER TABLE [dbo].[JOB_POST] ADD  DEFAULT ((1)) FOR [vacancy]
GO
ALTER TABLE [dbo].[JOB_POST] ADD  DEFAULT ('draft') FOR [status]
GO
ALTER TABLE [dbo].[JOB_POST] ADD  DEFAULT ('pending') FOR [moderation_status]
GO
ALTER TABLE [dbo].[JOB_POST] ADD  DEFAULT ((0)) FOR [view_count]
GO
ALTER TABLE [dbo].[JOB_POST] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[JOB_POST] ADD  DEFAULT (sysdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[MESSAGE] ADD  DEFAULT ((0)) FOR [is_read]
GO
ALTER TABLE [dbo].[MESSAGE] ADD  DEFAULT (sysdatetime()) FOR [sent_at]
GO
ALTER TABLE [dbo].[NOTIFICATION] ADD  DEFAULT ((0)) FOR [is_read]
GO
ALTER TABLE [dbo].[NOTIFICATION] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[OAUTH_ACCOUNT] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[OTP_VERIFICATION] ADD  DEFAULT ((0)) FOR [used]
GO
ALTER TABLE [dbo].[OTP_VERIFICATION] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[PASSWORD_RESET_TOKEN] ADD  DEFAULT ((0)) FOR [used]
GO
ALTER TABLE [dbo].[PASSWORD_RESET_TOKEN] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[SAVED_CANDIDATE] ADD  DEFAULT (sysdatetime()) FOR [saved_at]
GO
ALTER TABLE [dbo].[SAVED_JOB] ADD  DEFAULT (sysdatetime()) FOR [saved_at]
GO
ALTER TABLE [dbo].[SERVICE_PLAN] ADD  DEFAULT ((0)) FOR [ai_matching]
GO
ALTER TABLE [dbo].[SERVICE_PLAN] ADD  DEFAULT ((0)) FOR [featured_job]
GO
ALTER TABLE [dbo].[SERVICE_PLAN] ADD  DEFAULT ((1)) FOR [is_active]
GO
ALTER TABLE [dbo].[SUBSCRIPTION] ADD  DEFAULT ('active') FOR [status]
GO
ALTER TABLE [dbo].[SUBSCRIPTION] ADD  DEFAULT ((0)) FOR [auto_renew]
GO
ALTER TABLE [dbo].[SUBSCRIPTION] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[TRANSACTION] ADD  DEFAULT ('VND') FOR [currency]
GO
ALTER TABLE [dbo].[TRANSACTION] ADD  DEFAULT ('pending') FOR [status]
GO
ALTER TABLE [dbo].[TRANSACTION] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[USER] ADD  DEFAULT ('unverified') FOR [status]
GO
ALTER TABLE [dbo].[USER] ADD  DEFAULT ((0)) FOR [email_verified]
GO
ALTER TABLE [dbo].[USER] ADD  DEFAULT ((0)) FOR [two_fa_enabled]
GO
ALTER TABLE [dbo].[USER] ADD  DEFAULT (sysdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[USER] ADD  DEFAULT (sysdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[AI_RECOMMENDATION]  WITH CHECK ADD  CONSTRAINT [fk_airec_candidate] FOREIGN KEY([candidate_id])
REFERENCES [dbo].[CANDIDATE_PROFILE] ([candidate_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AI_RECOMMENDATION] CHECK CONSTRAINT [fk_airec_candidate]
GO
ALTER TABLE [dbo].[AI_RECOMMENDATION]  WITH CHECK ADD  CONSTRAINT [fk_airec_job] FOREIGN KEY([job_id])
REFERENCES [dbo].[JOB_POST] ([job_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AI_RECOMMENDATION] CHECK CONSTRAINT [fk_airec_job]
GO
ALTER TABLE [dbo].[AI_SUGGESTION]  WITH CHECK ADD  CONSTRAINT [fk_aisugg_cv] FOREIGN KEY([cv_id])
REFERENCES [dbo].[CV] ([cv_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[AI_SUGGESTION] CHECK CONSTRAINT [fk_aisugg_cv]
GO
ALTER TABLE [dbo].[APPLICATION]  WITH CHECK ADD  CONSTRAINT [fk_application_candidate] FOREIGN KEY([candidate_id])
REFERENCES [dbo].[CANDIDATE_PROFILE] ([candidate_id])
GO
ALTER TABLE [dbo].[APPLICATION] CHECK CONSTRAINT [fk_application_candidate]
GO
ALTER TABLE [dbo].[APPLICATION]  WITH CHECK ADD  CONSTRAINT [fk_application_cv] FOREIGN KEY([cv_id])
REFERENCES [dbo].[CV] ([cv_id])
GO
ALTER TABLE [dbo].[APPLICATION] CHECK CONSTRAINT [fk_application_cv]
GO
ALTER TABLE [dbo].[APPLICATION]  WITH CHECK ADD  CONSTRAINT [fk_application_job] FOREIGN KEY([job_id])
REFERENCES [dbo].[JOB_POST] ([job_id])
GO
ALTER TABLE [dbo].[APPLICATION] CHECK CONSTRAINT [fk_application_job]
GO
ALTER TABLE [dbo].[APPLICATION_HISTORY]  WITH CHECK ADD  CONSTRAINT [fk_apphistory_application] FOREIGN KEY([application_id])
REFERENCES [dbo].[APPLICATION] ([application_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[APPLICATION_HISTORY] CHECK CONSTRAINT [fk_apphistory_application]
GO
ALTER TABLE [dbo].[APPLICATION_HISTORY]  WITH CHECK ADD  CONSTRAINT [fk_apphistory_user] FOREIGN KEY([changed_by])
REFERENCES [dbo].[USER] ([user_id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[APPLICATION_HISTORY] CHECK CONSTRAINT [fk_apphistory_user]
GO
ALTER TABLE [dbo].[AUDIT_LOG]  WITH CHECK ADD  CONSTRAINT [fk_auditlog_actor] FOREIGN KEY([actor_id])
REFERENCES [dbo].[USER] ([user_id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[AUDIT_LOG] CHECK CONSTRAINT [fk_auditlog_actor]
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE]  WITH CHECK ADD  CONSTRAINT [fk_candidate_moderator] FOREIGN KEY([moderated_by])
REFERENCES [dbo].[USER] ([user_id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE] CHECK CONSTRAINT [fk_candidate_moderator]
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE]  WITH CHECK ADD  CONSTRAINT [fk_candidate_user] FOREIGN KEY([user_id])
REFERENCES [dbo].[USER] ([user_id])
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE] CHECK CONSTRAINT [fk_candidate_user]
GO
ALTER TABLE [dbo].[CANDIDATE_REVIEW]  WITH CHECK ADD  CONSTRAINT [fk_review_application] FOREIGN KEY([application_id])
REFERENCES [dbo].[APPLICATION] ([application_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CANDIDATE_REVIEW] CHECK CONSTRAINT [fk_review_application]
GO
ALTER TABLE [dbo].[CANDIDATE_REVIEW]  WITH CHECK ADD  CONSTRAINT [fk_review_candidate] FOREIGN KEY([candidate_id])
REFERENCES [dbo].[CANDIDATE_PROFILE] ([candidate_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CANDIDATE_REVIEW] CHECK CONSTRAINT [fk_review_candidate]
GO
ALTER TABLE [dbo].[CANDIDATE_REVIEW]  WITH CHECK ADD  CONSTRAINT [fk_review_reviewer] FOREIGN KEY([reviewed_by])
REFERENCES [dbo].[USER] ([user_id])
GO
ALTER TABLE [dbo].[CANDIDATE_REVIEW] CHECK CONSTRAINT [fk_review_reviewer]
GO
ALTER TABLE [dbo].[CERTIFICATE]  WITH CHECK ADD  CONSTRAINT [fk_certificate_cv] FOREIGN KEY([cv_id])
REFERENCES [dbo].[CV] ([cv_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CERTIFICATE] CHECK CONSTRAINT [fk_certificate_cv]
GO
ALTER TABLE [dbo].[COMPANY_BENEFIT]  WITH CHECK ADD  CONSTRAINT [fk_companybenefit_company] FOREIGN KEY([company_id])
REFERENCES [dbo].[COMPANY_PROFILE] ([company_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[COMPANY_BENEFIT] CHECK CONSTRAINT [fk_companybenefit_company]
GO
ALTER TABLE [dbo].[COMPANY_IMAGE]  WITH CHECK ADD  CONSTRAINT [fk_companyimage_company] FOREIGN KEY([company_id])
REFERENCES [dbo].[COMPANY_PROFILE] ([company_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[COMPANY_IMAGE] CHECK CONSTRAINT [fk_companyimage_company]
GO
ALTER TABLE [dbo].[COMPANY_PROFILE]  WITH CHECK ADD  CONSTRAINT [fk_company_moderator] FOREIGN KEY([moderated_by])
REFERENCES [dbo].[USER] ([user_id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[COMPANY_PROFILE] CHECK CONSTRAINT [fk_company_moderator]
GO
ALTER TABLE [dbo].[COMPANY_PROFILE]  WITH CHECK ADD  CONSTRAINT [fk_company_user] FOREIGN KEY([user_id])
REFERENCES [dbo].[USER] ([user_id])
GO
ALTER TABLE [dbo].[COMPANY_PROFILE] CHECK CONSTRAINT [fk_company_user]
GO
ALTER TABLE [dbo].[CONVERSATION]  WITH CHECK ADD  CONSTRAINT [fk_conversation_application] FOREIGN KEY([application_id])
REFERENCES [dbo].[APPLICATION] ([application_id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[CONVERSATION] CHECK CONSTRAINT [fk_conversation_application]
GO
ALTER TABLE [dbo].[CONVERSATION]  WITH CHECK ADD  CONSTRAINT [fk_conversation_candidate] FOREIGN KEY([candidate_id])
REFERENCES [dbo].[CANDIDATE_PROFILE] ([candidate_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CONVERSATION] CHECK CONSTRAINT [fk_conversation_candidate]
GO
ALTER TABLE [dbo].[CONVERSATION]  WITH CHECK ADD  CONSTRAINT [fk_conversation_company] FOREIGN KEY([company_id])
REFERENCES [dbo].[COMPANY_PROFILE] ([company_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CONVERSATION] CHECK CONSTRAINT [fk_conversation_company]
GO
ALTER TABLE [dbo].[CV]  WITH CHECK ADD  CONSTRAINT [fk_cv_candidate] FOREIGN KEY([candidate_id])
REFERENCES [dbo].[CANDIDATE_PROFILE] ([candidate_id])
GO
ALTER TABLE [dbo].[CV] CHECK CONSTRAINT [fk_cv_candidate]
GO
ALTER TABLE [dbo].[CV]  WITH CHECK ADD  CONSTRAINT [fk_cv_template] FOREIGN KEY([template_id])
REFERENCES [dbo].[CV_TEMPLATE] ([template_id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[CV] CHECK CONSTRAINT [fk_cv_template]
GO
ALTER TABLE [dbo].[CV_FILE]  WITH CHECK ADD  CONSTRAINT [fk_cvfile_cv] FOREIGN KEY([cv_id])
REFERENCES [dbo].[CV] ([cv_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CV_FILE] CHECK CONSTRAINT [fk_cvfile_cv]
GO
ALTER TABLE [dbo].[CV_LANGUAGE]  WITH CHECK ADD  CONSTRAINT [fk_cvlang_cv] FOREIGN KEY([cv_id])
REFERENCES [dbo].[CV] ([cv_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CV_LANGUAGE] CHECK CONSTRAINT [fk_cvlang_cv]
GO
ALTER TABLE [dbo].[CV_LANGUAGE]  WITH CHECK ADD  CONSTRAINT [fk_cvlang_language] FOREIGN KEY([language_id])
REFERENCES [dbo].[LANGUAGE] ([language_id])
GO
ALTER TABLE [dbo].[CV_LANGUAGE] CHECK CONSTRAINT [fk_cvlang_language]
GO
ALTER TABLE [dbo].[CV_SKILL]  WITH CHECK ADD  CONSTRAINT [fk_cvskill_cv] FOREIGN KEY([cv_id])
REFERENCES [dbo].[CV] ([cv_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CV_SKILL] CHECK CONSTRAINT [fk_cvskill_cv]
GO
ALTER TABLE [dbo].[CV_SKILL]  WITH CHECK ADD  CONSTRAINT [fk_cvskill_skill] FOREIGN KEY([skill_id])
REFERENCES [dbo].[SKILL] ([skill_id])
GO
ALTER TABLE [dbo].[CV_SKILL] CHECK CONSTRAINT [fk_cvskill_skill]
GO
ALTER TABLE [dbo].[EDUCATION]  WITH CHECK ADD  CONSTRAINT [fk_education_cv] FOREIGN KEY([cv_id])
REFERENCES [dbo].[CV] ([cv_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[EDUCATION] CHECK CONSTRAINT [fk_education_cv]
GO
ALTER TABLE [dbo].[EXPERIENCE]  WITH CHECK ADD  CONSTRAINT [fk_experience_cv] FOREIGN KEY([cv_id])
REFERENCES [dbo].[CV] ([cv_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[EXPERIENCE] CHECK CONSTRAINT [fk_experience_cv]
GO
ALTER TABLE [dbo].[INTERVIEW_SCHEDULE]  WITH CHECK ADD  CONSTRAINT [fk_interview_application] FOREIGN KEY([application_id])
REFERENCES [dbo].[APPLICATION] ([application_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[INTERVIEW_SCHEDULE] CHECK CONSTRAINT [fk_interview_application]
GO
ALTER TABLE [dbo].[JOB_POST]  WITH CHECK ADD  CONSTRAINT [fk_jobpost_category] FOREIGN KEY([category_id])
REFERENCES [dbo].[JOB_CATEGORY] ([category_id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[JOB_POST] CHECK CONSTRAINT [fk_jobpost_category]
GO
ALTER TABLE [dbo].[JOB_POST]  WITH CHECK ADD  CONSTRAINT [fk_jobpost_company] FOREIGN KEY([company_id])
REFERENCES [dbo].[COMPANY_PROFILE] ([company_id])
GO
ALTER TABLE [dbo].[JOB_POST] CHECK CONSTRAINT [fk_jobpost_company]
GO
ALTER TABLE [dbo].[JOB_POST]  WITH CHECK ADD  CONSTRAINT [fk_jobpost_moderator] FOREIGN KEY([moderated_by])
REFERENCES [dbo].[USER] ([user_id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[JOB_POST] CHECK CONSTRAINT [fk_jobpost_moderator]
GO
ALTER TABLE [dbo].[JOB_SKILL]  WITH CHECK ADD  CONSTRAINT [fk_jobskill_job] FOREIGN KEY([job_id])
REFERENCES [dbo].[JOB_POST] ([job_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[JOB_SKILL] CHECK CONSTRAINT [fk_jobskill_job]
GO
ALTER TABLE [dbo].[JOB_SKILL]  WITH CHECK ADD  CONSTRAINT [fk_jobskill_skill] FOREIGN KEY([skill_id])
REFERENCES [dbo].[SKILL] ([skill_id])
GO
ALTER TABLE [dbo].[JOB_SKILL] CHECK CONSTRAINT [fk_jobskill_skill]
GO
ALTER TABLE [dbo].[JOB_TAG_MAPPING]  WITH CHECK ADD  CONSTRAINT [fk_jobtagmap_job] FOREIGN KEY([job_id])
REFERENCES [dbo].[JOB_POST] ([job_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[JOB_TAG_MAPPING] CHECK CONSTRAINT [fk_jobtagmap_job]
GO
ALTER TABLE [dbo].[JOB_TAG_MAPPING]  WITH CHECK ADD  CONSTRAINT [fk_jobtagmap_tag] FOREIGN KEY([tag_id])
REFERENCES [dbo].[JOB_TAG] ([tag_id])
GO
ALTER TABLE [dbo].[JOB_TAG_MAPPING] CHECK CONSTRAINT [fk_jobtagmap_tag]
GO
ALTER TABLE [dbo].[MESSAGE]  WITH CHECK ADD  CONSTRAINT [fk_message_conversation] FOREIGN KEY([conversation_id])
REFERENCES [dbo].[CONVERSATION] ([conversation_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[MESSAGE] CHECK CONSTRAINT [fk_message_conversation]
GO
ALTER TABLE [dbo].[MESSAGE]  WITH CHECK ADD  CONSTRAINT [fk_message_sender] FOREIGN KEY([sender_id])
REFERENCES [dbo].[USER] ([user_id])
GO
ALTER TABLE [dbo].[MESSAGE] CHECK CONSTRAINT [fk_message_sender]
GO
ALTER TABLE [dbo].[NOTIFICATION]  WITH CHECK ADD  CONSTRAINT [fk_notification_user] FOREIGN KEY([user_id])
REFERENCES [dbo].[USER] ([user_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[NOTIFICATION] CHECK CONSTRAINT [fk_notification_user]
GO
ALTER TABLE [dbo].[OAUTH_ACCOUNT]  WITH CHECK ADD  CONSTRAINT [fk_oauth_user] FOREIGN KEY([user_id])
REFERENCES [dbo].[USER] ([user_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[OAUTH_ACCOUNT] CHECK CONSTRAINT [fk_oauth_user]
GO
ALTER TABLE [dbo].[OTP_VERIFICATION]  WITH CHECK ADD  CONSTRAINT [fk_otp_user] FOREIGN KEY([user_id])
REFERENCES [dbo].[USER] ([user_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[OTP_VERIFICATION] CHECK CONSTRAINT [fk_otp_user]
GO
ALTER TABLE [dbo].[PASSWORD_RESET_TOKEN]  WITH CHECK ADD  CONSTRAINT [fk_prt_user] FOREIGN KEY([user_id])
REFERENCES [dbo].[USER] ([user_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[PASSWORD_RESET_TOKEN] CHECK CONSTRAINT [fk_prt_user]
GO
ALTER TABLE [dbo].[PROJECT]  WITH CHECK ADD  CONSTRAINT [fk_project_cv] FOREIGN KEY([cv_id])
REFERENCES [dbo].[CV] ([cv_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[PROJECT] CHECK CONSTRAINT [fk_project_cv]
GO
ALTER TABLE [dbo].[SAVED_CANDIDATE]  WITH CHECK ADD  CONSTRAINT [fk_savedcand_candidate] FOREIGN KEY([candidate_id])
REFERENCES [dbo].[CANDIDATE_PROFILE] ([candidate_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[SAVED_CANDIDATE] CHECK CONSTRAINT [fk_savedcand_candidate]
GO
ALTER TABLE [dbo].[SAVED_CANDIDATE]  WITH CHECK ADD  CONSTRAINT [fk_savedcand_company] FOREIGN KEY([company_id])
REFERENCES [dbo].[COMPANY_PROFILE] ([company_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[SAVED_CANDIDATE] CHECK CONSTRAINT [fk_savedcand_company]
GO
ALTER TABLE [dbo].[SAVED_JOB]  WITH CHECK ADD  CONSTRAINT [fk_savedjob_candidate] FOREIGN KEY([candidate_id])
REFERENCES [dbo].[CANDIDATE_PROFILE] ([candidate_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[SAVED_JOB] CHECK CONSTRAINT [fk_savedjob_candidate]
GO
ALTER TABLE [dbo].[SAVED_JOB]  WITH CHECK ADD  CONSTRAINT [fk_savedjob_job] FOREIGN KEY([job_id])
REFERENCES [dbo].[JOB_POST] ([job_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[SAVED_JOB] CHECK CONSTRAINT [fk_savedjob_job]
GO
ALTER TABLE [dbo].[SUBSCRIPTION]  WITH CHECK ADD  CONSTRAINT [fk_subscription_company] FOREIGN KEY([company_id])
REFERENCES [dbo].[COMPANY_PROFILE] ([company_id])
GO
ALTER TABLE [dbo].[SUBSCRIPTION] CHECK CONSTRAINT [fk_subscription_company]
GO
ALTER TABLE [dbo].[SUBSCRIPTION]  WITH CHECK ADD  CONSTRAINT [fk_subscription_plan] FOREIGN KEY([plan_id])
REFERENCES [dbo].[SERVICE_PLAN] ([plan_id])
GO
ALTER TABLE [dbo].[SUBSCRIPTION] CHECK CONSTRAINT [fk_subscription_plan]
GO
ALTER TABLE [dbo].[TRANSACTION]  WITH CHECK ADD  CONSTRAINT [fk_transaction_subscription] FOREIGN KEY([subscription_id])
REFERENCES [dbo].[SUBSCRIPTION] ([subscription_id])
GO
ALTER TABLE [dbo].[TRANSACTION] CHECK CONSTRAINT [fk_transaction_subscription]
GO
ALTER TABLE [dbo].[APPLICATION]  WITH CHECK ADD  CONSTRAINT [chk_application_status] CHECK  (([status]='withdrawn' OR [status]='rejected' OR [status]='offered' OR [status]='interview' OR [status]='reviewing' OR [status]='submitted'))
GO
ALTER TABLE [dbo].[APPLICATION] CHECK CONSTRAINT [chk_application_status]
GO
ALTER TABLE [dbo].[APPLICATION_HISTORY]  WITH CHECK ADD  CONSTRAINT [chk_apphistory_new] CHECK  (([new_status]='withdrawn' OR [new_status]='rejected' OR [new_status]='offered' OR [new_status]='interview' OR [new_status]='reviewing' OR [new_status]='submitted'))
GO
ALTER TABLE [dbo].[APPLICATION_HISTORY] CHECK CONSTRAINT [chk_apphistory_new]
GO
ALTER TABLE [dbo].[APPLICATION_HISTORY]  WITH CHECK ADD  CONSTRAINT [chk_apphistory_old] CHECK  (([old_status]='withdrawn' OR [old_status]='rejected' OR [old_status]='offered' OR [old_status]='interview' OR [old_status]='reviewing' OR [old_status]='submitted'))
GO
ALTER TABLE [dbo].[APPLICATION_HISTORY] CHECK CONSTRAINT [chk_apphistory_old]
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE]  WITH CHECK ADD  CONSTRAINT [chk_candidate_gender] CHECK  (([gender]='other' OR [gender]='female' OR [gender]='male'))
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE] CHECK CONSTRAINT [chk_candidate_gender]
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE]  WITH CHECK ADD  CONSTRAINT [chk_candidate_moderation] CHECK  (([moderation_status]='rejected' OR [moderation_status]='approved' OR [moderation_status]='needs_revision' OR [moderation_status]='pending'))
GO
ALTER TABLE [dbo].[CANDIDATE_PROFILE] CHECK CONSTRAINT [chk_candidate_moderation]
GO
ALTER TABLE [dbo].[CANDIDATE_REVIEW]  WITH CHECK ADD  CONSTRAINT [chk_review_rating] CHECK  (([rating]>=(1) AND [rating]<=(5)))
GO
ALTER TABLE [dbo].[CANDIDATE_REVIEW] CHECK CONSTRAINT [chk_review_rating]
GO
ALTER TABLE [dbo].[COMPANY_PROFILE]  WITH CHECK ADD  CONSTRAINT [chk_company_moderation] CHECK  (([moderation_status]='rejected' OR [moderation_status]='approved' OR [moderation_status]='needs_revision' OR [moderation_status]='pending'))
GO
ALTER TABLE [dbo].[COMPANY_PROFILE] CHECK CONSTRAINT [chk_company_moderation]
GO
ALTER TABLE [dbo].[COMPANY_PROFILE]  WITH CHECK ADD  CONSTRAINT [chk_company_size] CHECK  (([company_size]='500+' OR [company_size]='201-500' OR [company_size]='51-200' OR [company_size]='11-50' OR [company_size]='1-10'))
GO
ALTER TABLE [dbo].[COMPANY_PROFILE] CHECK CONSTRAINT [chk_company_size]
GO
ALTER TABLE [dbo].[CV]  WITH CHECK ADD  CONSTRAINT [chk_cv_status] CHECK  (([status]='completed' OR [status]='draft'))
GO
ALTER TABLE [dbo].[CV] CHECK CONSTRAINT [chk_cv_status]
GO
ALTER TABLE [dbo].[CV_FILE]  WITH CHECK ADD  CONSTRAINT [chk_cvfile_type] CHECK  (([file_type]='docx' OR [file_type]='pdf'))
GO
ALTER TABLE [dbo].[CV_FILE] CHECK CONSTRAINT [chk_cvfile_type]
GO
ALTER TABLE [dbo].[CV_LANGUAGE]  WITH CHECK ADD  CONSTRAINT [chk_cvlanguage_level] CHECK  (([level]='native' OR [level]='fluent' OR [level]='intermediate' OR [level]='basic'))
GO
ALTER TABLE [dbo].[CV_LANGUAGE] CHECK CONSTRAINT [chk_cvlanguage_level]
GO
ALTER TABLE [dbo].[CV_SKILL]  WITH CHECK ADD  CONSTRAINT [chk_cvskill_level] CHECK  (([level]='expert' OR [level]='advanced' OR [level]='intermediate' OR [level]='beginner'))
GO
ALTER TABLE [dbo].[CV_SKILL] CHECK CONSTRAINT [chk_cvskill_level]
GO
ALTER TABLE [dbo].[EXPERIENCE]  WITH CHECK ADD  CONSTRAINT [chk_experience_type] CHECK  (([employment_type]='freelance' OR [employment_type]='internship' OR [employment_type]='part_time' OR [employment_type]='full_time'))
GO
ALTER TABLE [dbo].[EXPERIENCE] CHECK CONSTRAINT [chk_experience_type]
GO
ALTER TABLE [dbo].[INTERVIEW_SCHEDULE]  WITH CHECK ADD  CONSTRAINT [chk_interview_status] CHECK  (([status]='cancelled' OR [status]='done' OR [status]='rescheduled' OR [status]='confirmed' OR [status]='pending'))
GO
ALTER TABLE [dbo].[INTERVIEW_SCHEDULE] CHECK CONSTRAINT [chk_interview_status]
GO
ALTER TABLE [dbo].[INTERVIEW_SCHEDULE]  WITH CHECK ADD  CONSTRAINT [chk_interview_type] CHECK  (([interview_type]='offline' OR [interview_type]='online'))
GO
ALTER TABLE [dbo].[INTERVIEW_SCHEDULE] CHECK CONSTRAINT [chk_interview_type]
GO
ALTER TABLE [dbo].[JOB_POST]  WITH CHECK ADD  CONSTRAINT [chk_jobpost_moderation] CHECK  (([moderation_status]='rejected' OR [moderation_status]='approved' OR [moderation_status]='needs_revision' OR [moderation_status]='pending'))
GO
ALTER TABLE [dbo].[JOB_POST] CHECK CONSTRAINT [chk_jobpost_moderation]
GO
ALTER TABLE [dbo].[JOB_POST]  WITH CHECK ADD  CONSTRAINT [chk_jobpost_status] CHECK  (([status]='expired' OR [status]='closed' OR [status]='active' OR [status]='draft'))
GO
ALTER TABLE [dbo].[JOB_POST] CHECK CONSTRAINT [chk_jobpost_status]
GO
ALTER TABLE [dbo].[JOB_POST]  WITH CHECK ADD  CONSTRAINT [chk_jobpost_worktype] CHECK  (([work_type]='intern' OR [work_type]='contract' OR [work_type]='part_time' OR [work_type]='full_time'))
GO
ALTER TABLE [dbo].[JOB_POST] CHECK CONSTRAINT [chk_jobpost_worktype]
GO
ALTER TABLE [dbo].[JOB_SKILL]  WITH CHECK ADD  CONSTRAINT [chk_jobskill_level] CHECK  (([required_level]='expert' OR [required_level]='advanced' OR [required_level]='intermediate' OR [required_level]='beginner'))
GO
ALTER TABLE [dbo].[JOB_SKILL] CHECK CONSTRAINT [chk_jobskill_level]
GO
ALTER TABLE [dbo].[NOTIFICATION]  WITH CHECK ADD  CONSTRAINT [chk_notification_type] CHECK  (([type]='system' OR [type]='payment' OR [type]='interview' OR [type]='application'))
GO
ALTER TABLE [dbo].[NOTIFICATION] CHECK CONSTRAINT [chk_notification_type]
GO
ALTER TABLE [dbo].[OAUTH_ACCOUNT]  WITH CHECK ADD  CONSTRAINT [chk_oauth_provider] CHECK  (([provider]='linkedin' OR [provider]='facebook' OR [provider]='google'))
GO
ALTER TABLE [dbo].[OAUTH_ACCOUNT] CHECK CONSTRAINT [chk_oauth_provider]
GO
ALTER TABLE [dbo].[OTP_VERIFICATION]  WITH CHECK ADD  CONSTRAINT [chk_otp_type] CHECK  (([otp_type]='change_email' OR [otp_type]='forgot_password' OR [otp_type]='register'))
GO
ALTER TABLE [dbo].[OTP_VERIFICATION] CHECK CONSTRAINT [chk_otp_type]
GO
ALTER TABLE [dbo].[SERVICE_PLAN]  WITH CHECK ADD  CONSTRAINT [chk_serviceplan_type] CHECK  (([plan_type]='enterprise' OR [plan_type]='professional' OR [plan_type]='basic'))
GO
ALTER TABLE [dbo].[SERVICE_PLAN] CHECK CONSTRAINT [chk_serviceplan_type]
GO
ALTER TABLE [dbo].[SUBSCRIPTION]  WITH CHECK ADD  CONSTRAINT [chk_subscription_status] CHECK  (([status]='cancelled' OR [status]='expired' OR [status]='active'))
GO
ALTER TABLE [dbo].[SUBSCRIPTION] CHECK CONSTRAINT [chk_subscription_status]
GO
ALTER TABLE [dbo].[TRANSACTION]  WITH CHECK ADD  CONSTRAINT [chk_transaction_method] CHECK  (([payment_method]='bank_transfer' OR [payment_method]='ewallet' OR [payment_method]='card'))
GO
ALTER TABLE [dbo].[TRANSACTION] CHECK CONSTRAINT [chk_transaction_method]
GO
ALTER TABLE [dbo].[TRANSACTION]  WITH CHECK ADD  CONSTRAINT [chk_transaction_status] CHECK  (([status]='refunded' OR [status]='failed' OR [status]='success' OR [status]='pending'))
GO
ALTER TABLE [dbo].[TRANSACTION] CHECK CONSTRAINT [chk_transaction_status]
GO
ALTER TABLE [dbo].[USER]  WITH CHECK ADD  CONSTRAINT [chk_user_role] CHECK  (([role]='admin' OR [role]='employer' OR [role]='job_seeker'))
GO
ALTER TABLE [dbo].[USER] CHECK CONSTRAINT [chk_user_role]
GO
ALTER TABLE [dbo].[USER]  WITH CHECK ADD  CONSTRAINT [chk_user_status] CHECK  (([status]='unverified' OR [status]='locked' OR [status]='active'))
GO
ALTER TABLE [dbo].[USER] CHECK CONSTRAINT [chk_user_status]
GO
