package com.Spring.Service;

import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.JavaMailSenderImpl;
import org.springframework.stereotype.Service;

@Service
public class Email_Service {

    private final JavaMailSender mailSender;

    public Email_Service(JavaMailSender mailSender) {
        this.mailSender = mailSender;
    }

    public void sendOtpEmail(String toEmail, String otpCode) {
        SimpleMailMessage msg = new SimpleMailMessage();

        if (mailSender instanceof JavaMailSenderImpl) {
            String fromEmail = ((JavaMailSenderImpl) mailSender).getUsername();
            if (fromEmail != null && !fromEmail.isBlank()) {
                msg.setFrom(fromEmail.trim());
            }
        }

        msg.setTo(toEmail.trim());
        msg.setSubject("Password Reset OTP Code");
        msg.setText(
                "Hello,\n\n" +
                "Your OTP code to reset your password is: " + otpCode + "\n" +
                "This code is valid for 10 minutes.\n\n" +
                "If you did not request this, please ignore this email."
        );
        mailSender.send(msg);
    }
}