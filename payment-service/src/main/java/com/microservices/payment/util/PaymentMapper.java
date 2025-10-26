package com.microservices.payment.util;

import com.microservices.payment.dto.PaymentRequest;
import com.microservices.payment.dto.PaymentResponse;
import com.microservices.payment.model.Payment;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.stream.Collectors;

@Component
public class PaymentMapper {
    
    public Payment toEntity(PaymentRequest paymentRequest) {
        Payment payment = new Payment();
        payment.setUserId(paymentRequest.getUserId());
        payment.setOrderId(paymentRequest.getOrderId());
        payment.setAmount(java.math.BigDecimal.valueOf(paymentRequest.getAmount()));
        payment.setMethod(Payment.PaymentMethod.valueOf(paymentRequest.getMethod().toUpperCase()));
        payment.setStatus(Payment.PaymentStatus.PENDING);
        return payment;
    }
    
    public PaymentResponse toResponse(Payment payment) {
        PaymentResponse response = new PaymentResponse();
        response.setId(payment.getId());
        response.setUserId(payment.getUserId());
        response.setOrderId(payment.getOrderId());
        response.setAmount(payment.getAmount());
        response.setStatus(payment.getStatus().name());
        response.setMethod(payment.getMethod().name());
        response.setTransactionId(payment.getTransactionId());
        response.setPaymentGateway(payment.getPaymentGateway());
        response.setGatewayResponse(payment.getGatewayResponse());
        response.setFailureReason(payment.getFailureReason());
        response.setProcessedAt(payment.getProcessedAt());
        response.setCreatedAt(payment.getCreatedAt());
        response.setUpdatedAt(payment.getUpdatedAt());
        return response;
    }
    
    public List<PaymentResponse> toResponseList(List<Payment> payments) {
        return payments.stream()
                .map(this::toResponse)
                .collect(Collectors.toList());
    }
}



