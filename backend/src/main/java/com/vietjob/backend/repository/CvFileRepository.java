package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.CvFile;

public interface CvFileRepository extends JpaRepository<CvFile, Long> {
    // TODO: custom query methods
}
