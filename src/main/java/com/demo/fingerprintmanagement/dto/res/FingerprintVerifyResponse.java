package com.demo.fingerprintmanagement.dto.res;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class FingerprintVerifyResponse {
    private String username;
    private String fullName;
    private Date dob;
    private String gender;
    private String phone;
}

