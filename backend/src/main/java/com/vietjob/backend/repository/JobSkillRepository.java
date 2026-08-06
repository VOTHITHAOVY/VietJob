package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.JobSkill;

public interface JobSkillRepository extends JpaRepository<JobSkill, Long> {
    // TODO: custom query methods
}
