package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Certificate;

public interface CertificateRepository extends JpaRepository<Certificate, Long> {
    // TODO: custom query methods
}
