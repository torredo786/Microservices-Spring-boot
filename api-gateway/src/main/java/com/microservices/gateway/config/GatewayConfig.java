package com.microservices.gateway.config;

import org.springframework.cloud.gateway.route.RouteLocator;
import org.springframework.cloud.gateway.route.builder.RouteLocatorBuilder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class GatewayConfig {

    @Bean
    public RouteLocator customRouteLocator(RouteLocatorBuilder builder) {
        return builder.routes()
                // User Service Routes
                .route("user-service", r -> r.path("/api/users/**")
                        .uri("lb://user-service"))
                
                // Product Service Routes
                .route("product-service", r -> r.path("/api/products/**")
                        .uri("lb://product-service"))
                
                // Cart Service Routes
                .route("cart-service", r -> r.path("/api/cart/**")
                        .uri("lb://cart-service"))
                
                // Payment Service Routes
                .route("payment-service", r -> r.path("/api/payments/**")
                        .uri("lb://payment-service"))
                
                .build();
    }
}

