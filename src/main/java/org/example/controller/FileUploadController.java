package org.example.controller;

import org.example.model.User;
import org.example.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;

@Controller
public class FileUploadController {

    @Autowired
    private UserService userService;

    @RequestMapping("/fileform")
    public String showUploadForm() {
        return "fileform";
    }

    @RequestMapping(path = "/fileupload", method = RequestMethod.POST)
    public String fileUpload(@ModelAttribute User user, Model model) {

        MultipartFile file = user.getProfileImage();

        String uploadDir = System.getProperty("user.home") + "/uploads/";
        File uploadFolder = new File(uploadDir);

        if (!uploadFolder.exists()) {
            uploadFolder.mkdirs();
        }

        if (file != null && !file.isEmpty()) {
            String originalName = file.getOriginalFilename().replaceAll("\\s+", "_");
            String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();

            try {
                File dest = new File(uploadDir + fileName);
                file.transferTo(dest);
                user.setProfileImagePath("/uploads/" + fileName);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }

        // Save using service layer
        userService.createUser(user);

        model.addAttribute("user", user);
        return "uploadsuccess";
    }
}
