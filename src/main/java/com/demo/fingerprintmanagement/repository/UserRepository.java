package com.demo.fingerprintmanagement.repository;

import com.demo.fingerprintmanagement.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {
    User findByUsername(String username);
    
    
    @Query(
      value = "SELECT id FROM users WHERE email = :email AND password = :password LIMIT 1",
      nativeQuery = true
    )
    Integer login(
        @Param("email") String email,
        @Param("password") String password
    );
}

