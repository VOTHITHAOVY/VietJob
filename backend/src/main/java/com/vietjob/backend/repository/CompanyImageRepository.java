package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CompanyImage;

public interface CompanyImageRepository extends JpaRepository<CompanyImage, Long> {
    // TODO: custom query methods
}
