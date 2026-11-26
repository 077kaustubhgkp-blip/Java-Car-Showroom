package com.carshowroom.repository;

import com.carshowroom.model.TestDrive;
import com.carshowroom.model.TestDriveStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

/**
 * Data-access layer for the test_drives table.
 */
public interface TestDriveRepository extends JpaRepository<TestDrive, Long> {

    List<TestDrive> findByCustomerIdOrderByPreferredDateDesc(Long customerId);

    List<TestDrive> findAllByOrderByPreferredDateDesc();

    List<TestDrive> findTop5ByOrderByCreatedAtDesc();

    long countByStatus(TestDriveStatus status);
}
