package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CvTemplate;

public interface CvTemplateRepository extends JpaRepository<CvTemplate, Long> {
    // TODO: custom query methods
}
