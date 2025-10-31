package com.demo.fingerprintmanagement.controller;

import com.demo.fingerprintmanagement.dto.res.EventTypeTimeResponse;
import com.demo.fingerprintmanagement.dto.res.EventByMonth;
import com.demo.fingerprintmanagement.service.EventService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDate;
import org.springframework.format.annotation.DateTimeFormat;
import java.util.List;

@RestController
@RequestMapping("/api/events")
public class EventController {

    @Autowired
    private EventService eventService;

    @GetMapping("/by-day")
    public ResponseEntity<List<EventTypeTimeResponse>> getEventsByDay(
            @RequestParam("userId") Integer userId,
            @RequestParam("date") String date
    ) {
        List<EventTypeTimeResponse> events = eventService.getEventsByUserAndDate(userId, date);
        return ResponseEntity.ok(events);
    }

    @GetMapping("/by-month")
    public ResponseEntity<EventByMonth> getEventsByMonth(
            @RequestParam("userId") Integer userId,
            @RequestParam("month") String month
    ) {
        EventByMonth result = eventService.getEventByMonth(userId, month);
        return ResponseEntity.ok(result);
    }
}


