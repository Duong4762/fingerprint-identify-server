package com.demo.fingerprintmanagement.service;

import com.demo.fingerprintmanagement.dto.res.EventTypeTimeResponse;
import com.demo.fingerprintmanagement.dto.res.EventByMonth;
import com.demo.fingerprintmanagement.entity.Event;
import com.demo.fingerprintmanagement.repository.EventRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class EventService {

    @Autowired
    private EventRepository eventRepository;

    public List<EventTypeTimeResponse> getEventsByUserAndDate(Integer userId, String inputDate) {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        LocalDate date = LocalDate.parse(inputDate, formatter);
        ZoneId zoneId = ZoneId.systemDefault();
        Date startOfDay = Date.from(date.atStartOfDay(zoneId).toInstant());
        Date endOfDay = Date.from(date.plusDays(1).atStartOfDay(zoneId).toInstant());
        endOfDay = new Date(endOfDay.getTime() - 1);
        List<Event> events = eventRepository.findAllByUserAndDate(userId, startOfDay, endOfDay);
        return events.stream().map(e -> new EventTypeTimeResponse(e.getEventType(), e.getEventTime()))
                .collect(Collectors.toList());
    }

    public EventByMonth getEventByMonth(Integer userId, String inputMonth) {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MM/yyyy");
        YearMonth ym = YearMonth.parse(inputMonth, formatter);
        ZoneId zoneId = ZoneId.systemDefault();
        LocalDate startDate = ym.atDay(1);
        LocalDate endDate = ym.atEndOfMonth();

        Date startOfMonth = Date.from(startDate.atStartOfDay(zoneId).toInstant());
        Date endOfMonth = Date.from(endDate.plusDays(1).atStartOfDay(zoneId).toInstant());
        endOfMonth = new Date(endOfMonth.getTime() - 1);

        List<Event> events = eventRepository.findAllByUserAndDate(userId, startOfMonth, endOfMonth);

        events.sort(Comparator.comparing(Event::getEventTime));

        List<EventByMonth.WorkByDay> workByDays = new ArrayList<>();
        double totalHoursByMonth = 0.0;

        LocalDate currentDay = null;
        double hoursInDay = 0.0;
        Event pendingCheckin = null;

        for (Event ev : events) {
            LocalDate eventDay = ev.getEventTime().toInstant().atZone(zoneId).toLocalDate();

            if (currentDay != null && !eventDay.equals(currentDay)) {
                EventByMonth.WorkByDay wbd = new EventByMonth.WorkByDay();
                wbd.setDay(currentDay);
                wbd.setTotalWorkHours(hoursInDay);
                workByDays.add(wbd);

                totalHoursByMonth += hoursInDay;
                hoursInDay = 0.0;
                pendingCheckin = null;
            }

            if ("CHECKIN".equalsIgnoreCase(ev.getEventType())) {
                pendingCheckin = ev;
            } else if ("CHECKOUT".equalsIgnoreCase(ev.getEventType()) && pendingCheckin != null) {
                long millis = ev.getEventTime().getTime() - pendingCheckin.getEventTime().getTime();
                if (millis > 0) {
                    hoursInDay += millis / 3600000.0;
                }
                pendingCheckin = null;
            }

            currentDay = eventDay;
        }

        if (currentDay != null) {
            EventByMonth.WorkByDay wbd = new EventByMonth.WorkByDay();
            wbd.setDay(currentDay);
            wbd.setTotalWorkHours(hoursInDay);
            workByDays.add(wbd);
            totalHoursByMonth += hoursInDay;
        }

        EventByMonth result = new EventByMonth();
        result.setWorkByDay(workByDays);
        result.setTotalHoursByMonth(totalHoursByMonth);
        return result;
    }

}


