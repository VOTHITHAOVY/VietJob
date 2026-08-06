package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.AiRecommendation;

public interface AiRecommendationRepository extends JpaRepository<AiRecommendation, Long> {
    // TODO: custom query methods
}
