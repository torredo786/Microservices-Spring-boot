# Project Structure

```
spring-microservice-project/
├── eureka-server/                    # Service Discovery Server
│   ├── src/main/java/
│   │   └── com/microservices/eureka/
│   │       └── EurekaServerApplication.java
│   ├── src/main/resources/
│   │   └── application.properties
│   └── pom.xml
│
├── api-gateway/                      # API Gateway
│   ├── src/main/java/
│   │   └── com/microservices/gateway/
│   │       ├── GatewayApplication.java
│   │       └── config/
│   │           └── GatewayConfig.java
│   ├── src/main/resources/
│   │   └── application.properties
│   └── pom.xml
│
├── user-service/                     # User Management Service
│   ├── src/main/java/
│   │   └── com/microservices/user/
│   │       ├── UserServiceApplication.java
│   │       ├── controller/
│   │       │   └── UserController.java
│   │       ├── model/
│   │       │   └── User.java
│   │       ├── repository/
│   │       │   └── UserRepository.java
│   │       └── service/
│   │           └── UserService.java
│   ├── src/main/resources/
│   │   └── application.properties
│   └── pom.xml
│
├── product-service/                  # Product Management Service
│   ├── src/main/java/
│   │   └── com/microservices/product/
│   │       ├── ProductServiceApplication.java
│   │       ├── controller/
│   │       │   └── ProductController.java
│   │       ├── model/
│   │       │   └── Product.java
│   │       ├── repository/
│   │       │   └── ProductRepository.java
│   │       └── service/
│   │           └── ProductService.java
│   ├── src/main/resources/
│   │   └── application.properties
│   └── pom.xml
│
├── cart-service/                     # Shopping Cart Service
│   ├── src/main/java/
│   │   └── com/microservices/cart/
│   │       ├── CartServiceApplication.java
│   │       ├── controller/
│   │       │   └── CartController.java
│   │       ├── model/
│   │       │   ├── Cart.java
│   │       │   └── CartItem.java
│   │       ├── repository/
│   │       │   └── CartRepository.java
│   │       └── service/
│   │           └── CartService.java
│   ├── src/main/resources/
│   │   └── application.properties
│   └── pom.xml
│
├── payment-service/                  # Payment Processing Service
│   ├── src/main/java/
│   │   └── com/microservices/payment/
│   │       ├── PaymentServiceApplication.java
│   │       ├── controller/
│   │       │   └── PaymentController.java
│   │       ├── model/
│   │       │   └── Payment.java
│   │       ├── repository/
│   │       │   └── PaymentRepository.java
│   │       └── service/
│   │           └── PaymentService.java
│   ├── src/main/resources/
│   │   └── application.properties
│   └── pom.xml
│
├── docker-compose.yml               # Docker orchestration
├── docker-compose.dev.yml          # Development environment
└── README.md                        # Project documentation
```

