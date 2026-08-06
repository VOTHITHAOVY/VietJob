package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.AuditLog;

public interface AuditLogRepository extends JpaRepository<AuditLog, Long> {
    // TODO: custom query methods
}
