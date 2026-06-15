package com.poly.entity;

import javax.persistence.*;
import java.util.List;

@Entity
@Table(name = "Videos")
public class Video {
    @Id
    private String id;
    private String title;
    private String poster;
    private String description;
    private Boolean active;
    private Integer views;

    @OneToMany(mappedBy = "video")
    private List<Favorite> favorites;

    // Getters và Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getPoster() { return poster; }
    public void setPoster(String poster) { this.poster = poster; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public Boolean getActive() { return active; }
    public void setActive(Boolean active) { this.active = active; }
    public Integer getViews() { return views; }
    public void setViews(Integer views) { this.views = views; }
    public List<Favorite> getFavorites() { return favorites; }
    public void setFavorites(List<Favorite> favorites) { this.favorites = favorites; }
}