package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Skill;

public interface SkillRepository extends JpaRepository<Skill, Long> {
    // TODO: custom query methods
}
