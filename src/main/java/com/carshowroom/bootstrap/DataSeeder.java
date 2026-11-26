package com.carshowroom.bootstrap;

import com.carshowroom.model.Car;
import com.carshowroom.model.CarStatus;
import com.carshowroom.model.FuelType;
import com.carshowroom.model.Order;
import com.carshowroom.model.OrderStatus;
import com.carshowroom.model.PaymentMethod;
import com.carshowroom.model.Role;
import com.carshowroom.model.TestDrive;
import com.carshowroom.model.Transmission;
import com.carshowroom.model.User;
import com.carshowroom.repository.CarRepository;
import com.carshowroom.repository.OrderRepository;
import com.carshowroom.repository.TestDriveRepository;
import com.carshowroom.repository.UserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

/**
 * Seeds demo data on first start (empty database): one admin account,
 * two demo customers, twelve cars, three purchase orders and one test
 * drive booking so that every screen has content.
 */
@Component
public class DataSeeder implements CommandLineRunner {

    private static final Logger log = LoggerFactory.getLogger(DataSeeder.class);

    private final UserRepository userRepository;
    private final CarRepository carRepository;
    private final OrderRepository orderRepository;
    private final TestDriveRepository testDriveRepository;
    private final BCryptPasswordEncoder passwordEncoder;

    public DataSeeder(UserRepository userRepository, CarRepository carRepository,
                      OrderRepository orderRepository, TestDriveRepository testDriveRepository,
                      BCryptPasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.carRepository = carRepository;
        this.orderRepository = orderRepository;
        this.testDriveRepository = testDriveRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    @Transactional
    public void run(String... args) {
        boolean createdUsers = seedUsers();
        boolean createdCars = seedCars();
        if (createdUsers && createdCars) {
            seedOrdersAndTestDrive();
        }
        log.info("====================================================================");
        log.info("  Online Car Showroom (Project ID 48) - demo data ready");
        log.info("  Admin login    : admin@primemotors.com / admin123");
        log.info("  Customer login : rahul@example.com / customer123");
        log.info("====================================================================");
    }

    private boolean seedUsers() {
        if (userRepository.count() > 0) {
            return false;
        }
        User admin = new User();
        admin.setFullName("Showroom Admin");
        admin.setEmail("admin@primemotors.com");
        admin.setPassword(passwordEncoder.encode("admin123"));
        admin.setPhone("9999999999");
        admin.setRole(Role.ADMIN);
        userRepository.save(admin);

        User rahul = new User();
        rahul.setFullName("Rahul Sharma");
        rahul.setEmail("rahul@example.com");
        rahul.setPassword(passwordEncoder.encode("customer123"));
        rahul.setPhone("9876543210");
        rahul.setRole(Role.CUSTOMER);
        userRepository.save(rahul);

        User priya = new User();
        priya.setFullName("Priya Verma");
        priya.setEmail("priya@example.com");
        priya.setPassword(passwordEncoder.encode("customer123"));
        priya.setPhone("9812345678");
        priya.setRole(Role.CUSTOMER);
        userRepository.save(priya);
        return true;
    }

    private boolean seedCars() {
        if (carRepository.count() > 0) {
            return false;
        }
        LocalDateTime base = LocalDateTime.now();
        List<Car> cars = List.of(
                car("Tata", "Punch", 2024, new BigDecimal("750000"), FuelType.CNG, Transmission.MANUAL,
                        "Tornado Blue", "/images/cars/punch.jpg", 12, base,
                        "A compact micro SUV with a 5-star safety rating, perfect for city drives."),
                car("Skoda", "Kushaq", 2023, new BigDecimal("1500000"), FuelType.PETROL, Transmission.MANUAL,
                        "Tornado Red", "/images/cars/kushaq.jpg", 11, base,
                        "European build quality with a turbocharged engine and solid road presence."),
                car("Hyundai", "i20", 2024, new BigDecimal("850000"), FuelType.PETROL, Transmission.MANUAL,
                        "Fiery Red", "/images/cars/i20.jpg", 10, base,
                        "Premium hatchback loaded with features and a smooth rev-happy engine."),
                car("MG", "Hector", 2023, new BigDecimal("1900000"), FuelType.HYBRID, Transmission.AUTOMATIC,
                        "Pearl White", "/images/cars/hector.jpg", 9, base,
                        "Spacious hybrid SUV with a massive 14-inch touchscreen and connected features."),
                car("Honda", "City", 2023, new BigDecimal("1200000"), FuelType.PETROL, Transmission.AUTOMATIC,
                        "Radiant Red", "/images/cars/honda-city.jpg", 8, base,
                        "The benchmark sedan - refined, reliable and supremely comfortable."),
                car("Toyota", "Innova Crysta", 2023, new BigDecimal("2600000"), FuelType.DIESEL, Transmission.AUTOMATIC,
                        "Super White", "/images/cars/innova-crysta.jpg", 7, base,
                        "The undisputed family MPV with legendary Toyota reliability."),
                car("Maruti Suzuki", "Swift", 2024, new BigDecimal("650000"), FuelType.PETROL, Transmission.MANUAL,
                        "Splendid Silver", "/images/cars/swift.jpg", 6, base,
                        "India's favourite hatchback - peppy, efficient and fun to drive."),
                car("Toyota", "Fortuner", 2023, new BigDecimal("4800000"), FuelType.DIESEL, Transmission.AUTOMATIC,
                        "Attitude Black", "/images/cars/fortuner.jpg", 5, base,
                        "The commanding full-size SUV with a muscular stance and 4x4 capability."),
                car("Mahindra", "Thar", 2023, new BigDecimal("1700000"), FuelType.DIESEL, Transmission.MANUAL,
                        "Napoli Black", "/images/cars/thar.jpg", 4, base,
                        "An iconic off-roader built for adventure, on and off the road."),
                car("Kia", "Seltos", 2024, new BigDecimal("1600000"), FuelType.PETROL, Transmission.AUTOMATIC,
                        "Pewter Olive", "/images/cars/seltos.jpg", 3, base,
                        "Feature-packed mid-size SUV with a bold design and premium cabin."),
                car("Tata", "Nexon EV", 2024, new BigDecimal("1450000"), FuelType.ELECTRIC, Transmission.AUTOMATIC,
                        "Pristine Blue", "/images/cars/nexon-ev.jpg", 2, base,
                        "India's best-selling electric SUV with a 465 km range and fast charging."),
                car("Hyundai", "Creta", 2024, new BigDecimal("1550000"), FuelType.PETROL, Transmission.MANUAL,
                        "Titan Grey", "/images/cars/creta.jpg", 1, base,
                        "India's favourite SUV - stylish, feature-rich and available in multiple powertrains."));
        carRepository.saveAll(cars);
        return true;
    }

    private Car car(String brand, String model, int year, BigDecimal price, FuelType fuel,
                    Transmission transmission, String color, String image, int hoursAgo,
                    LocalDateTime base, String description) {
        Car c = new Car();
        c.setBrand(brand);
        c.setModel(model);
        c.setYear(year);
        c.setPrice(price);
        c.setFuelType(fuel);
        c.setTransmission(transmission);
        c.setColor(color);
        c.setImageUrl(image);
        c.setDescription(description);
        c.setStatus(CarStatus.AVAILABLE);
        c.setCreatedAt(base.minusHours(hoursAgo));
        return c;
    }

    private void seedOrdersAndTestDrive() {
        User rahul = userRepository.findByEmail("rahul@example.com").orElse(null);
        User priya = userRepository.findByEmail("priya@example.com").orElse(null);
        Car hondaCity = carRepository.findByBrandIgnoreCaseAndModelIgnoreCase("Honda", "City").orElse(null);
        Car hector = carRepository.findByBrandIgnoreCaseAndModelIgnoreCase("MG", "Hector").orElse(null);
        Car swift = carRepository.findByBrandIgnoreCaseAndModelIgnoreCase("Maruti Suzuki", "Swift").orElse(null);
        Car thar = carRepository.findByBrandIgnoreCaseAndModelIgnoreCase("Mahindra", "Thar").orElse(null);
        if (rahul == null || priya == null || hondaCity == null || hector == null || swift == null || thar == null) {
            return;
        }

        Order delivered = new Order();
        delivered.setCar(hector);
        delivered.setCustomer(priya);
        delivered.setCustomerName(priya.getFullName());
        delivered.setCustomerPhone(priya.getPhone());
        delivered.setAddress("B-204, Shanti Apartments, Sector 62, Noida, Uttar Pradesh");
        delivered.setPaymentMethod(PaymentMethod.CARD);
        delivered.setTotalAmount(hector.getPrice());
        delivered.setStatus(OrderStatus.DELIVERED);
        delivered.setOrderDate(LocalDateTime.now().minusDays(10));
        orderRepository.save(delivered);
        hector.setStatus(CarStatus.SOLD);

        Order confirmed = new Order();
        confirmed.setCar(hondaCity);
        confirmed.setCustomer(rahul);
        confirmed.setCustomerName(rahul.getFullName());
        confirmed.setCustomerPhone(rahul.getPhone());
        confirmed.setAddress("12/3 Civil Lines, Near Clock Tower, Kanpur, Uttar Pradesh");
        confirmed.setPaymentMethod(PaymentMethod.UPI);
        confirmed.setTotalAmount(hondaCity.getPrice());
        confirmed.setStatus(OrderStatus.CONFIRMED);
        confirmed.setOrderDate(LocalDateTime.now().minusDays(3));
        orderRepository.save(confirmed);
        hondaCity.setStatus(CarStatus.SOLD);

        Order pending = new Order();
        pending.setCar(swift);
        pending.setCustomer(priya);
        pending.setCustomerName(priya.getFullName());
        pending.setCustomerPhone(priya.getPhone());
        pending.setAddress("88 Hazratganj Main Road, Lucknow, Uttar Pradesh");
        pending.setPaymentMethod(PaymentMethod.CASH);
        pending.setTotalAmount(swift.getPrice());
        pending.setStatus(OrderStatus.PENDING);
        pending.setOrderDate(LocalDateTime.now().minusDays(1));
        orderRepository.save(pending);

        carRepository.saveAll(List.of(hector, hondaCity));

        TestDrive testDrive = new TestDrive();
        testDrive.setCar(thar);
        testDrive.setCustomer(rahul);
        testDrive.setName(rahul.getFullName());
        testDrive.setPhone(rahul.getPhone());
        testDrive.setPreferredDate(LocalDate.now().plusDays(2));
        testDrive.setTimeSlot("10:00 AM - 12:00 PM");
        testDriveRepository.save(testDrive);
    }
}
