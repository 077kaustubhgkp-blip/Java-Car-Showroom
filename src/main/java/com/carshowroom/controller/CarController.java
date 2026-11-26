package com.carshowroom.controller;

import com.carshowroom.model.Car;
import com.carshowroom.model.CarStatus;
import com.carshowroom.model.FuelType;
import com.carshowroom.model.Transmission;
import com.carshowroom.service.CarService;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import java.math.BigDecimal;
import java.util.Map;

/**
 * Public browsing: car listing with search, filters, sorting and
 * pagination, plus the car detail page.
 */
@Controller
public class CarController {

    private static final int PAGE_SIZE = 9;

    private final CarService carService;

    public CarController(CarService carService) {
        this.carService = carService;
    }

    @GetMapping("/cars")
    public String listCars(@RequestParam(required = false) String brand,
                           @RequestParam(required = false) String fuel,
                           @RequestParam(required = false) String transmission,
                           @RequestParam(required = false) String maxPrice,
                           @RequestParam(required = false) String q,
                           @RequestParam(required = false) String status,
                           @RequestParam(required = false, defaultValue = "newest") String sort,
                           @RequestParam(defaultValue = "0") int page,
                           Model model) {

        FuelType fuelType = parseEnum(FuelType.class, fuel);
        Transmission transmissionType = parseEnum(Transmission.class, transmission);
        CarStatus carStatus = parseEnum(CarStatus.class, status);
        BigDecimal maxPriceValue = parsePrice(maxPrice);

        Sort sorting = switch (sort == null ? "newest" : sort) {
            case "price-asc" -> Sort.by(Sort.Direction.ASC, "price");
            case "price-desc" -> Sort.by(Sort.Direction.DESC, "price");
            default -> Sort.by(Sort.Direction.DESC, "createdAt");
        };

        Pageable pageable = PageRequest.of(Math.max(page, 0), PAGE_SIZE, sorting);
        Page<Car> cars = carService.search(brand, fuelType, transmissionType, maxPriceValue, q, carStatus, pageable);

        model.addAttribute("cars", cars);
        model.addAttribute("brands", carService.getBrands());
        model.addAttribute("fuelTypes", FuelType.values());
        model.addAttribute("transmissions", Transmission.values());
        model.addAttribute("selected", Map.of(
                "brand", nvl(brand), "fuel", nvl(fuel), "transmission", nvl(transmission),
                "maxPrice", nvl(maxPrice), "q", nvl(q), "status", nvl(status), "sort", nvl(sort)));
        model.addAttribute("paramString", buildParamString(brand, fuel, transmission, maxPrice, q, status, sort));
        model.addAttribute("pageTitle", "Browse Cars");
        return "cars/list";
    }

    @GetMapping("/cars/{id}")
    public String carDetail(@PathVariable Long id, Model model) {
        Car car = carService.getById(id);
        model.addAttribute("car", car);
        model.addAttribute("relatedCars", carService.getRelated(car));
        model.addAttribute("pageTitle", car.getBrand() + " " + car.getModel());
        return "cars/detail";
    }

    private String buildParamString(String... params) {
        String[] names = {"brand", "fuel", "transmission", "maxPrice", "q", "status", "sort"};
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < names.length; i++) {
            if (i < params.length && params[i] != null && !params[i].isBlank()) {
                if (sb.length() > 0) {
                    sb.append('&');
                }
                sb.append(names[i]).append('=').append(params[i].trim());
            }
        }
        return sb.toString();
    }

    private BigDecimal parsePrice(String value) {
        if (value == null || value.isBlank()) {
            return null;
        }
        try {
            return new BigDecimal(value.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private <T extends Enum<T>> T parseEnum(Class<T> type, String value) {
        if (value == null || value.isBlank()) {
            return null;
        }
        try {
            return Enum.valueOf(type, value.trim());
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    private static String nvl(String s) {
        return s == null ? "" : s;
    }
}
