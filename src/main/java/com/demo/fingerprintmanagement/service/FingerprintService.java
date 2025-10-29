package com.demo.fingerprintmanagement.service;

import com.demo.fingerprintmanagement.dto.res.FingerprintVerifyResponse;
import com.demo.fingerprintmanagement.entity.Event;
import com.demo.fingerprintmanagement.entity.FingerprintVector;
import com.demo.fingerprintmanagement.entity.User;
import com.demo.fingerprintmanagement.repository.EventRepository;
import com.demo.fingerprintmanagement.repository.UserRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.*;

@Service
@Slf4j
public class FingerprintService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private RestTemplate restTemplate;

    @Autowired
    private MongoVectorService mongoVectorService;

    @Value("${feature.extraction.api.url}")
    private String featureExtractionApiUrl;
    @Autowired
    private EventRepository eventRepository;

    private List<Double> extractFeatureVector(MultipartFile imageFile) {
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.MULTIPART_FORM_DATA);

        MultiValueMap<String, Object> body = new LinkedMultiValueMap<>();
        body.add("file", imageFile.getResource());

        HttpEntity<MultiValueMap<String, Object>> requestEntity = new HttpEntity<>(body, headers);

        ResponseEntity<Map> response = restTemplate.postForEntity(
                featureExtractionApiUrl,
                requestEntity,
                Map.class
        );

        if (response.getStatusCode() == HttpStatus.OK && response.getBody() != null) {
            Map<String, Object> responseBody = (Map<String, Object>) response.getBody();


            Object vectorObj = responseBody.get("feature_vector");
            if (vectorObj instanceof List) {
                List<?> vectorList = (List<?>) vectorObj;
                List<Double> featureVector = new ArrayList<>();
                for (Object item : vectorList) {
                    if (item instanceof Number) {
                        featureVector.add(((Number) item).doubleValue());
                    }
                }
                return featureVector;
            }
        }

        return new ArrayList<>();
    }

    public FingerprintVerifyResponse verifyFingerprint(MultipartFile imageFile) throws IOException {
        System.out.println("Bat dau xac thuc");
        List<Double> queryVector = extractFeatureVector(imageFile);
        if (queryVector == null || queryVector.isEmpty()) {
            return null;
        }
        List<FingerprintVector> searchResults = mongoVectorService.vectorSearch(queryVector, 1);
        if (searchResults == null || searchResults.isEmpty()) {
            return null;
        }
        FingerprintVector closestVector = searchResults.get(0);
        List<Double> closestEmbedding = closestVector.getEmbedding();
        double cosineDistance = calculateCosineDistance(queryVector, closestEmbedding);
        if (cosineDistance > 0.18) {
            return null;
        }
        User user = userRepository.findById(closestVector.getUserId()).orElse(null);
        if (user == null) {
            return null;
        }
        Event event = new Event();
        event.setEventTime(new Date());
        event.setCreateAt(new Date());
        event.setCreateBy(user.getId());
        String nearestEvent = eventRepository.getEventTypeNearest();
        System.out.println("Lan xac thuc gan nhat: " + nearestEvent);
        if (Objects.equals(nearestEvent, "CHECKIN")) {
            event.setEventType("CHECKOUT");
        } else event.setEventType("CHECKIN");
        eventRepository.save(event);

        FingerprintVerifyResponse response = new FingerprintVerifyResponse();
        response.setUsername(user.getUsername());
        response.setFullName(user.getFullName());
        response.setDob(user.getDob());
        response.setGender(user.getGender());
        response.setPhone(user.getPhone());
        
        return response;
    }

    public boolean addFingerprints(MultipartFile[] images, String username) {
        log.info("Bat dau them van tay");
        User user = userRepository.findByUsername(username);
        try {
            int successCount = 0;
            
            for (MultipartFile imageFile : images) {
                if (imageFile != null && !imageFile.isEmpty()) {
                    List<Double> featureVector = extractFeatureVector(imageFile);
                    System.out.println(featureVector);
                    if (featureVector != null && !featureVector.isEmpty()) {
                        mongoVectorService.insertVector(user.getId(), featureVector);
                        successCount++;
                    }
                }
            }
            
            return successCount > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private double calculateCosineDistance(List<Double> vector1, List<Double> vector2) {
        if (vector1.size() != vector2.size()) {
            return 1.0;
        }
        
        double dotProduct = 0.0;
        double norm1 = 0.0;
        double norm2 = 0.0;
        
        for (int i = 0; i < vector1.size(); i++) {
            dotProduct += vector1.get(i) * vector2.get(i);
            norm1 += vector1.get(i) * vector1.get(i);
            norm2 += vector2.get(i) * vector2.get(i);
        }
        
        if (norm1 == 0.0 || norm2 == 0.0) {
            return 1.0;
        }
        
        double cosineSimilarity = dotProduct / (Math.sqrt(norm1) * Math.sqrt(norm2));
        
        return 1.0 - cosineSimilarity;
    }
}
