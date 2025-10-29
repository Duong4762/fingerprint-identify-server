package com.demo.fingerprintmanagement.service;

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
}
