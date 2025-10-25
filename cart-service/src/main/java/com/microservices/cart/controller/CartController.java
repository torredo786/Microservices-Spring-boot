package com.microservices.cart.controller;

import com.microservices.cart.dto.CartItemRequest;
import com.microservices.cart.dto.CartResponse;
import com.microservices.cart.service.CartServiceInterface;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/cart")
@RequiredArgsConstructor
public class CartController {
    
    private final CartServiceInterface cartService;
    
    @GetMapping("/{userId}")
    public ResponseEntity<CartResponse> getCart(@PathVariable Long userId) {
        CartResponse cart = cartService.getCart(userId);
        return ResponseEntity.ok(cart);
    }
    
    @PostMapping("/{userId}/items")
    public ResponseEntity<CartResponse> addItemToCart(
            @PathVariable Long userId,
            @Valid @RequestBody CartItemRequest cartItemRequest) {
        
        CartResponse cart = cartService.addItemToCart(
            userId, 
            cartItemRequest.getProductId(), 
            cartItemRequest.getProductName(), 
            cartItemRequest.getPrice().doubleValue(), 
            cartItemRequest.getQuantity()
        );
        return ResponseEntity.ok(cart);
    }
    
    @PutMapping("/{userId}/items/{productId}")
    public ResponseEntity<CartResponse> updateItemQuantity(
            @PathVariable Long userId,
            @PathVariable Long productId,
            @RequestParam Integer quantity) {
        
        CartResponse cart = cartService.updateItemQuantity(userId, productId, quantity);
        return ResponseEntity.ok(cart);
    }
    
    @DeleteMapping("/{userId}/items/{productId}")
    public ResponseEntity<CartResponse> removeItemFromCart(
            @PathVariable Long userId,
            @PathVariable Long productId) {
        
        CartResponse cart = cartService.removeItemFromCart(userId, productId);
        return ResponseEntity.ok(cart);
    }
    
    @DeleteMapping("/{userId}")
    public ResponseEntity<CartResponse> clearCart(@PathVariable Long userId) {
        CartResponse cart = cartService.clearCart(userId);
        return ResponseEntity.ok(cart);
    }
    
    @PostMapping("/{userId}/checkout")
    public ResponseEntity<Void> checkout(@PathVariable Long userId) {
        cartService.deactivateCart(userId);
        return ResponseEntity.ok().build();
    }
}
