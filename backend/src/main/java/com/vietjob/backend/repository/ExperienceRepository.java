package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Experience;

public interface ExperienceRepository extends JpaRepository<Experience, Long> {
    // TODO: custom query methods
}
