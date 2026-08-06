package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.User;

public interface UserRepository extends JpaRepository<User, Long> {
    // TODO: custom query methods
}
