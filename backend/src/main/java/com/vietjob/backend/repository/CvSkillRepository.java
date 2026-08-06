package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CvSkill;

public interface CvSkillRepository extends JpaRepository<CvSkill, Long> {
    // TODO: custom query methods
}
