package com.Spring.Controller;

import com.Spring.Service.Forgot_Password_Service;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class Forgot_Password_Controller {

    private final Forgot_Password_Service forgotPasswordService;

    public Forgot_Password_Controller(Forgot_Password_Service forgotPasswordService) {
        this.forgotPasswordService = forgotPasswordService;
    }

    @GetMapping("/forgot-password")
    public String showForgotPasswordPage() {
        return "forgot-password";
    }

    @PostMapping("/forgot-password/send-otp")
    public String sendOtp(@RequestParam("email") String email, Model model) {
        String error = forgotPasswordService.sendResetOtp(email);
        model.addAttribute("email", email);
        if (error != null) {
            model.addAttribute("error", error);
            model.addAttribute("step", "EMAIL");
            return "forgot-password";
        }
        model.addAttribute("message", "A 6-digit OTP code has been sent to " + email);
        model.addAttribute("step", "OTP");
        return "forgot-password";
    }

    @PostMapping("/forgot-password/verify-otp")
    public String verifyOtp(@RequestParam("email") String email,
                            @RequestParam("otp") String otp,
                            Model model) {
        String error = forgotPasswordService.verifyOtp(email, otp);
        model.addAttribute("email", email);
        model.addAttribute("otp", otp);
        if (error != null) {
            model.addAttribute("error", error);
            model.addAttribute("step", "OTP");
            return "forgot-password";
        }
        model.addAttribute("message", "OTP verified. Enter your new password.");
        model.addAttribute("step", "RESET");
        return "forgot-password";
    }

    @PostMapping("/forgot-password/reset")
    public String resetPassword(@RequestParam("email") String email,
                                @RequestParam("newPassword") String newPassword,
                                @RequestParam("confirmPassword") String confirmPassword,
                                Model model) {
        String error = forgotPasswordService.resetPassword(email, newPassword, confirmPassword);
        if (error != null) {
            model.addAttribute("email", email);
            model.addAttribute("error", error);
            model.addAttribute("step", "RESET");
            return "forgot-password";
        }
        return "redirect:/login?resetSuccess=true";
    }
}