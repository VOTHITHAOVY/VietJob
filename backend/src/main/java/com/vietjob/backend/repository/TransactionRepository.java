package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Transaction;

public interface TransactionRepository extends JpaRepository<Transaction, Long> {
    // TODO: custom query methods
}
