package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Education;

public interface EducationRepository extends JpaRepository<Education, Long> {
    // TODO: custom query methods
}
