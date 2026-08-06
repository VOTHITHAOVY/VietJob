package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.JobTagMapping;

public interface JobTagMappingRepository extends JpaRepository<JobTagMapping, Long> {
    // TODO: custom query methods
}
