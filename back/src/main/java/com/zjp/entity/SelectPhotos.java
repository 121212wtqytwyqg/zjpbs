package com.zjp.entity;

public class SelectPhotos {
   long selectionId_zjp ;
   long appointmentId_zjp;
   long userId_zjp;
   long merchantId_zjp;
   String originalPhotos_zjp ;
   String retouchedPhotos_zjp ;
   double extraFee_zjp;
   String content_zjp;
   String createdTime_zjp ;

    public SelectPhotos() {
    }

    public long getSelectionId_zjp() {
        return selectionId_zjp;
    }

    public void setSelectionId_zjp(long selectionId_zjp) {
        this.selectionId_zjp = selectionId_zjp;
    }

    public long getAppointmentId_zjp() {
        return appointmentId_zjp;
    }

    public void setAppointmentId_zjp(long appointmentId_zjp) {
        this.appointmentId_zjp = appointmentId_zjp;
    }

    public String getContent_zjp() {
        return content_zjp;
    }

    public void setContent_zjp(String content_zjp) {
        this.content_zjp = content_zjp;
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

    public String getOriginalPhotos_zjp() {
        return originalPhotos_zjp;
    }

    public void setOriginalPhotos_zjp(String originalPhotos_zjp) {
        this.originalPhotos_zjp = originalPhotos_zjp;
    }

    public String getRetouchedPhotos_zjp() {
        return retouchedPhotos_zjp;
    }

    public void setRetouchedPhotos_zjp(String retouchedPhotos_zjp) {
        this.retouchedPhotos_zjp = retouchedPhotos_zjp;
    }

    public double getExtraFee_zjp() {
        return extraFee_zjp;
    }

    public void setExtraFee_zjp(double extraFee_zjp) {
        this.extraFee_zjp = extraFee_zjp;
    }

    public String getCreatedTime_zjp() {
        return createdTime_zjp;
    }

    public void setCreatedTime_zjp(String createdTime_zjp) {
        this.createdTime_zjp = createdTime_zjp;
    }
}
