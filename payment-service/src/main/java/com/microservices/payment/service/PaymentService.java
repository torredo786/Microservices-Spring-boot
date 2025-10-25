package com.microservices.payment.service;

import com.microservices.payment.dto.PaymentRequest;
import com.microservices.payment.dto.PaymentResponse;
import com.microservices.payment.exception.PaymentNotFoundException;
import com.microservices.payment.exception.PaymentProcessingException;
import com.microservices.payment.model.Payment;
import com.microservices.payment.repository.PaymentRepositoryInterface;
import com.microservices.payment.util.PaymentMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Transactional
public class PaymentService implements PaymentServiceInterface {
    
    private final PaymentRepositoryInterface paymentRepository;
    private final PaymentMapper paymentMapper;
    
    public PaymentResponse createPayment(Long userId, String orderId, Double amount, String method) {
        PaymentRequest request = new PaymentRequest();
        request.setUserId(userId);
        request.setOrderId(orderId);
        request.setAmount(amount);
        request.setMethod(method);
        
        Payment payment = paymentMapper.toEntity(request);
        payment.setTransactionId(UUID.randomUUID().toString());
        
        Payment savedPayment = paymentRepository.save(payment);
        return paymentMapper.toResponse(savedPayment);
    }
    
    public PaymentResponse processPayment(Long paymentId) {
        Payment payment = paymentRepository.findById(paymentId)
                .orElseThrow(() -> new PaymentNotFoundException("Payment not found with id: " + paymentId));
        
        if (payment.getStatus() != Payment.PaymentStatus.PENDING) {
            throw new PaymentProcessingException("Payment is not in pending status");
        }
        
        payment.setStatus(Payment.PaymentStatus.PROCESSING);
        payment.setProcessedAt(LocalDateTime.now());
        payment = paymentRepository.save(payment);
        
        // Simulate payment processing
        try {
            // Simulate payment gateway call
            Thread.sleep(2000); // Simulate processing time
            
            // Simulate success/failure (90% success rate)
            if (Math.random() > 0.1) {
                payment.setStatus(Payment.PaymentStatus.COMPLETED);
                payment.setGatewayResponse("Payment processed successfully");
            } else {
                payment.setStatus(Payment.PaymentStatus.FAILED);
                payment.setFailureReason("Payment gateway error");
            }
        } catch (InterruptedException e) {
            payment.setStatus(Payment.PaymentStatus.FAILED);
            payment.setFailureReason("Processing timeout");
        }
        
        Payment savedPayment = paymentRepository.save(payment);
        return paymentMapper.toResponse(savedPayment);
    }
    
    public PaymentResponse cancelPayment(Long paymentId) {
        Payment payment = paymentRepository.findById(paymentId)
                .orElseThrow(() -> new PaymentNotFoundException("Payment not found with id: " + paymentId));
        
        if (payment.getStatus() == Payment.PaymentStatus.COMPLETED) {
            throw new PaymentProcessingException("Cannot cancel completed payment");
        }
        
        payment.setStatus(Payment.PaymentStatus.CANCELLED);
        Payment savedPayment = paymentRepository.save(payment);
        return paymentMapper.toResponse(savedPayment);
    }
    
    public PaymentResponse refundPayment(Long paymentId, String reason) {
        Payment payment = paymentRepository.findById(paymentId)
                .orElseThrow(() -> new PaymentNotFoundException("Payment not found with id: " + paymentId));
        
        if (payment.getStatus() != Payment.PaymentStatus.COMPLETED) {
            throw new PaymentProcessingException("Only completed payments can be refunded");
        }
        
        payment.setStatus(Payment.PaymentStatus.REFUNDED);
        payment.setFailureReason(reason);
        Payment savedPayment = paymentRepository.save(payment);
        return paymentMapper.toResponse(savedPayment);
    }
    
    public PaymentResponse getPaymentById(Long id) {
        Payment payment = paymentRepository.findById(id)
                .orElseThrow(() -> new PaymentNotFoundException("Payment not found with id: " + id));
        return paymentMapper.toResponse(payment);
    }
    
    public List<PaymentResponse> getPaymentsByUserId(Long userId) {
        List<Payment> payments = paymentRepository.findByUserId(userId);
        return paymentMapper.toResponseList(payments);
    }
    
    public List<PaymentResponse> getPaymentsByStatus(String status) {
        Payment.PaymentStatus paymentStatus = Payment.PaymentStatus.valueOf(status.toUpperCase());
        List<Payment> payments = paymentRepository.findByStatus(paymentStatus);
        return paymentMapper.toResponseList(payments);
    }
    
    public List<PaymentResponse> getPaymentsByDateRange(LocalDateTime startDate, LocalDateTime endDate) {
        List<Payment> payments = paymentRepository.findByDateRange(startDate, endDate);
        return paymentMapper.toResponseList(payments);
    }
    
    public List<PaymentResponse> getUserPaymentsByDateRange(Long userId, LocalDateTime startDate, LocalDateTime endDate) {
        List<Payment> payments = paymentRepository.findByUserIdAndDateRange(userId, startDate, endDate);
        return paymentMapper.toResponseList(payments);
    }
    
    public Double getTotalAmountByStatusAndDateRange(String status, LocalDateTime startDate, LocalDateTime endDate) {
        Payment.PaymentStatus paymentStatus = Payment.PaymentStatus.valueOf(status.toUpperCase());
        return paymentRepository.getTotalAmountByStatusAndDateRange(paymentStatus, startDate, endDate);
    }
}
