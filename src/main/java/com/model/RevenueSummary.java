package com.model;

import java.math.BigDecimal;

// One row of the Revenue Summary Report (total revenue per travel class and overall total per month).
public class RevenueSummary {

    // attributes
    private String month;            // e.g. "2026-12"
    private String travel_class;     // 'Economy', 'Business', or 'First'
    private BigDecimal class_revenue;
    private BigDecimal monthly_total;

    // getters
    public String getmonth() {
        return month;
    }

    public String gettravel_class() {
        return travel_class;
    }

    public BigDecimal getclass_revenue() {
        return class_revenue;
    }

    public BigDecimal getmonthly_total() {
        return monthly_total;
    }

    // setters
    public void setmonth(String month) {
        this.month = month;
    }

    public void settravel_class(String travel_class) {
        this.travel_class = travel_class;
    }

    public void setclass_revenue(BigDecimal class_revenue) {
        this.class_revenue = class_revenue;
    }

    public void setmonthly_total(BigDecimal monthly_total) {
        this.monthly_total = monthly_total;
    }
}
