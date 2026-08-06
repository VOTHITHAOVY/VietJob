package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.AiSuggestion;

public interface AiSuggestionRepository extends JpaRepository<AiSuggestion, Long> {
    // TODO: custom query methods
}
