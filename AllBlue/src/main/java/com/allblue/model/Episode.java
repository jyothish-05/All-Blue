package com.allblue.model;

public class Episode {
    private int episodeId;
    private int animeId;
    private int episodeNumber;
    private String episodeTitle;
    private String videoUrl;

    public Episode() {}

    public Episode(int episodeId, int animeId, int episodeNumber, String episodeTitle, String videoUrl) {
        this.episodeId = episodeId;
        this.animeId = animeId;
        this.episodeNumber = episodeNumber;
        this.episodeTitle = episodeTitle;
        this.videoUrl = videoUrl;
    }

    public int getEpisodeId() { return episodeId; }
    public void setEpisodeId(int episodeId) { this.episodeId = episodeId; }

    public int getAnimeId() { return animeId; }
    public void setAnimeId(int animeId) { this.animeId = animeId; }

    public int getEpisodeNumber() { return episodeNumber; }
    public void setEpisodeNumber(int episodeNumber) { this.episodeNumber = episodeNumber; }

    public String getEpisodeTitle() { return episodeTitle; }
    public void setEpisodeTitle(String episodeTitle) { this.episodeTitle = episodeTitle; }

    public String getVideoUrl() { return videoUrl; }
    public void setVideoUrl(String videoUrl) { this.videoUrl = videoUrl; }
}