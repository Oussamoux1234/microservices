package com.microservices.userservice.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/users")
public class UserController {

    @GetMapping
    public List<Map<String, String>> getUsers() {
        return List.of(
            Map.of("id", "1", "name", "Oussama", "email", "oussama@example.com"),
            Map.of("id", "2", "name", "Yuno", "email", "yuno@example.com")
        );
    }

    @GetMapping("/{id}")
    public Map<String, String> getUser(@PathVariable String id) {
        return Map.of(
            "id", id, 
            "name", "User-" + id,
            "email", "user" + id + "@example.com"
        );
    }
}
