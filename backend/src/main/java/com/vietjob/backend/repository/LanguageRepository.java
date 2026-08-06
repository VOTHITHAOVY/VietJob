package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Language;

public interface LanguageRepository extends JpaRepository<Language, Long> {
    // TODO: custom query methods
}
