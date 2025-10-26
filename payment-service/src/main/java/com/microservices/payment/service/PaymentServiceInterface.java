package com.microservices.payment.service;

import com.microservices.payment.dto.PaymentRequest;
import com.microservices.payment.dto.PaymentResponse;

import java.time.LocalDateTime;
import java.util.List;

public interface PaymentServiceInterface {
    
    PaymentResponse createPayment(Long userId, String orderId, Double amount, String method);
    
    PaymentResponse processPayment(Long paymentId);
    
    PaymentResponse cancelPayment(Long paymentId);
    
    PaymentResponse refundPayment(Long paymentId, String reason);
    
    PaymentResponse getPaymentById(Long id);
    
    List<PaymentResponse> getPaymentsByUserId(Long userId);
    
    List<PaymentResponse> getPaymentsByStatus(String status);
    
    List<PaymentResponse> getPaymentsByDateRange(LocalDateTime startDate, LocalDateTime endDate);
    
    List<PaymentResponse> getUserPaymentsByDateRange(Long userId, LocalDateTime startDate, LocalDateTime endDate);
    
    Double getTotalAmountByStatusAndDateRange(String status, LocalDateTime startDate, LocalDateTime endDate);
}



