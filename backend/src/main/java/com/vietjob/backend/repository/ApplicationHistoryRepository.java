package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.ApplicationHistory;

public interface ApplicationHistoryRepository extends JpaRepository<ApplicationHistory, Long> {
    // TODO: custom query methods
}
