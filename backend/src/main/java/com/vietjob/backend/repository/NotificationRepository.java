package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Notification;

public interface NotificationRepository extends JpaRepository<Notification, Long> {
    // TODO: custom query methods
}
