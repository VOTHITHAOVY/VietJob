package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Application;

public interface ApplicationRepository extends JpaRepository<Application, Long> {
    // TODO: custom query methods
}
