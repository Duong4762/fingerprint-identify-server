package com.demo.fingerprintmanagement.controller;

import com.demo.fingerprintmanagement.dto.req.LoginRequest;
import com.demo.fingerprintmanagement.dto.res.LoginResponse;
import com.demo.fingerprintmanagement.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/users")
public class UserController {

    @Autowired
    private UserService userService;

    @PostMapping("/existed")
    public ResponseEntity<Boolean> isUserExisted(@RequestParam("username") String username) {
        return ResponseEntity.ok(userService.isUserExisted(username));
    }
    
    @PostMapping("/login")
    public ResponseEntity<LoginResponse> login(@RequestBody  LoginRequest req) {
        return ResponseEntity.ok(userService.login(req.getEmail(), req.getPassword()));
  }
}
