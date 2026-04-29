package com.zjp.entity;

import org.springframework.web.multipart.MultipartFile;

public class User {
     long userId_zjp;
   String phone_zjp;
     String password_zjp;
    String userName_zjp;
    String gender_zjp;
     String avatarUrl_zjp;
     String createdTime_zjp;
    MultipartFile headImage;
    double credit_zjp;

    public User(long userId_zjp, String avatarUrl_zjp) {
        this.userId_zjp = userId_zjp;
        this.avatarUrl_zjp = avatarUrl_zjp;
    }

    public double getCredit_zjp() {
        return credit_zjp;
    }

    public void setCredit_zjp(double credit_zjp) {
        this.credit_zjp = credit_zjp;
    }

    public MultipartFile getHeadImage() {
        return headImage;
    }

    public void setHeadImage(MultipartFile headImage) {
        this.headImage = headImage;
    }

    public User( String userName_zjp,String password_zjp) {
        this.password_zjp = password_zjp;
        this.userName_zjp = userName_zjp;
    }

    public User(String userName_zjp, String phone_zjp, String password_zjp, String gender_zjp, String createdTime_zjp) {
        this.phone_zjp = phone_zjp;
        this.password_zjp = password_zjp;
        this.userName_zjp = userName_zjp;
        this.gender_zjp = gender_zjp;
        this.createdTime_zjp = createdTime_zjp;
    }

    public User() {
    }

    public long getUserId_zjp() {
        return userId_zjp;
    }

    public void setUserId_zjp(long userId_zjp) {
        this.userId_zjp = userId_zjp;
    }

    public String getPhone_zjp() {
        return phone_zjp;
    }

    public void setPhone_zjp(String phone_zjp) {
        this.phone_zjp = phone_zjp;
    }

    public String getPassword_zjp() {
        return password_zjp;
    }

    public void setPassword_zjp(String password_zjp) {
        this.password_zjp = password_zjp;
    }

    public String getUserName_zjp() {
        return userName_zjp;
    }

    public void setUserName_zjp(String userName_zjp) {
        this.userName_zjp = userName_zjp;
    }

    public String getGender_zjp() {
        return gender_zjp;
    }

    public void setGender_zjp(String gender_zjp) {
        this.gender_zjp = gender_zjp;
    }

    public String getAvatarUrl_zjp() {
        return avatarUrl_zjp;
    }

    public void setAvatarUrl_zjp(String avatarUrl_zjp) {
        this.avatarUrl_zjp = avatarUrl_zjp;
    }

    public String getCreatedTime_zjp() {
        return createdTime_zjp;
    }

    public void setCreatedTime_zjp(String createdTime_zjp) {
        this.createdTime_zjp = createdTime_zjp;
    }
}
