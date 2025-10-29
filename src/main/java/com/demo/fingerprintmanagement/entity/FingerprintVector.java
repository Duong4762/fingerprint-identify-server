package com.demo.fingerprintmanagement.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;

import java.util.List;

@Document(collection = "feature-vector")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class FingerprintVector {
    
    @Id
    private String id;
    private Integer userId;
    private List<Double> embedding;
}

