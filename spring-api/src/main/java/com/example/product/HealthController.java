package com.example.product;

import java.util.Map;
import org.springframework.web.bind.annotation.*;

@RestController
public class HealthController {
    private final ProductRepository products;
    public HealthController(ProductRepository products) { this.products = products; }

    @GetMapping("/api/health")
    public Map<String, Object> health() {
        return Map.of("status", "ok", "products", products.count());
    }
}
