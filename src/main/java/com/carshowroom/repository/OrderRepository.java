package com.carshowroom.repository;

import com.carshowroom.model.Order;
import com.carshowroom.model.OrderStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.math.BigDecimal;
import java.util.Collection;
import java.util.List;
import java.util.Optional;

/**
 * Data-access layer for the orders table, including the JPQL aggregate
 * queries used by the admin reporting screens.
 */
public interface OrderRepository extends JpaRepository<Order, Long> {

    List<Order> findByCustomerIdOrderByOrderDateDesc(Long customerId);

    List<Order> findAllByOrderByOrderDateDesc();

    List<Order> findTop5ByOrderByOrderDateDesc();

    List<Order> findByStatusOrderByOrderDateDesc(OrderStatus status);

    Optional<Order> findByIdAndCustomerId(Long id, Long customerId);

    boolean existsByCarId(Long carId);

    long countByStatus(OrderStatus status);

    List<Order> findByStatusIn(Collection<OrderStatus> statuses);

    /** Revenue grouped by car brand (cancelled orders excluded). */
    @Query("""
            SELECT o.car.brand, SUM(o.totalAmount)
            FROM Order o
            WHERE o.status IN :statuses
            GROUP BY o.car.brand
            ORDER BY SUM(o.totalAmount) DESC
            """)
    List<Object[]> findRevenueByBrand(@Param("statuses") Collection<OrderStatus> statuses);

    /** Total revenue across the given order statuses. */
    @Query("SELECT COALESCE(SUM(o.totalAmount), 0) FROM Order o WHERE o.status IN :statuses")
    BigDecimal findTotalRevenue(@Param("statuses") Collection<OrderStatus> statuses);
}
