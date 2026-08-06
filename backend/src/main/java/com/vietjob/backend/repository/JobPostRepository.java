package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.JobPost;

public interface JobPostRepository extends JpaRepository<JobPost, Long> {
    // TODO: custom query methods
}
