package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.SavedJob;

public interface SavedJobRepository extends JpaRepository<SavedJob, Long> {
    // TODO: custom query methods
}
