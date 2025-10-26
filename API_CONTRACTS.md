# API Contracts Documentation

## Overview
This document describes the REST API contracts for all microservices in the Spring Boot microservices architecture.

## Base URLs
- **API Gateway**: `http://localhost:8080`
- **Eureka Server**: `http://localhost:8761`
- **User Service**: `http://localhost:8081`
- **Product Service**: `http://localhost:8082`
- **Cart Service**: `http://localhost:8083`
- **Payment Service**: `http://localhost:8084`

---

## 1. User Service API

### Base Path: `/api/users`

#### Get All Users
- **GET** `/api/users`
- **Response**: `200 OK`
```json
[
  {
    "id": 1,
    "username": "john_doe",
    "email": "john@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "phoneNumber": "+1234567890",
    "createdAt": "2024-01-01T10:00:00",
    "updatedAt": "2024-01-01T10:00:00"
  }
]
```

#### Get User by ID
- **GET** `/api/users/{id}`
- **Response**: `200 OK` or `404 Not Found`

#### Get User by Username
- **GET** `/api/users/username/{username}`
- **Response**: `200 OK` or `404 Not Found`

#### Get User by Email
- **GET** `/api/users/email/{email}`
- **Response**: `200 OK` or `404 Not Found`

#### Create User
- **POST** `/api/users`
- **Request Body**:
```json
{
  "username": "jane_doe",
  "email": "jane@example.com",
  "password": "password123",
  "firstName": "Jane",
  "lastName": "Doe",
  "phoneNumber": "+1234567891"
}
```
- **Response**: `201 Created` or `400 Bad Request`

#### Update User
- **PUT** `/api/users/{id}`
- **Request Body**: Same as create user
- **Response**: `200 OK` or `404 Not Found`

#### Delete User
- **DELETE** `/api/users/{id}`
- **Response**: `204 No Content` or `404 Not Found`

---

## 2. Product Service API

### Base Path: `/api/products`

#### Get All Products
- **GET** `/api/products`
- **Response**: `200 OK`

#### Get Active Products
- **GET** `/api/products/active`
- **Response**: `200 OK`

#### Get Product by ID
- **GET** `/api/products/{id}`
- **Response**: `200 OK` or `404 Not Found`

#### Get Product by SKU
- **GET** `/api/products/sku/{sku}`
- **Response**: `200 OK` or `404 Not Found`

#### Get Products by Category
- **GET** `/api/products/category/{category}`
- **Response**: `200 OK`

#### Get Products by Brand
- **GET** `/api/products/brand/{brand}`
- **Response**: `200 OK`

#### Search Products
- **GET** `/api/products/search?q={searchTerm}`
- **Response**: `200 OK`

#### Get Products by Price Range
- **GET** `/api/products/price-range?minPrice={min}&maxPrice={max}`
- **Response**: `200 OK`

#### Get In-Stock Products
- **GET** `/api/products/in-stock`
- **Response**: `200 OK`

#### Create Product
- **POST** `/api/products`
- **Request Body**:
```json
{
  "name": "Laptop",
  "description": "High-performance laptop",
  "price": 999.99,
  "stock": 50,
  "category": "Electronics",
  "brand": "TechBrand",
  "sku": "LAPTOP-001",
  "imageUrl": "https://example.com/laptop.jpg"
}
```
- **Response**: `201 Created` or `400 Bad Request`

#### Update Product
- **PUT** `/api/products/{id}`
- **Request Body**: Same as create product
- **Response**: `200 OK` or `404 Not Found`

#### Update Stock
- **PUT** `/api/products/{id}/stock?quantity={quantity}`
- **Response**: `200 OK` or `400 Bad Request`

#### Delete Product
- **DELETE** `/api/products/{id}`
- **Response**: `204 No Content` or `404 Not Found`

---

## 3. Cart Service API

### Base Path: `/api/cart`

#### Get Cart
- **GET** `/api/cart/{userId}`
- **Response**: `200 OK` or `404 Not Found`

#### Add Item to Cart
- **POST** `/api/cart/{userId}/items`
- **Query Parameters**:
  - `productId`: Long
  - `productName`: String
  - `price`: BigDecimal
  - `quantity`: Integer
- **Response**: `200 OK` or `400 Bad Request`

#### Update Item Quantity
- **PUT** `/api/cart/{userId}/items/{productId}?quantity={quantity}`
- **Response**: `200 OK` or `400 Bad Request`

#### Remove Item from Cart
- **DELETE** `/api/cart/{userId}/items/{productId}`
- **Response**: `200 OK` or `400 Bad Request`

#### Clear Cart
- **DELETE** `/api/cart/{userId}`
- **Response**: `204 No Content` or `400 Bad Request`

#### Checkout Cart
- **POST** `/api/cart/{userId}/checkout`
- **Response**: `200 OK` or `400 Bad Request`

---

## 4. Payment Service API

### Base Path: `/api/payments`

#### Create Payment
- **POST** `/api/payments`
- **Query Parameters**:
  - `userId`: Long
  - `orderId`: String
  - `amount`: BigDecimal
  - `method`: PaymentMethod (CREDIT_CARD, DEBIT_CARD, PAYPAL, BANK_TRANSFER, CASH_ON_DELIVERY)
- **Response**: `201 Created` or `400 Bad Request`

#### Process Payment
- **POST** `/api/payments/{id}/process`
- **Response**: `200 OK` or `400 Bad Request`

#### Cancel Payment
- **POST** `/api/payments/{id}/cancel`
- **Response**: `200 OK` or `400 Bad Request`

#### Refund Payment
- **POST** `/api/payments/{id}/refund?reason={reason}`
- **Response**: `200 OK` or `400 Bad Request`

#### Get Payment by ID
- **GET** `/api/payments/{id}`
- **Response**: `200 OK` or `404 Not Found`

#### Get Payments by User
- **GET** `/api/payments/user/{userId}`
- **Response**: `200 OK`

#### Get Payments by Status
- **GET** `/api/payments/status/{status}`
- **Response**: `200 OK`

#### Get Payments by Date Range
- **GET** `/api/payments/date-range?startDate={start}&endDate={end}`
- **Response**: `200 OK`

#### Get User Payments by Date Range
- **GET** `/api/payments/user/{userId}/date-range?startDate={start}&endDate={end}`
- **Response**: `200 OK`

#### Get Payment Analytics
- **GET** `/api/payments/analytics?status={status}&startDate={start}&endDate={end}`
- **Response**: `200 OK`

---

## 5. API Gateway Routes

The API Gateway routes requests to the appropriate microservices:

- `/api/users/**` → User Service (port 8081)
- `/api/products/**` → Product Service (port 8082)
- `/api/cart/**` → Cart Service (port 8083)
- `/api/payments/**` → Payment Service (port 8084)

---

## 6. Error Responses

All services return consistent error responses:

```json
{
  "timestamp": "2024-01-01T10:00:00",
  "status": 400,
  "error": "Bad Request",
  "message": "Error description",
  "path": "/api/endpoint"
}
```

---

## 7. Common HTTP Status Codes

- `200 OK` - Successful GET, PUT requests
- `201 Created` - Successful POST requests
- `204 No Content` - Successful DELETE requests
- `400 Bad Request` - Invalid request data
- `404 Not Found` - Resource not found
- `500 Internal Server Error` - Server error

---

## 8. Authentication & Authorization

Currently, the services do not implement authentication. For production use, consider implementing:

- JWT tokens for authentication
- OAuth2 for authorization
- API key-based authentication
- Role-based access control (RBAC)



