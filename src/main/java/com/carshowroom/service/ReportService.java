package com.carshowroom.service;

import com.carshowroom.model.CarStatus;
import com.carshowroom.model.Order;
import com.carshowroom.model.OrderStatus;
import com.carshowroom.model.TestDriveStatus;
import com.carshowroom.repository.OrderRepository;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Aggregates inventory, order and revenue numbers for the admin dashboard,
 * reports page and the public home page statistics.
 */
@Service
public class ReportService {

    private static final EnumSet<OrderStatus> REVENUE_STATUSES =
            EnumSet.of(OrderStatus.CONFIRMED, OrderStatus.DELIVERED);

    private final OrderRepository orderRepository;
    private final CarService carService;
    private final UserService userService;
    private final TestDriveService testDriveService;

    public ReportService(OrderRepository orderRepository, CarService carService,
                         UserService userService, TestDriveService testDriveService) {
        this.orderRepository = orderRepository;
        this.carService = carService;
        this.userService = userService;
        this.testDriveService = testDriveService;
    }

    public Map<String, Object> homeStats() {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("availableCars", carService.countByStatus(CarStatus.AVAILABLE));
        m.put("soldCars", carService.countByStatus(CarStatus.SOLD));
        m.put("brands", carService.getBrands().size());
        m.put("customers", userService.countCustomers());
        return m;
    }

    public Map<String, Object> dashboard() {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("availableCars", carService.countByStatus(CarStatus.AVAILABLE));
        m.put("soldCars", carService.countByStatus(CarStatus.SOLD));
        m.put("customers", userService.countCustomers());
        m.put("pendingOrders", orderRepository.countByStatus(OrderStatus.PENDING));
        m.put("pendingTestDrives", testDriveService.countByStatus(TestDriveStatus.REQUESTED));
        m.put("totalRevenue", orderRepository.findTotalRevenue(REVENUE_STATUSES));
        return m;
    }

    public List<Object[]> revenueByBrand() {
        return orderRepository.findRevenueByBrand(REVENUE_STATUSES);
    }

    public Map<String, Long> ordersByStatus() {
        Map<String, Long> m = new LinkedHashMap<>();
        for (OrderStatus s : OrderStatus.values()) {
            m.put(s.getDisplayName(), orderRepository.countByStatus(s));
        }
        return m;
    }

    /** Revenue of the last six months (zero-filled) aggregated in Java. */
    public Map<String, BigDecimal> monthlyRevenue() {
        YearMonth now = YearMonth.now();
        DateTimeFormatter fmt = DateTimeFormatter.ofPattern("MMM yy");
        List<YearMonth> months = new ArrayList<>();
        for (int i = 5; i >= 0; i--) {
            months.add(now.minusMonths(i));
        }
        Map<YearMonth, BigDecimal> totals = new HashMap<>();
        for (Order o : orderRepository.findByStatusIn(REVENUE_STATUSES)) {
            if (o.getOrderDate() != null) {
                totals.merge(YearMonth.from(o.getOrderDate()), o.getTotalAmount(), BigDecimal::add);
            }
        }
        Map<String, BigDecimal> result = new LinkedHashMap<>();
        for (YearMonth ym : months) {
            result.put(ym.format(fmt), totals.getOrDefault(ym, BigDecimal.ZERO));
        }
        return result;
    }
}
