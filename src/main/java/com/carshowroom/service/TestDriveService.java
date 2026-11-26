package com.carshowroom.service;

import com.carshowroom.exception.AppException;
import com.carshowroom.model.Car;
import com.carshowroom.model.CarStatus;
import com.carshowroom.model.TestDrive;
import com.carshowroom.model.TestDriveStatus;
import com.carshowroom.model.User;
import com.carshowroom.repository.TestDriveRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Business logic for test drive bookings.
 */
@Service
public class TestDriveService {

    private final TestDriveRepository testDriveRepository;
    private final CarService carService;

    public TestDriveService(TestDriveRepository testDriveRepository, CarService carService) {
        this.testDriveRepository = testDriveRepository;
        this.carService = carService;
    }

    @Transactional
    public TestDrive book(Long carId, User customer, TestDrive testDrive) {
        Car car = carService.getById(carId);
        if (car.getStatus() != CarStatus.AVAILABLE) {
            throw new AppException("Test drives can only be booked for cars that are currently available.");
        }
        testDrive.setCar(car);
        testDrive.setCustomer(customer);
        testDrive.setStatus(TestDriveStatus.REQUESTED);
        return testDriveRepository.save(testDrive);
    }

    public List<TestDrive> getBookingsOfCustomer(Long customerId) {
        return testDriveRepository.findByCustomerIdOrderByPreferredDateDesc(customerId);
    }

    public List<TestDrive> getAll() {
        return testDriveRepository.findAllByOrderByPreferredDateDesc();
    }

    public List<TestDrive> getRecent() {
        return testDriveRepository.findTop5ByOrderByCreatedAtDesc();
    }

    public TestDrive getById(Long id) {
        return testDriveRepository.findById(id)
                .orElseThrow(() -> new AppException("Test drive booking not found (id " + id + ")."));
    }

    @Transactional
    public void updateStatus(Long id, TestDriveStatus status) {
        TestDrive testDrive = getById(id);
        testDrive.setStatus(status);
    }

    public long countByStatus(TestDriveStatus status) {
        return testDriveRepository.countByStatus(status);
    }
}
