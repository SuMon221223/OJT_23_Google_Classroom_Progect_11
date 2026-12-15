package com.Spring.Service;

import java.time.LocalDateTime;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.Spring.DTO.User_DTO;
import com.Spring.Entity.User_Entity;
import com.Spring.Repository.User_Repository;

@Service
@Transactional
public class User_Service {

    private final User_Repository userRepository;

    public User_Service(User_Repository userRepository) {
        this.userRepository = userRepository;
    }

    @Transactional(readOnly = true)
    public User_Entity findById(Integer id) {
        return userRepository.findById(id);
    }

    public void registerUser(User_DTO dto) {
        if (dto.getFullName() == null || dto.getFullName().trim().isEmpty()) {
            throw new IllegalArgumentException("Full name is required.");
        }
        if (dto.getEmail() == null || dto.getEmail().trim().isEmpty()) {
            throw new IllegalArgumentException("Email is required.");
        }
        if (dto.getPassword() == null || dto.getPassword().trim().isEmpty()) {
            throw new IllegalArgumentException("Password is required.");
        }

        String email = dto.getEmail().trim().toLowerCase();
        if (userRepository.findByEmail(email) != null) {
            throw new IllegalArgumentException("Email already exists.");
        }

        User_Entity entity = new User_Entity();
        entity.setEmail(email);
        entity.setPassword(dto.getPassword());
        entity.setFullName(dto.getFullName().trim());
        entity.setCreatedAt(LocalDateTime.now());

        userRepository.save(entity);
    }

    @Transactional(readOnly = true)
    public User_DTO login(String email, String password) {
        if (email == null || password == null) {
            return null;
        }
        User_Entity user = userRepository.findByEmail(email.trim().toLowerCase());
        if (user != null && password.equals(user.getPassword())) {
            User_DTO dto = new User_DTO();
            dto.setId(user.getId());
            dto.setEmail(user.getEmail());
            dto.setFullName(user.getFullName());
            return dto;
        }
        return null;
    }

    public User_Entity updateUserName(Integer userId, String fullName) {
        if (userId == null) {
            throw new IllegalArgumentException("User not found.");
        }
        User_Entity user = userRepository.findById(userId);
        if (user == null) {
            throw new IllegalArgumentException("User not found.");
        }
        if (fullName == null || fullName.trim().isEmpty()) {
            throw new IllegalArgumentException("Full name is required.");
        }

        user.setFullName(fullName.trim());
        userRepository.update(user);
        return user;
    }
}