package com.microservices.productservice.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/produits")
public class ProductController {

    @GetMapping
    public List<Map<String, String>> getProducts() {
        return List.of(
            Map.of("id", "p1", "name", "Laptop", "price", "999.99"),
            Map.of("id", "p2", "name", "Phone", "price", "599.99")
        );
    }
}
