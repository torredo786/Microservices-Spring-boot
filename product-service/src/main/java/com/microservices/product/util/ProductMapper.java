package com.microservices.product.util;

import com.microservices.product.dto.ProductRequest;
import com.microservices.product.dto.ProductResponse;
import com.microservices.product.dto.ProductUpdateRequest;
import com.microservices.product.model.Product;
import org.springframework.stereotype.Component;

@Component
public class ProductMapper {
    
    public Product toEntity(ProductRequest productRequest) {
        Product product = new Product();
        product.setName(productRequest.getName());
        product.setDescription(productRequest.getDescription());
        product.setPrice(productRequest.getPrice());
        product.setStock(productRequest.getStock());
        product.setCategory(productRequest.getCategory());
        product.setBrand(productRequest.getBrand());
        product.setSku(productRequest.getSku());
        product.setImageUrl(productRequest.getImageUrl());
        product.setIsActive(true);
        return product;
    }
    
    public ProductResponse toResponse(Product product) {
        ProductResponse response = new ProductResponse();
        response.setId(product.getId());
        response.setName(product.getName());
        response.setDescription(product.getDescription());
        response.setPrice(product.getPrice());
        response.setStock(product.getStock());
        response.setCategory(product.getCategory());
        response.setBrand(product.getBrand());
        response.setSku(product.getSku());
        response.setImageUrl(product.getImageUrl());
        response.setIsActive(product.getIsActive());
        response.setCreatedAt(product.getCreatedAt());
        response.setUpdatedAt(product.getUpdatedAt());
        return response;
    }
    
    public void updateEntity(Product product, ProductUpdateRequest updateRequest) {
        product.setName(updateRequest.getName());
        product.setDescription(updateRequest.getDescription());
        product.setPrice(updateRequest.getPrice());
        product.setStock(updateRequest.getStock());
        product.setCategory(updateRequest.getCategory());
        product.setBrand(updateRequest.getBrand());
        product.setImageUrl(updateRequest.getImageUrl());
        product.setIsActive(updateRequest.getIsActive());
    }
}



