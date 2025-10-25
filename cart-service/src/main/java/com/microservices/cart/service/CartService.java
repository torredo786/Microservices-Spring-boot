package com.microservices.cart.service;

import com.microservices.cart.dto.CartItemRequest;
import com.microservices.cart.dto.CartResponse;
import com.microservices.cart.exception.CartNotFoundException;
import com.microservices.cart.exception.CartItemNotFoundException;
import com.microservices.cart.model.Cart;
import com.microservices.cart.model.CartItem;
import com.microservices.cart.repository.CartRepositoryInterface;
import com.microservices.cart.util.CartMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional
public class CartService implements CartServiceInterface {
    
    private final CartRepositoryInterface cartRepository;
    private final CartMapper cartMapper;
    
    public CartResponse getOrCreateCart(Long userId) {
        Optional<Cart> existingCart = cartRepository.findByUserIdAndIsActiveTrue(userId);
        Cart cart = existingCart.orElseGet(() -> createNewCart(userId));
        return cartMapper.toResponse(cart);
    }
    
    private Cart createNewCart(Long userId) {
        Cart cart = new Cart();
        cart.setUserId(userId);
        cart.setIsActive(true);
        cart.setTotalAmount(BigDecimal.ZERO);
        cart.setItemCount(0);
        return cartRepository.save(cart);
    }
    
    public CartResponse addItemToCart(Long userId, Long productId, String productName, Double price, Integer quantity) {
        Cart cart = getOrCreateCartEntity(userId);
        
        // Check if item already exists in cart
        Optional<CartItem> existingItem = cart.getItems().stream()
                .filter(item -> item.getProductId().equals(productId))
                .findFirst();
        
        if (existingItem.isPresent()) {
            // Update quantity
            CartItem item = existingItem.get();
            item.setQuantity(item.getQuantity() + quantity);
        } else {
            // Add new item
            CartItem newItem = new CartItem();
            newItem.setCart(cart);
            newItem.setProductId(productId);
            newItem.setProductName(productName);
            newItem.setPrice(BigDecimal.valueOf(price));
            newItem.setQuantity(quantity);
            cart.getItems().add(newItem);
        }
        
        updateCartTotals(cart);
        Cart savedCart = cartRepository.save(cart);
        return cartMapper.toResponse(savedCart);
    }
    
    public CartResponse updateItemQuantity(Long userId, Long productId, Integer quantity) {
        Cart cart = getOrCreateCartEntity(userId);
        
        CartItem item = cart.getItems().stream()
                .filter(cartItem -> cartItem.getProductId().equals(productId))
                .findFirst()
                .orElseThrow(() -> new CartItemNotFoundException("Item not found in cart"));
        
        if (quantity <= 0) {
            cart.getItems().remove(item);
        } else {
            item.setQuantity(quantity);
        }
        
        updateCartTotals(cart);
        Cart savedCart = cartRepository.save(cart);
        return cartMapper.toResponse(savedCart);
    }
    
    public CartResponse removeItemFromCart(Long userId, Long productId) {
        Cart cart = getOrCreateCartEntity(userId);
        
        cart.getItems().removeIf(item -> item.getProductId().equals(productId));
        updateCartTotals(cart);
        Cart savedCart = cartRepository.save(cart);
        return cartMapper.toResponse(savedCart);
    }
    
    public CartResponse clearCart(Long userId) {
        Cart cart = getOrCreateCartEntity(userId);
        cart.getItems().clear();
        updateCartTotals(cart);
        Cart savedCart = cartRepository.save(cart);
        return cartMapper.toResponse(savedCart);
    }
    
    public CartResponse getCart(Long userId) {
        Cart cart = cartRepository.findByUserIdAndIsActiveTrue(userId)
                .orElseThrow(() -> new CartNotFoundException("Cart not found for user: " + userId));
        return cartMapper.toResponse(cart);
    }
    
    public void deactivateCart(Long userId) {
        Cart cart = getOrCreateCartEntity(userId);
        cart.setIsActive(false);
        cartRepository.save(cart);
    }
    
    private Cart getOrCreateCartEntity(Long userId) {
        Optional<Cart> existingCart = cartRepository.findByUserIdAndIsActiveTrue(userId);
        return existingCart.orElseGet(() -> createNewCart(userId));
    }
    
    private void updateCartTotals(Cart cart) {
        BigDecimal totalAmount = cart.getItems().stream()
                .map(CartItem::getTotalPrice)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        
        int itemCount = cart.getItems().stream()
                .mapToInt(CartItem::getQuantity)
                .sum();
        
        cart.setTotalAmount(totalAmount);
        cart.setItemCount(itemCount);
    }
}
