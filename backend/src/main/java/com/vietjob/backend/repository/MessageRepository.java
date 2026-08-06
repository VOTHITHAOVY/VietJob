package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Message;

public interface MessageRepository extends JpaRepository<Message, Long> {
    // TODO: custom query methods
}
