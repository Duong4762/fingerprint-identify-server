package com.demo.fingerprintmanagement.repository;

import com.demo.fingerprintmanagement.entity.FingerprintVector;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface FingerprintVectorRepository extends MongoRepository<FingerprintVector, String> {
    
    List<FingerprintVector> findByUserId(String userId);
}

