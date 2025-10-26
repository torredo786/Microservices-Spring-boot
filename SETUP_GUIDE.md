# Setup Guide - Spring Boot Microservices

## Prerequisites

Before starting, ensure you have the following installed:

- **Java 21** - [Download from Oracle](https://www.oracle.com/java/technologies/downloads/) or [OpenJDK](https://openjdk.org/)
- **Maven 3.6+** - [Download from Apache Maven](https://maven.apache.org/download.cgi)
- **Docker & Docker Compose** - [Download from Docker](https://www.docker.com/products/docker-desktop)
- **Git** - [Download from Git](https://git-scm.com/downloads)

## Step-by-Step Setup

### 1. Clone the Repository

```bash
git clone <your-repository-url>
cd spring-microservice-project
```

### 2. Verify Prerequisites

Check Java version:
```bash
java -version
# Should show Java 21
```

Check Maven:
```bash
mvn -version
# Should show Maven 3.6+
```

Check Docker:
```bash
docker --version
docker-compose --version
```

### 3. Database Setup

#### Option A: Using Docker (Recommended)
```bash
# Start PostgreSQL container
docker run -d --name microservices-postgres \
  -e POSTGRES_DB=microservices_db \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=Mdsaif@123 \
  -p 5432:5432 \
  postgres:15-alpine
```

#### Option B: Local PostgreSQL Installation
1. Install PostgreSQL on your system
2. Create database: `microservices_db`
3. Create user: `postgres` with password: `Mdsaif@123`
4. Update connection strings in `application.properties` files if needed

### 4. Start Services

#### Option A: Docker Compose (Recommended)

Start all services at once:
```bash
docker-compose up -d
```

Check service status:
```bash
docker-compose ps
```

View logs:
```bash
docker-compose logs -f
```

#### Option B: Manual Start (Development)

**Terminal 1 - Eureka Server:**
```bash
cd eureka-server
mvn clean package
mvn spring-boot:run
```

**Terminal 2 - API Gateway:**
```bash
cd api-gateway
mvn clean package
mvn spring-boot:run
```

**Terminal 3 - User Service:**
```bash
cd user-service
mvn clean package
mvn spring-boot:run
```

**Terminal 4 - Product Service:**
```bash
cd product-service
mvn clean package
mvn spring-boot:run
```

**Terminal 5 - Cart Service:**
```bash
cd cart-service
mvn clean package
mvn spring-boot:run
```

**Terminal 6 - Payment Service:**
```bash
cd payment-service
mvn clean package
mvn spring-boot:run
```

### 5. Verify Installation

1. **Check Eureka Dashboard:**
   - Open http://localhost:8761
   - Verify all services are registered

2. **Test API Gateway:**
   ```bash
   curl http://localhost:8080/api/users
   ```

3. **Test Individual Services:**
   ```bash
   # User Service
   curl http://localhost:8081/api/users
   
   # Product Service
   curl http://localhost:8082/api/products
   
   # Cart Service
   curl http://localhost:8083/api/cart/1
   
   # Payment Service
   curl http://localhost:8084/api/payments
   ```

## Development Workflow

### 1. Making Changes

1. **Edit code** in your preferred IDE
2. **Restart service** (if using manual start):
   ```bash
   # Stop service (Ctrl+C)
   # Restart
   mvn spring-boot:run
   ```

3. **For Docker Compose:**
   ```bash
   # Rebuild and restart specific service
   docker-compose up --build [service-name]
   
   # Or restart all
   docker-compose down
   docker-compose up --build
   ```

### 2. Testing Changes

1. **Unit Tests:**
   ```bash
   mvn test
   ```

2. **Integration Tests:**
   ```bash
   # Test API endpoints
   curl -X POST http://localhost:8080/api/users \
     -H "Content-Type: application/json" \
     -d '{"username":"test","email":"test@example.com","password":"password"}'
   ```

### 3. Debugging

1. **Check service logs:**
   ```bash
   # Docker Compose
   docker-compose logs [service-name]
   
   # Manual start
   # Logs appear in terminal
   ```

2. **Check Eureka registration:**
   - Visit http://localhost:8761
   - Verify services are registered and UP

3. **Database queries:**
   ```bash
   # Connect to PostgreSQL
   docker exec -it microservices-postgres psql -U postgres -d microservices_db
   
   # List tables
   \dt
   
   # Query data
   SELECT * FROM users;
   ```

## Troubleshooting

### Common Issues

#### 1. Port Already in Use
```bash
# Find process using port
netstat -ano | findstr :8080

# Kill process (Windows)
taskkill /PID <PID> /F

# Kill process (Linux/Mac)
kill -9 <PID>
```

#### 2. Database Connection Issues
```bash
# Check if PostgreSQL is running
docker ps | grep postgres

# Restart PostgreSQL
docker restart microservices-postgres
```

#### 3. Service Registration Issues
- Check Eureka server is running on port 8761
- Verify service configuration in `application.properties`
- Check network connectivity between services

#### 4. Maven Build Issues
```bash
# Clean and rebuild
mvn clean install

# Skip tests
mvn clean install -DskipTests
```

#### 5. Docker Issues
```bash
# Clean up Docker
docker-compose down -v
docker system prune -a

# Rebuild from scratch
docker-compose up --build
```

### Performance Optimization

#### 1. JVM Settings
Add to `application.properties`:
```properties
# Increase heap size
-Xms512m -Xmx1024m

# Enable GC logging
-XX:+PrintGCDetails -XX:+PrintGCTimeStamps
```

#### 2. Database Optimization
```properties
# Connection pool settings
spring.datasource.hikari.maximum-pool-size=20
spring.datasource.hikari.minimum-idle=5
```

#### 3. Service Discovery
```properties
# Faster service discovery
eureka.instance.lease-renewal-interval-in-seconds=10
eureka.instance.lease-expiration-duration-in-seconds=30
```

## Production Deployment

### 1. Environment Variables
```bash
export SPRING_PROFILES_ACTIVE=prod
export DATABASE_URL=jdbc:postgresql://prod-db:5432/microservices_db
export DATABASE_USERNAME=prod_user
export DATABASE_PASSWORD=secure_password
```

### 2. Docker Production
```bash
# Build production images
docker-compose -f docker-compose.prod.yml build

# Deploy to production
docker-compose -f docker-compose.prod.yml up -d
```

### 3. Monitoring Setup
- Configure Spring Boot Actuator endpoints
- Set up health checks
- Implement distributed tracing
- Add metrics collection

## Next Steps

1. **Add Authentication:** Implement JWT-based authentication
2. **Add Monitoring:** Set up Prometheus and Grafana
3. **Add Logging:** Implement centralized logging with ELK stack
4. **Add Testing:** Write comprehensive tests
5. **Add CI/CD:** Set up automated deployment pipelines

## Support

If you encounter issues:

1. Check the logs for error messages
2. Verify all prerequisites are installed
3. Ensure ports are not in use
4. Check database connectivity
5. Open an issue in the repository with detailed error information



