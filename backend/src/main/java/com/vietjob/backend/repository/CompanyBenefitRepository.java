package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CompanyBenefit;

public interface CompanyBenefitRepository extends JpaRepository<CompanyBenefit, Long> {
    // TODO: custom query methods
}
