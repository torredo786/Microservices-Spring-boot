# Spring Boot Microservices Architecture

## High-Level Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                        Client Applications                      │
│                    (Web, Mobile, Desktop)                      │
└─────────────────────┬───────────────────────────────────────────┘
                      │
┌─────────────────────▼───────────────────────────────────────────┐
│                    API Gateway                                  │
│              (Spring Cloud Gateway)                            │
│              - Routing & Load Balancing                        │
│              - Authentication & Authorization                  │
│              - Rate Limiting & Caching                        │
└─────────────────────┬───────────────────────────────────────────┘
                      │
        ┌─────────────┼─────────────┐
        │             │             │
┌───────▼──────┐ ┌───▼──────┐ ┌────▼─────┐
│   Eureka     │ │  User    │ │ Product  │
│  Discovery   │ │ Service  │ │ Service  │
│   Server     │ │          │ │          │
└──────────────┘ └──────────┘ └──────────┘
        │             │             │
        │             │             │
┌───────▼──────┐ ┌───▼──────┐ ┌────▼─────┐
│   Cart       │ │ Payment  │ │ Database │
│   Service    │ │ Service  │ │ (PostgreSQL)│
└──────────────┘ └──────────┘ └──────────┘
```

## Tech Stack

- **Framework**: Spring Boot 3.5.7
- **Java Version**: 21
- **Service Discovery**: Netflix Eureka Server
- **API Gateway**: Spring Cloud Gateway
- **Load Balancing**: Spring Cloud LoadBalancer
- **Database**: PostgreSQL
- **ORM**: Spring Data JPA
- **Containerization**: Docker & Docker Compose
- **Build Tool**: Maven

## Microservices Overview

1. **Eureka Discovery Server** (Port 8761)
   - Service registration and discovery
   - Health monitoring

2. **API Gateway** (Port 8080)
   - Central entry point
   - Request routing
   - Authentication/Authorization
   - Load balancing

3. **User Service** (Port 8081)
   - User management
   - Authentication
   - User profiles

4. **Product Service** (Port 8082)
   - Product catalog
   - Inventory management
   - Product search

5. **Cart Service** (Port 8083)
   - Shopping cart management
   - Cart operations

6. **Payment Service** (Port 8084)
   - Payment processing
   - Transaction management
   - Payment history

