package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.JobCategory;

public interface JobCategoryRepository extends JpaRepository<JobCategory, Long> {
    // TODO: custom query methods
}
