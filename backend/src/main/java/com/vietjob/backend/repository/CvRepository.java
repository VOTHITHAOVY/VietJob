package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Cv;

public interface CvRepository extends JpaRepository<Cv, Long> {
    // TODO: custom query methods
}
