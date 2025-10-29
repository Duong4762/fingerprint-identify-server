package com.demo.fingerprintmanagement.service;

import com.demo.fingerprintmanagement.entity.FingerprintVector;
import com.demo.fingerprintmanagement.repository.FingerprintVectorRepository;
import com.mongodb.client.MongoCollection;
import org.bson.Document;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class MongoVectorService {

    @Autowired
    private FingerprintVectorRepository repository;

    @Autowired
    private MongoTemplate mongoTemplate;


    public FingerprintVector insertVector(Integer userId, List<Double> embedding) {
        System.out.println("Them vector vao db");
        FingerprintVector vector = new FingerprintVector();
        vector.setUserId(userId);
        vector.setEmbedding(embedding);
        
        return repository.save(vector);
    }

    public List<FingerprintVector> vectorSearch(List<Double> queryVector, int limit) {
        Document vectorSearchStage = new Document("$vectorSearch", new Document()
                .append("index", "vector_index")
                .append("path", "embedding")
                .append("queryVector", queryVector)
                .append("numCandidates", 100)
                .append("limit", limit));

        List<Document> pipeline = new ArrayList<>();
        pipeline.add(vectorSearchStage);
        MongoCollection<Document> collection = mongoTemplate.getCollection("feature-vector");
        List<FingerprintVector> results = new ArrayList<>();
        for (Document doc : collection.aggregate(pipeline)) {
            results.add(mongoTemplate.getConverter().read(FingerprintVector.class, doc));
        }
        return results;
    }
}
