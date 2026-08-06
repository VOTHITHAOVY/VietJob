package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CandidateReview;

public interface CandidateReviewRepository extends JpaRepository<CandidateReview, Long> {
    // TODO: custom query methods
}
