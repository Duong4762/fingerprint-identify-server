package com.demo.fingerprintmanagement.dto.res;

import lombok.Data;

import java.time.LocalDate;
import java.util.List;

@Data
public class EventByMonth {

    private List<WorkByDay> workByDay;
    private Double totalHoursByMonth;

    @Data
    public static class WorkByDay {
        private LocalDate day;
        private Double totalWorkHours;
    }
}
