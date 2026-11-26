package com.carshowroom.service;

import com.carshowroom.dto.CheckoutForm;
import com.carshowroom.exception.AppException;
import com.carshowroom.model.Car;
import com.carshowroom.model.CarStatus;
import com.carshowroom.model.Order;
import com.carshowroom.model.OrderStatus;
import com.carshowroom.model.User;
import com.carshowroom.repository.OrderRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

/**
 * Business logic for car purchase orders. Order status changes are kept
 * consistent with the inventory status of the car.
 */
@Service
public class OrderService {

    private final OrderRepository orderRepository;
    private final CarService carService;

    public OrderService(OrderRepository orderRepository, CarService carService) {
        this.orderRepository = orderRepository;
        this.carService = carService;
    }

    /** Places a PENDING order for an available car at the listed price. */
    @Transactional
    public Order placeOrder(Long carId, User customer, CheckoutForm form) {
        Car car = carService.getById(carId);
        if (car.getStatus() != CarStatus.AVAILABLE) {
            throw new AppException("Sorry! '" + car.getBrand() + " " + car.getModel()
                    + "' has already been sold.");
        }
        Order order = new Order();
        order.setCar(car);
        order.setCustomer(customer);
        order.setCustomerName(form.getCustomerName().trim());
        order.setCustomerPhone(form.getCustomerPhone());
        order.setAddress(form.getAddress().trim());
        order.setPaymentMethod(form.getPaymentMethod());
        order.setTotalAmount(car.getPrice());
        order.setStatus(OrderStatus.PENDING);
        order.setOrderDate(LocalDateTime.now());
        return orderRepository.save(order);
    }

    public List<Order> getOrdersOfCustomer(Long customerId) {
        return orderRepository.findByCustomerIdOrderByOrderDateDesc(customerId);
    }

    public List<Order> getAllOrders(OrderStatus status) {
        return status == null
                ? orderRepository.findAllByOrderByOrderDateDesc()
                : orderRepository.findByStatusOrderByOrderDateDesc(status);
    }

    public List<Order> getRecent() {
        return orderRepository.findTop5ByOrderByOrderDateDesc();
    }

    public Order getById(Long id) {
        return orderRepository.findById(id)
                .orElseThrow(() -> new AppException("Order not found (id " + id + ")."));
    }

    /**
     * Admin workflow: confirming/delivering an order marks the car as SOLD;
     * cancelling frees the car again.
     */
    @Transactional
    public void updateStatus(Long orderId, OrderStatus newStatus) {
        Order order = getById(orderId);
        order.setStatus(newStatus);
        Car car = order.getCar();
        if (newStatus == OrderStatus.CONFIRMED || newStatus == OrderStatus.DELIVERED) {
            car.setStatus(CarStatus.SOLD);
        } else if (newStatus == OrderStatus.CANCELLED) {
            car.setStatus(CarStatus.AVAILABLE);
        }
    }

    /** Customer-side cancellation (delivered orders cannot be cancelled). */
    @Transactional
    public void cancelByCustomer(Long orderId, Long customerId) {
        Order order = orderRepository.findByIdAndCustomerId(orderId, customerId)
                .orElseThrow(() -> new AppException("Order not found or it does not belong to your account."));
        if (order.getStatus() == OrderStatus.DELIVERED) {
            throw new AppException("Delivered orders cannot be cancelled. Please contact the showroom.");
        }
        order.setStatus(OrderStatus.CANCELLED);
        order.getCar().setStatus(CarStatus.AVAILABLE);
    }
}
