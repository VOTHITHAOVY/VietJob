package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.OtpVerification;

public interface OtpVerificationRepository extends JpaRepository<OtpVerification, Long> {
    // TODO: custom query methods
}
