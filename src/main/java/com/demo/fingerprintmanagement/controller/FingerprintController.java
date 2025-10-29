package com.demo.fingerprintmanagement.controller;

import com.demo.fingerprintmanagement.dto.res.FingerprintVerifyResponse;
import com.demo.fingerprintmanagement.service.FingerprintService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;

@RestController
@RequestMapping("/api/fingerprint")
public class FingerprintController {

    @Autowired
    private FingerprintService fingerprintService;

    @PostMapping("/verify")
    public ResponseEntity<FingerprintVerifyResponse> verifyFingerprint(@RequestParam("image") MultipartFile image) throws IOException {
        FingerprintVerifyResponse response = fingerprintService.verifyFingerprint(image);
        return ResponseEntity.ok(response);
    }

    @PostMapping("/add")
    public ResponseEntity<Boolean> addFingerprint(
            @RequestParam("images") MultipartFile[] images,
            @RequestParam("username") String username) {
        boolean success = fingerprintService.addFingerprints(images, username);
        return ResponseEntity.ok(success);
    }
}
