package com.carshowroom.service;

import com.carshowroom.exception.AppException;
import com.carshowroom.model.Car;
import com.carshowroom.model.CarStatus;
import com.carshowroom.model.FuelType;
import com.carshowroom.model.Transmission;
import com.carshowroom.repository.CarRepository;
import com.carshowroom.repository.OrderRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;

/**
 * Business logic for the showroom inventory: listing, filtering,
 * add / edit / delete and availability toggling.
 */
@Service
public class CarService {

    private final CarRepository carRepository;
    private final OrderRepository orderRepository;

    public CarService(CarRepository carRepository, OrderRepository orderRepository) {
        this.carRepository = carRepository;
        this.orderRepository = orderRepository;
    }

    /**
     * Search / filter cars. When no filter is supplied the full inventory
     * page is returned. Null or blank parameters are treated as "any".
     */
    public Page<Car> search(String brand, FuelType fuel, Transmission transmission,
                            BigDecimal maxPrice, String q, CarStatus status, Pageable pageable) {
        boolean noFilter = isBlank(brand) && fuel == null && transmission == null
                && maxPrice == null && isBlank(q) && status == null;
        if (noFilter) {
            return carRepository.findAll(pageable);
        }
        return carRepository.searchCars(status, emptyToNull(brand), fuel, transmission,
                maxPrice, emptyToNull(q), pageable);
    }

    public List<String> getBrands() {
        return carRepository.findDistinctBrands();
    }

    /** Six most recently listed available cars for the home page. */
    public List<Car> getFeatured() {
        return carRepository.findTop6ByStatusOrderByCreatedAtDesc(CarStatus.AVAILABLE);
    }

    public Car getById(Long id) {
        return carRepository.findById(id)
                .orElseThrow(() -> new AppException("Car not found (id " + id + "). It may have been removed."));
    }

    public List<Car> getRelated(Car car) {
        return carRepository.findTop4ByBrandIgnoreCaseAndIdNotAndStatus(car.getBrand(), car.getId(), CarStatus.AVAILABLE);
    }

    public Car save(Car car) {
        return carRepository.save(car);
    }

    /** Deletes a car unless purchase records exist for it. */
    @Transactional
    public void delete(Long id) {
        Car car = getById(id);
        if (orderRepository.existsByCarId(id)) {
            throw new AppException("Cannot delete '" + car.getBrand() + " " + car.getModel()
                    + "' because order records exist for it. Mark it as SOLD instead.");
        }
        carRepository.delete(car);
    }

    @Transactional
    public Car toggleStatus(Long id) {
        Car car = getById(id);
        car.setStatus(car.getStatus() == CarStatus.AVAILABLE ? CarStatus.SOLD : CarStatus.AVAILABLE);
        return carRepository.save(car);
    }

    public long countByStatus(CarStatus status) {
        return carRepository.countByStatus(status);
    }

    private static boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    private static String emptyToNull(String s) {
        return isBlank(s) ? null : s.trim();
    }
}
