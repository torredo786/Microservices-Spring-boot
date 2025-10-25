package com.microservices.product.service;

import com.microservices.product.dto.ProductRequest;
import com.microservices.product.dto.ProductResponse;
import com.microservices.product.dto.ProductUpdateRequest;
import com.microservices.product.dto.StockUpdateRequest;
import com.microservices.product.exception.InsufficientStockException;
import com.microservices.product.exception.ProductAlreadyExistsException;
import com.microservices.product.exception.ProductNotFoundException;
import com.microservices.product.model.Product;
import com.microservices.product.repository.ProductRepositoryInterface;
import com.microservices.product.util.ProductMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class ProductService implements ProductServiceInterface {
    
    private final ProductRepositoryInterface productRepository;
    private final ProductMapper productMapper;
    
    public List<ProductResponse> getAllProducts() {
        return productRepository.findAll()
                .stream()
                .map(productMapper::toResponse)
                .collect(Collectors.toList());
    }
    
    public List<ProductResponse> getActiveProducts() {
        return productRepository.findByIsActiveTrue()
                .stream()
                .map(productMapper::toResponse)
                .collect(Collectors.toList());
    }
    
    public ProductResponse getProductById(Long id) {
        Product product = productRepository.findById(id)
                .orElseThrow(() -> new ProductNotFoundException("Product not found with id: " + id));
        return productMapper.toResponse(product);
    }
    
    public ProductResponse getProductBySku(String sku) {
        Product product = productRepository.findBySku(sku)
                .orElseThrow(() -> new ProductNotFoundException("Product not found with SKU: " + sku));
        return productMapper.toResponse(product);
    }
    
    public List<ProductResponse> getProductsByCategory(String category) {
        return productRepository.findByCategory(category)
                .stream()
                .map(productMapper::toResponse)
                .collect(Collectors.toList());
    }
    
    public List<ProductResponse> getProductsByBrand(String brand) {
        return productRepository.findByBrand(brand)
                .stream()
                .map(productMapper::toResponse)
                .collect(Collectors.toList());
    }
    
    public List<ProductResponse> searchProducts(String searchTerm) {
        return productRepository.findByNameContainingOrDescriptionContaining(searchTerm)
                .stream()
                .map(productMapper::toResponse)
                .collect(Collectors.toList());
    }
    
    public List<ProductResponse> getProductsByPriceRange(BigDecimal minPrice, BigDecimal maxPrice) {
        return productRepository.findByPriceBetween(minPrice, maxPrice)
                .stream()
                .map(productMapper::toResponse)
                .collect(Collectors.toList());
    }
    
    public List<ProductResponse> getInStockProducts() {
        return productRepository.findInStockProducts()
                .stream()
                .map(productMapper::toResponse)
                .collect(Collectors.toList());
    }
    
    public ProductResponse createProduct(ProductRequest productRequest) {
        if (productRepository.findBySku(productRequest.getSku()).isPresent()) {
            throw new ProductAlreadyExistsException("Product with SKU " + productRequest.getSku() + " already exists");
        }
        
        Product product = productMapper.toEntity(productRequest);
        Product savedProduct = productRepository.save(product);
        return productMapper.toResponse(savedProduct);
    }
    
    public ProductResponse updateProduct(Long id, ProductUpdateRequest updateRequest) {
        Product product = productRepository.findById(id)
                .orElseThrow(() -> new ProductNotFoundException("Product not found with id: " + id));
        
        productMapper.updateEntity(product, updateRequest);
        Product updatedProduct = productRepository.save(product);
        return productMapper.toResponse(updatedProduct);
    }
    
    public void deleteProduct(Long id) {
        if (!productRepository.existsById(id)) {
            throw new ProductNotFoundException("Product not found with id: " + id);
        }
        productRepository.deleteById(id);
    }
    
    public ProductResponse updateStock(Long id, StockUpdateRequest stockRequest) {
        Product product = productRepository.findById(id)
                .orElseThrow(() -> new ProductNotFoundException("Product not found with id: " + id));
        
        if (product.getStock() < stockRequest.getQuantity()) {
            throw new InsufficientStockException("Insufficient stock. Available: " + product.getStock() + ", Requested: " + stockRequest.getQuantity());
        }
        
        product.setStock(product.getStock() - stockRequest.getQuantity());
        Product updatedProduct = productRepository.save(product);
        return productMapper.toResponse(updatedProduct);
    }
}
