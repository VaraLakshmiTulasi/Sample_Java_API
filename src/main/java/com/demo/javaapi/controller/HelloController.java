package com.demo.javaapi.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

    @GetMapping("/health")
    public String health() {
        return "UP";
    }

    @GetMapping("/hello")
    public String hello() {
        return "Hello from Java Spring Boot API";
    }
}

