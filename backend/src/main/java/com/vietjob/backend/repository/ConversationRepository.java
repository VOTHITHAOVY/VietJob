package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Conversation;

public interface ConversationRepository extends JpaRepository<Conversation, Long> {
    // TODO: custom query methods
}
