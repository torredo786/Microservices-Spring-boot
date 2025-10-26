# Spring Boot Microservices Project

A comprehensive, production-ready Spring Boot microservices implementation with service discovery, API gateway, and Docker orchestration.

## 🏗️ Architecture

This project implements a microservices architecture with the following components:

- **Eureka Discovery Server** (Port 8761) - Service registration and discovery
- **API Gateway** (Port 8080) - Central entry point with routing and load balancing
- **User Service** (Port 8081) - User management and authentication
- **Product Service** (Port 8082) - Product catalog and inventory management
- **Cart Service** (Port 8083) - Shopping cart management
- **Payment Service** (Port 8084) - Payment processing and transaction management

## 🚀 Quick Start

### Prerequisites

- Java 21
- Maven 3.6+
- Docker & Docker Compose
- PostgreSQL (or use Docker)

### Option 1: Docker Compose (Recommended)

1. **Clone and navigate to the project:**
   ```bash
   git clone <repository-url>
   cd spring-microservice-project
   ```

2. **Start all services with Docker Compose:**
   ```bash
   docker-compose up -d
   ```

3. **Verify services are running:**
   ```bash
   docker-compose ps
   ```

4. **Access the services:**
   - Eureka Dashboard: http://localhost:8761
   - API Gateway: http://localhost:8080
   - User Service: http://localhost:8081
   - Product Service: http://localhost:8082
   - Cart Service: http://localhost:8083
   - Payment Service: http://localhost:8084

### Option 2: Local Development

1. **Start PostgreSQL:**
   ```bash
   docker run -d --name postgres -e POSTGRES_DB=microservices_db -e POSTGRES_USER=postgres -e POSTGRES_PASSWORD=Mdsaif@123 -p 5432:5432 postgres:15-alpine
   ```

2. **Start Eureka Server:**
   ```bash
   cd eureka-server
   mvn spring-boot:run
   ```

3. **Start API Gateway:**
   ```bash
   cd api-gateway
   mvn spring-boot:run
   ```

4. **Start Microservices (in separate terminals):**
   ```bash
   # User Service
   cd user-service && mvn spring-boot:run
   
   # Product Service
   cd product-service && mvn spring-boot:run
   
   # Cart Service
   cd cart-service && mvn spring-boot:run
   
   # Payment Service
   cd payment-service && mvn spring-boot:run
   ```

## 📋 API Endpoints

### User Service (`/api/users`)
- `GET /api/users` - Get all users
- `GET /api/users/{id}` - Get user by ID
- `POST /api/users` - Create user
- `PUT /api/users/{id}` - Update user
- `DELETE /api/users/{id}` - Delete user

### Product Service (`/api/products`)
- `GET /api/products` - Get all products
- `GET /api/products/{id}` - Get product by ID
- `POST /api/products` - Create product
- `PUT /api/products/{id}` - Update product
- `GET /api/products/search?q={term}` - Search products

### Cart Service (`/api/cart`)
- `GET /api/cart/{userId}` - Get user's cart
- `POST /api/cart/{userId}/items` - Add item to cart
- `PUT /api/cart/{userId}/items/{productId}` - Update item quantity
- `DELETE /api/cart/{userId}/items/{productId}` - Remove item from cart

### Payment Service (`/api/payments`)
- `POST /api/payments` - Create payment
- `POST /api/payments/{id}/process` - Process payment
- `GET /api/payments/{id}` - Get payment details
- `GET /api/payments/user/{userId}` - Get user payments

## 🧪 Testing the Services

### 1. Create a User
```bash
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "email": "john@example.com",
    "password": "password123",
    "firstName": "John",
    "lastName": "Doe"
  }'
```

### 2. Create a Product
```bash
curl -X POST http://localhost:8080/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Laptop",
    "description": "High-performance laptop",
    "price": 999.99,
    "stock": 50,
    "category": "Electronics",
    "brand": "TechBrand",
    "sku": "LAPTOP-001"
  }'
```

### 3. Add Item to Cart
```bash
curl -X POST "http://localhost:8080/api/cart/1/items?productId=1&productName=Laptop&price=999.99&quantity=1"
```

### 4. Create Payment
```bash
curl -X POST "http://localhost:8080/api/payments?userId=1&orderId=ORDER-001&amount=999.99&method=CREDIT_CARD"
```

## 🐳 Docker Commands

### Build and Start All Services
```bash
docker-compose up --build
```

### Start Specific Service
```bash
docker-compose up eureka-server
```

### View Logs
```bash
docker-compose logs -f [service-name]
```

### Stop All Services
```bash
docker-compose down
```

### Clean Up (Remove volumes)
```bash
docker-compose down -v
```

## 🔧 Configuration

### Database Configuration
The services are configured to use PostgreSQL. Update the database connection in each service's `application.properties`:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/microservices_db
spring.datasource.username=postgres
spring.datasource.password=Mdsaif@123
```

### Service Discovery
All services register with Eureka Server at `http://localhost:8761`. The API Gateway uses service discovery for routing.

### Load Balancing
Spring Cloud LoadBalancer is configured for automatic load balancing between service instances.

## 📁 Project Structure

```
spring-microservice-project/
├── eureka-server/          # Service Discovery
├── api-gateway/            # API Gateway
├── user-service/           # User Management
├── product-service/        # Product Management
├── cart-service/           # Shopping Cart
├── payment-service/        # Payment Processing
├── docker-compose.yml      # Docker orchestration
├── API_CONTRACTS.md        # API documentation
└── README.md              # This file
```

## 🚀 Production Considerations

### Security
- Implement JWT authentication
- Add API rate limiting
- Use HTTPS in production
- Implement proper CORS configuration

### Monitoring
- Add Spring Boot Actuator for health checks
- Implement distributed tracing with Zipkin
- Add metrics collection with Micrometer
- Set up centralized logging

### Scalability
- Configure multiple service instances
- Implement database connection pooling
- Add caching with Redis
- Use message queues for async processing

### Deployment
- Use Kubernetes for orchestration
- Implement CI/CD pipelines
- Add health checks and readiness probes
- Configure proper resource limits

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Troubleshooting

### Common Issues

1. **Port conflicts**: Ensure ports 8080-8084 and 8761 are available
2. **Database connection**: Verify PostgreSQL is running and accessible
3. **Service registration**: Check Eureka dashboard at http://localhost:8761
4. **Docker issues**: Try `docker-compose down -v` and restart

### Logs
Check service logs for detailed error information:
```bash
docker-compose logs [service-name]
```

## 📞 Support

For questions and support, please open an issue in the repository.



