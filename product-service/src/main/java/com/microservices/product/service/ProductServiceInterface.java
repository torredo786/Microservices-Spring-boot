package com.microservices.product.service;

import com.microservices.product.dto.ProductRequest;
import com.microservices.product.dto.ProductResponse;
import com.microservices.product.dto.ProductUpdateRequest;
import com.microservices.product.dto.StockUpdateRequest;

import java.math.BigDecimal;
import java.util.List;

public interface ProductServiceInterface {
    
    List<ProductResponse> getAllProducts();
    
    List<ProductResponse> getActiveProducts();
    
    ProductResponse getProductById(Long id);
    
    ProductResponse getProductBySku(String sku);
    
    List<ProductResponse> getProductsByCategory(String category);
    
    List<ProductResponse> getProductsByBrand(String brand);
    
    List<ProductResponse> searchProducts(String searchTerm);
    
    List<ProductResponse> getProductsByPriceRange(BigDecimal minPrice, BigDecimal maxPrice);
    
    List<ProductResponse> getInStockProducts();
    
    ProductResponse createProduct(ProductRequest productRequest);
    
    ProductResponse updateProduct(Long id, ProductUpdateRequest updateRequest);
    
    void deleteProduct(Long id);
    
    ProductResponse updateStock(Long id, StockUpdateRequest stockRequest);
}



