package com.demo.fingerprintmanagement.dto.res;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class EventTypeTimeResponse {
    private String eventType;
    private Date eventTime;
}


