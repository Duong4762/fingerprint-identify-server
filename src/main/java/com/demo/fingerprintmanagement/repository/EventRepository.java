package com.demo.fingerprintmanagement.repository;

import com.demo.fingerprintmanagement.entity.Event;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

@Repository
public interface EventRepository extends JpaRepository<Event, Integer> {
    @Query(value = "select event_type from events order by event_time desc limit 1", nativeQuery = true)
    String getEventTypeNearest();
}

