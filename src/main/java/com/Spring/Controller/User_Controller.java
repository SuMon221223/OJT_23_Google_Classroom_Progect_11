package com.Spring.Controller;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import javax.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.Spring.DTO.User_DTO;
import com.Spring.Entity.User_Entity;
import com.Spring.Service.User_Service;

@Controller
public class User_Controller {

    private final User_Service userService;

    public User_Controller(User_Service userService) {
        this.userService = userService;
    }

    @GetMapping({"/", "/register"})
    public String showRegisterPage(Model model) {
        model.addAttribute("userDto", new User_DTO());
        return "register";
    }

    @PostMapping("/register")
    public String processRegister(@Valid @ModelAttribute("userDto") User_DTO userDto,
                                  BindingResult result,
                                  Model model,
                                  RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "register";
        }

        try {
            userService.registerUser(userDto);
            String registeredEmail = (userDto.getEmail() != null) ? userDto.getEmail().trim().toLowerCase() : "";
            redirectAttributes.addFlashAttribute("successMsg", "Account created. Please log in.");
            if (!registeredEmail.isEmpty()) {
                String encodedEmail = URLEncoder.encode(registeredEmail, StandardCharsets.UTF_8);
                return "redirect:/login?email=" + encodedEmail;
            }
            return "redirect:/login";
        } catch (IllegalArgumentException ex) {
            if (ex.getMessage() != null && ex.getMessage().toLowerCase().contains("email")) {
                result.rejectValue("email", "error.userDto", ex.getMessage());
            } else {
                model.addAttribute("errorMsg", ex.getMessage());
            }
            return "register";
        }
    }

    @GetMapping("/login")
    public String showLoginPage(@RequestParam(value = "email", required = false) String email,
                                Model model) {
        User_DTO dto = new User_DTO();
        if (email != null && !email.isBlank()) {
            dto.setEmail(email.trim());
        }
        model.addAttribute("userDto", dto);
        return "login";
    }

    @PostMapping("/login")
    public String processLogin(@ModelAttribute("userDto") User_DTO userDto,
                               HttpSession session,
                               Model model) {
        User_DTO loggedInDto = userService.login(userDto.getEmail(), userDto.getPassword());
        if (loggedInDto == null) {
            model.addAttribute("errorMsg", "Invalid email or password.");
            return "login";
        }

        User_Entity entityUser = (loggedInDto.getId() != null)
                ? userService.findById(loggedInDto.getId())
                : null;

        session.setAttribute("currentUser", entityUser != null ? entityUser : loggedInDto);
        session.setAttribute("loggedInUser", loggedInDto);
        return "redirect:/classroom";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@RequestParam("fullName") String fullName,
                                HttpSession session,
                                HttpServletRequest request,
                                RedirectAttributes redirectAttributes) {
        Object sessionUser = session.getAttribute("currentUser");
        if (sessionUser == null) {
            sessionUser = session.getAttribute("loggedInUser");
        }

        Integer userId = null;
        if (sessionUser instanceof User_Entity) {
            userId = ((User_Entity) sessionUser).getId();
        } else if (sessionUser instanceof User_DTO) {
            userId = ((User_DTO) sessionUser).getId();
        }

        if (userId == null) {
            return "redirect:/login";
        }

        try {
            User_Entity updated = userService.updateUserName(userId, fullName);
            session.setAttribute("currentUser", updated);

            User_DTO updatedDto = new User_DTO();
            updatedDto.setId(updated.getId());
            updatedDto.setFullName(updated.getFullName());
            updatedDto.setEmail(updated.getEmail());
            session.setAttribute("loggedInUser", updatedDto);

            redirectAttributes.addFlashAttribute("profileSuccessMsg", "Name updated.");
        } catch (IllegalArgumentException ex) {
            redirectAttributes.addFlashAttribute("profileErrorMsg", ex.getMessage());
        }

        String referer = request.getHeader("Referer");
        if (referer != null && !referer.isBlank()) {
            return "redirect:" + referer;
        }
        return "redirect:/classroom";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}