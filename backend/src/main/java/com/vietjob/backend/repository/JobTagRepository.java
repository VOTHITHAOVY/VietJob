package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.JobTag;

public interface JobTagRepository extends JpaRepository<JobTag, Long> {
    // TODO: custom query methods
}
