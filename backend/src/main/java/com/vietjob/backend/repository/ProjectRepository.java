package com.vietjob.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.vietjob.backend.domain.Project;

public interface ProjectRepository extends JpaRepository<Project, Long> {
    // TODO: custom query methods
}
