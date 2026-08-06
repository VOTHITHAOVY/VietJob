package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Subscription;

public interface SubscriptionRepository extends JpaRepository<Subscription, Long> {
    // TODO: custom query methods
}
