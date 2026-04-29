package com.zjp.entity;

public class FinalPhotos {
   long finalPhotoId_zjp;
    long appointmentId_zjp;
    long  userId_zjp ;
    long merchantId_zjp;
   String fileUrl_zjp;
    boolean isConfirmed_zjp;
   String createdTime_zjp;

    public long getFinalPhotoId_zjp() {
        return finalPhotoId_zjp;
    }

    public void setFinalPhotoId_zjp(long finalPhotoId_zjp) {
        this.finalPhotoId_zjp = finalPhotoId_zjp;
    }

    public long getAppointmentId_zjp() {
        return appointmentId_zjp;
    }

    public void setAppointmentId_zjp(long appointmentId_zjp) {
        this.appointmentId_zjp = appointmentId_zjp;
    }

    public long getUserId_zjp() {
        return userId_zjp;
    }

    public void setUserId_zjp(long userId_zjp) {
        this.userId_zjp = userId_zjp;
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

    public boolean isConfirmed_zjp() {
        return isConfirmed_zjp;
    }

    public void setConfirmed_zjp(boolean confirmed_zjp) {
        isConfirmed_zjp = confirmed_zjp;
    }

    public String getCreatedTime_zjp() {
        return createdTime_zjp;
    }

    public void setCreatedTime_zjp(String createdTime_zjp) {
        this.createdTime_zjp = createdTime_zjp;
    }
}
