package com.microservices.cart.repository;

import com.microservices.cart.model.Cart;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface CartRepositoryInterface extends JpaRepository<Cart, Long> {
    
    Optional<Cart> findByUserIdAndIsActiveTrue(Long userId);
    
    @Query("SELECT c FROM Cart c WHERE c.userId = :userId AND c.isActive = true")
    Optional<Cart> findActiveCartByUserId(@Param("userId") Long userId);
    
    @Query("SELECT COUNT(c) FROM Cart c WHERE c.userId = :userId AND c.isActive = true")
    Long countActiveCartsByUserId(@Param("userId") Long userId);
}



