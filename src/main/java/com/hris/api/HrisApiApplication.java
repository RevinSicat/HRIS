package com.hris.api;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.ConfigurationPropertiesScan;

@SpringBootApplication
@ConfigurationPropertiesScan(basePackages = "com.hris")
public class HrisApiApplication {
    public static void main(String[] args) {
        SpringApplication.run(HrisApiApplication.class, args);
    }
}