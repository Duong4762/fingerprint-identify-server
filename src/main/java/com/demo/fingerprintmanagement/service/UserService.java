package com.demo.fingerprintmanagement.service;

import com.demo.fingerprintmanagement.dto.res.LoginResponse;
import com.demo.fingerprintmanagement.entity.User;
import com.demo.fingerprintmanagement.repository.UserRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
@Slf4j
public class UserService {

    @Autowired
    private UserRepository userRepository;

    public boolean isUserExisted(String username) {
        User user = userRepository.findByUsername(username);
        return user != null;
    }
    
    public LoginResponse login(String email, String password){
        Integer userId = userRepository.login(email, password);
        LoginResponse res = new LoginResponse(); 
        res.setUserId(userId);
        return res;
    }
}
