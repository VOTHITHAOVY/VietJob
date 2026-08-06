package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CvLanguage;

public interface CvLanguageRepository extends JpaRepository<CvLanguage, Long> {
    // TODO: custom query methods
}
