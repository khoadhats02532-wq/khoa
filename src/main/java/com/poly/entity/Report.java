package com.poly.entity;

import java.util.Date;

public class Report {
    private String videoTitle;
    private Long favoriteCount;
    private Date newestDate;
    private Date oldestDate;

    public Report(String videoTitle, Long favoriteCount, Date newestDate, Date oldestDate) {
        this.videoTitle = videoTitle;
        this.favoriteCount = favoriteCount;
        this.newestDate = newestDate;
        this.oldestDate = oldestDate;
    }

    public String getVideoTitle() { return videoTitle; }
    public Long getFavoriteCount() { return favoriteCount; }
    public Date getNewestDate() { return newestDate; }
    public Date getOldestDate() { return oldestDate; }
}