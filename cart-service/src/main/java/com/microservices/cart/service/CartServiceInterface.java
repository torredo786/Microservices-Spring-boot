package com.microservices.cart.service;

import com.microservices.cart.dto.CartResponse;
import com.microservices.cart.dto.CartItemRequest;

public interface CartServiceInterface {
    
    CartResponse getOrCreateCart(Long userId);
    
    CartResponse addItemToCart(Long userId, Long productId, String productName, Double price, Integer quantity);
    
    CartResponse updateItemQuantity(Long userId, Long productId, Integer quantity);
    
    CartResponse removeItemFromCart(Long userId, Long productId);
    
    CartResponse clearCart(Long userId);
    
    CartResponse getCart(Long userId);
    
    void deactivateCart(Long userId);
}



