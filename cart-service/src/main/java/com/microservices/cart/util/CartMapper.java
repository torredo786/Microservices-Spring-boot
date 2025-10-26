package com.microservices.cart.util;

import com.microservices.cart.dto.CartItemRequest;
import com.microservices.cart.dto.CartItemResponse;
import com.microservices.cart.dto.CartResponse;
import com.microservices.cart.model.Cart;
import com.microservices.cart.model.CartItem;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.stream.Collectors;

@Component
public class CartMapper {
    
    public CartItem toEntity(CartItemRequest cartItemRequest, Cart cart) {
        CartItem cartItem = new CartItem();
        cartItem.setCart(cart);
        cartItem.setProductId(cartItemRequest.getProductId());
        cartItem.setProductName(cartItemRequest.getProductName());
        cartItem.setPrice(cartItemRequest.getPrice());
        cartItem.setQuantity(cartItemRequest.getQuantity());
        return cartItem;
    }
    
    public CartItemResponse toResponse(CartItem cartItem) {
        CartItemResponse response = new CartItemResponse();
        response.setId(cartItem.getId());
        response.setProductId(cartItem.getProductId());
        response.setProductName(cartItem.getProductName());
        response.setPrice(cartItem.getPrice());
        response.setQuantity(cartItem.getQuantity());
        response.setTotalPrice(cartItem.getTotalPrice());
        response.setCreatedAt(cartItem.getCreatedAt());
        response.setUpdatedAt(cartItem.getUpdatedAt());
        return response;
    }
    
    public CartResponse toResponse(Cart cart) {
        CartResponse response = new CartResponse();
        response.setId(cart.getId());
        response.setUserId(cart.getUserId());
        response.setTotalAmount(cart.getTotalAmount());
        response.setItemCount(cart.getItemCount());
        response.setIsActive(cart.getIsActive());
        response.setCreatedAt(cart.getCreatedAt());
        response.setUpdatedAt(cart.getUpdatedAt());
        
        if (cart.getItems() != null) {
            List<CartItemResponse> itemResponses = cart.getItems()
                    .stream()
                    .map(this::toResponse)
                    .collect(Collectors.toList());
            response.setItems(itemResponses);
        }
        
        return response;
    }
}



