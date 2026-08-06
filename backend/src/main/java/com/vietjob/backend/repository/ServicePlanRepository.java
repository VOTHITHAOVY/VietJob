package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.ServicePlan;

public interface ServicePlanRepository extends JpaRepository<ServicePlan, Long> {
    // TODO: custom query methods
}
