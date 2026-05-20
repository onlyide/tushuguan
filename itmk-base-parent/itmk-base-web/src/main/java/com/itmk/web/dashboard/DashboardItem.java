package com.itmk.web.dashboard;

import lombok.Data;

/**
 * 大屏图表数据项
 */
@Data
public class DashboardItem {
    private String name;
    private Integer value;

    public DashboardItem() {}

    public DashboardItem(String name, Integer value) {
        this.name = name;
        this.value = value;
    }
}
