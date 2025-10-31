package com.demo.fingerprintmanagement.repository;

import com.demo.fingerprintmanagement.entity.Event;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import org.springframework.data.repository.query.Param;
import java.util.Date;
import java.util.List;

@Repository
public interface EventRepository extends JpaRepository<Event, Integer> {
    @Query(value = "select event_type from events order by event_time desc limit 1", nativeQuery = true)
    String getEventTypeNearest();

    @Query(value = "select * from events where create_by = :userId and event_time between :startOfDay and :endOfDay order by event_time asc", nativeQuery = true)
    List<Event> findAllByUserAndDate(
            @Param("userId") Integer userId,
            @Param("startOfDay") Date startOfDay,
            @Param("endOfDay") Date endOfDay
    );
}

