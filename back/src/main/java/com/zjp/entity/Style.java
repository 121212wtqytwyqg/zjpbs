package com.zjp.entity;

public class Style {
   long styleId_zjp ;
   String styleName_zjp ;
    String description_zjp ;
    String createdTime_zjp ;

    public Style() {
    }

    public Style(String styleName_zjp, String description_zjp, String createdTime_zjp) {
        this.styleName_zjp = styleName_zjp;
        this.description_zjp = description_zjp;
        this.createdTime_zjp = createdTime_zjp;
    }

    public long getStyleId_zjp() {
        return styleId_zjp;
    }

    public void setStyleId_zjp(long styleId_zjp) {
        this.styleId_zjp = styleId_zjp;
    }

    public String getStyleName_zjp() {
        return styleName_zjp;
    }

    public void setStyleName_zjp(String styleName_zjp) {
        this.styleName_zjp = styleName_zjp;
    }

    public String getDescription_zjp() {
        return description_zjp;
    }

    public void setDescription_zjp(String description_zjp) {
        this.description_zjp = description_zjp;
    }

    public String getCreatedTime_zjp() {
        return createdTime_zjp;
    }

    public void setCreatedTime_zjp(String createdTime_zjp) {
        this.createdTime_zjp = createdTime_zjp;
    }
}
