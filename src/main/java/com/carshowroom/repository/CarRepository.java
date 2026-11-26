package com.carshowroom.repository;

import com.carshowroom.model.Car;
import com.carshowroom.model.CarStatus;
import com.carshowroom.model.FuelType;
import com.carshowroom.model.Transmission;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

/**
 * Data-access layer for the cars table.
 * The @Query search supports the public browse/filter page; every filter
 * parameter is optional (null means "do not filter by this").
 */
public interface CarRepository extends JpaRepository<Car, Long> {

    @Query("SELECT DISTINCT c.brand FROM Car c ORDER BY c.brand")
    List<String> findDistinctBrands();

    List<Car> findTop6ByStatusOrderByCreatedAtDesc(CarStatus status);

    long countByStatus(CarStatus status);

    Optional<Car> findByBrandIgnoreCaseAndModelIgnoreCase(String brand, String model);

    List<Car> findTop4ByBrandIgnoreCaseAndIdNotAndStatus(String brand, Long id, CarStatus status);

    @Query("""
            SELECT c FROM Car c
            WHERE (:status IS NULL OR c.status = :status)
              AND (:brand IS NULL OR c.brand = :brand)
              AND (:fuel IS NULL OR c.fuelType = :fuel)
              AND (:transmission IS NULL OR c.transmission = :transmission)
              AND (:maxPrice IS NULL OR c.price <= :maxPrice)
              AND (:q IS NULL OR LOWER(c.brand) LIKE LOWER(CONCAT('%', :q, '%'))
                            OR LOWER(c.model) LIKE LOWER(CONCAT('%', :q, '%')))
            """)
    Page<Car> searchCars(@Param("status") CarStatus status,
                         @Param("brand") String brand,
                         @Param("fuel") FuelType fuel,
                         @Param("transmission") Transmission transmission,
                         @Param("maxPrice") BigDecimal maxPrice,
                         @Param("q") String q,
                         Pageable pageable);
}
