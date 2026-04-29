package com.zjp.entity;

public class OriginalPhotos {
   long photoId_zjp;
   long appointmentId_zjp;
    long merchantId_zjp ;
   long userId_zjp;
   String fileUrl_zjp;
   String createdTime_zjp ;
String  status_zjp;
    public long getPhotoId_zjp() {
        return photoId_zjp;
    }

    public void setPhotoId_zjp(long photoId_zjp) {
        this.photoId_zjp = photoId_zjp;
    }

    public long getUserId_zjp() {
        return userId_zjp;
    }

    public void setUserId_zjp(long userId_zjp) {
        this.userId_zjp = userId_zjp;
    }

    public String getStatus_zjp() {
        return status_zjp;
    }

    public void setStatus_zjp(String status_zjp) {
        this.status_zjp = status_zjp;
    }

    public long getAppointmentId_zjp() {
        return appointmentId_zjp;
    }

    public void setAppointmentId_zjp(long appointmentId_zjp) {
        this.appointmentId_zjp = appointmentId_zjp;
    }

    public long getMerchantId_zjp() {
        return merchantId_zjp;
    }

    public void setMerchantId_zjp(long merchantId_zjp) {
        this.merchantId_zjp = merchantId_zjp;
    }

    public String getFileUrl_zjp() {
        return fileUrl_zjp;
    }

    public void setFileUrl_zjp(String fileUrl_zjp) {
        this.fileUrl_zjp = fileUrl_zjp;
    }

    public String getCreatedTime_zjp() {
        return createdTime_zjp;
    }

    public void setCreatedTime_zjp(String createdTime_zjp) {
        this.createdTime_zjp = createdTime_zjp;
    }
}
