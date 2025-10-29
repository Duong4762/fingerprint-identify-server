package com.demo.fingerprintmanagement.entity;

import jakarta.persistence.*;
import lombok.Data;

import java.time.LocalDateTime;
import java.util.Date;

@Entity
@Table(name = "events")
@Data
public class Event {

    @Id
    @Column(nullable = false)
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(nullable = false)
    private Date eventTime;

    @Column(nullable = false)
    private String eventType;

    @Column(nullable = false)
    private Integer createBy;

    @Column(nullable = false, updatable = false)
    private Date createAt;

    @Column
    private Integer updateBy;

    @Column
    private Date updateAt;

    @Column
    private String editReason;
}
