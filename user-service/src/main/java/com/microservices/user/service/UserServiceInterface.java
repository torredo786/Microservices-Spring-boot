package com.microservices.user.service;

import com.microservices.user.dto.UserRequest;
import com.microservices.user.dto.UserResponse;
import com.microservices.user.dto.UserUpdateRequest;

import java.util.List;

public interface UserServiceInterface {
    
    List<UserResponse> getAllUsers();
    
    UserResponse getUserById(Long id);
    
    UserResponse getUserByUsername(String username);
    
    UserResponse getUserByEmail(String email);
    
    UserResponse createUser(UserRequest userRequest);
    
    UserResponse updateUser(Long id, UserUpdateRequest updateRequest);
    
    void deleteUser(Long id);
}



