package com.Spring.Service;

import com.Spring.Entity.User_Entity;
import com.Spring.Repository.Class_Room_Repository;
import java.security.SecureRandom;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class Forgot_Password_Service {

    private static final long OTP_VALIDITY_MILLIS = 10 * 60 * 1000L; // 10 minutes
    private static final SecureRandom RANDOM = new SecureRandom();

    private static class OtpEntry {
        final String otp;
        final long expiresAt;
        boolean verified;

        OtpEntry(String otp, long expiresAt) {
            this.otp = otp;
            this.expiresAt = expiresAt;
            this.verified = false;
        }
    }

    private final Class_Room_Repository repository;
    private final Email_Service emailService;
    private final Map<String, OtpEntry> otpStore = new ConcurrentHashMap<>();

    public Forgot_Password_Service(Class_Room_Repository repository, Email_Service emailService) {
        this.repository = repository;
        this.emailService = emailService;
    }

    private User_Entity findUserByEmail(String email) {
        if (email == null || email.isBlank()) {
            return null;
        }
        String normalized = email.trim().toLowerCase();
        List<User_Entity> users = repository.findAllUsers();
        if (users == null) {
            return null;
        }
        for (User_Entity u : users) {
            if (u != null && u.getEmail() != null && u.getEmail().trim().toLowerCase().equals(normalized)) {
                return u;
            }
        }
        return null;
    }

    public String sendResetOtp(String email) {
        if (email == null || email.isBlank()) {
            return "Please enter your email address.";
        }
        User_Entity user = findUserByEmail(email);
        if (user == null) {
            return "No account found with that email address.";
        }

        String otp = String.format("%06d", RANDOM.nextInt(1_000_000));
        String key = email.trim().toLowerCase();
        otpStore.put(key, new OtpEntry(otp, System.currentTimeMillis() + OTP_VALIDITY_MILLIS));

        try {
            emailService.sendOtpEmail(user.getEmail().trim(), otp);
            return null;
        } catch (Exception ex) {
            ex.printStackTrace();
            otpStore.remove(key);
            return "Failed to send email: " + ex.getMessage();
        }
    }

    public String verifyOtp(String email, String otpInput) {
        if (email == null || email.isBlank() || otpInput == null || otpInput.isBlank()) {
            return "Please enter the OTP code.";
        }
        String key = email.trim().toLowerCase();
        OtpEntry entry = otpStore.get(key);
        if (entry == null) {
            return "OTP not found. Please request a new OTP.";
        }
        if (System.currentTimeMillis() > entry.expiresAt) {
            otpStore.remove(key);
            return "OTP has expired. Please request a new OTP.";
        }
        if (!entry.otp.equals(otpInput.trim())) {
            return "Invalid OTP code.";
        }
        entry.verified = true;
        return null;
    }

    public String resetPassword(String email, String newPassword, String confirmPassword) {
        if (email == null || email.isBlank()) {
            return "Session expired. Please start again.";
        }
        String key = email.trim().toLowerCase();
        OtpEntry entry = otpStore.get(key);
        if (entry == null || !entry.verified || System.currentTimeMillis() > entry.expiresAt) {
            otpStore.remove(key);
            return "OTP verification required or expired.";
        }
        if (newPassword == null || newPassword.length() < 4) {
            return "New password must be at least 4 characters.";
        }
        if (!newPassword.equals(confirmPassword)) {
            return "Passwords do not match.";
        }

        User_Entity user = findUserByEmail(email);
        if (user == null) {
            return "User not found.";
        }

        user.setPassword(newPassword);
        repository.saveUser(user);
        otpStore.remove(key);
        return null;
    }
}