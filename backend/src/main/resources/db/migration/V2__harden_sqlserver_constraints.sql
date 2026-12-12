-- Allow multiple private CVs and unprocessed payments without optional values.
ALTER TABLE [dbo].[CV] DROP CONSTRAINT [uq_cv_public_slug];
CREATE UNIQUE NONCLUSTERED INDEX [uq_cv_public_slug]
    ON [dbo].[CV] ([public_slug])
    WHERE [public_slug] IS NOT NULL;
GO

ALTER TABLE [dbo].[TRANSACTION] DROP CONSTRAINT [uq_transaction_code];
CREATE UNIQUE NONCLUSTERED INDEX [uq_transaction_code]
    ON [dbo].[TRANSACTION] ([transaction_code])
    WHERE [transaction_code] IS NOT NULL;
GO

-- Keep an application CV owned by the same candidate as the application.
ALTER TABLE [dbo].[CV]
    ADD CONSTRAINT [uq_cv_id_candidate] UNIQUE ([cv_id], [candidate_id]);
ALTER TABLE [dbo].[APPLICATION]
    ADD CONSTRAINT [uq_application_id_candidate] UNIQUE ([application_id], [candidate_id]);
GO

ALTER TABLE [dbo].[APPLICATION] WITH CHECK
    ADD CONSTRAINT [fk_application_cv_candidate]
    FOREIGN KEY ([cv_id], [candidate_id])
    REFERENCES [dbo].[CV] ([cv_id], [candidate_id]);
ALTER TABLE [dbo].[CANDIDATE_REVIEW] WITH CHECK
    ADD CONSTRAINT [fk_review_application_candidate]
    FOREIGN KEY ([application_id], [candidate_id])
    REFERENCES [dbo].[APPLICATION] ([application_id], [candidate_id]);
GO

ALTER TABLE [dbo].[AI_RECOMMENDATION] WITH CHECK
    ADD CONSTRAINT [chk_airec_score_range]
    CHECK ([matching_score] BETWEEN 0 AND 100);
ALTER TABLE [dbo].[APPLICATION] WITH CHECK
    ADD CONSTRAINT [chk_application_ai_score_range]
    CHECK ([ai_matching_score] IS NULL OR [ai_matching_score] BETWEEN 0 AND 100);
ALTER TABLE [dbo].[CV] WITH CHECK
    ADD CONSTRAINT [chk_cv_ai_score_range]
    CHECK ([ai_score] IS NULL OR [ai_score] BETWEEN 0 AND 100);
GO

ALTER TABLE [dbo].[CANDIDATE_PROFILE] WITH CHECK
    ADD CONSTRAINT [chk_candidate_expected_salary_nonnegative]
    CHECK ([expected_salary] IS NULL OR [expected_salary] >= 0);
ALTER TABLE [dbo].[CANDIDATE_PROFILE] WITH CHECK
    ADD CONSTRAINT [chk_candidate_experience_nonnegative]
    CHECK ([experience_year] IS NULL OR [experience_year] >= 0);
ALTER TABLE [dbo].[CV_SKILL] WITH CHECK
    ADD CONSTRAINT [chk_cvskill_experience_nonnegative]
    CHECK ([years_of_experience] IS NULL OR [years_of_experience] >= 0);
GO

ALTER TABLE [dbo].[JOB_POST] WITH CHECK
    ADD CONSTRAINT [chk_jobpost_salary_nonnegative]
    CHECK (
        ([salary_min] IS NULL OR [salary_min] >= 0)
        AND ([salary_max] IS NULL OR [salary_max] >= 0)
    );
ALTER TABLE [dbo].[JOB_POST] WITH CHECK
    ADD CONSTRAINT [chk_jobpost_salary_range]
    CHECK ([salary_min] IS NULL OR [salary_max] IS NULL OR [salary_min] <= [salary_max]);
ALTER TABLE [dbo].[JOB_POST] WITH CHECK
    ADD CONSTRAINT [chk_jobpost_vacancy_positive]
    CHECK ([vacancy] > 0);
ALTER TABLE [dbo].[JOB_POST] WITH CHECK
    ADD CONSTRAINT [chk_jobpost_view_count_nonnegative]
    CHECK ([view_count] >= 0);
GO

ALTER TABLE [dbo].[INTERVIEW_SCHEDULE] WITH CHECK
    ADD CONSTRAINT [chk_interview_duration_positive]
    CHECK ([duration_min] IS NULL OR [duration_min] > 0);
ALTER TABLE [dbo].[SERVICE_PLAN] WITH CHECK
    ADD CONSTRAINT [chk_serviceplan_values]
    CHECK ([price] >= 0 AND [duration_days] > 0);
ALTER TABLE [dbo].[SUBSCRIPTION] WITH CHECK
    ADD CONSTRAINT [chk_subscription_date_range]
    CHECK ([start_date] <= [end_date]);
ALTER TABLE [dbo].[SUBSCRIPTION] WITH CHECK
    ADD CONSTRAINT [chk_subscription_remaining_posts_nonnegative]
    CHECK ([remaining_posts] IS NULL OR [remaining_posts] >= 0);
ALTER TABLE [dbo].[TRANSACTION] WITH CHECK
    ADD CONSTRAINT [chk_transaction_amount_nonnegative]
    CHECK ([amount] >= 0);
GO

ALTER TABLE [dbo].[EDUCATION] WITH CHECK
    ADD CONSTRAINT [chk_education_date_range]
    CHECK ([start_date] IS NULL OR [end_date] IS NULL OR [start_date] <= [end_date]);
ALTER TABLE [dbo].[EXPERIENCE] WITH CHECK
    ADD CONSTRAINT [chk_experience_date_range]
    CHECK ([start_date] IS NULL OR [end_date] IS NULL OR [start_date] <= [end_date]);
ALTER TABLE [dbo].[PROJECT] WITH CHECK
    ADD CONSTRAINT [chk_project_date_range]
    CHECK ([start_date] IS NULL OR [end_date] IS NULL OR [start_date] <= [end_date]);
ALTER TABLE [dbo].[CERTIFICATE] WITH CHECK
    ADD CONSTRAINT [chk_certificate_date_range]
    CHECK ([issue_date] IS NULL OR [expire_date] IS NULL OR [issue_date] <= [expire_date]);
GO
