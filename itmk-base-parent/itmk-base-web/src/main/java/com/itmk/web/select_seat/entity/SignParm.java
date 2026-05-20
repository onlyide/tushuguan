package com.itmk.web.select_seat.entity;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * @author java实战基地
 * @since 2383404558
 */
@Data
public class SignParm {
    private Integer selectId;
    private String status;
    private LocalDateTime lastTime;
}
