package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.SavedCandidate;

public interface SavedCandidateRepository extends JpaRepository<SavedCandidate, Long> {
    // TODO: custom query methods
}
