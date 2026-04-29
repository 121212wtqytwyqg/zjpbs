package com.zjp.entity;

public class Package {
   long packageId_zjp;
   long merchantId_zjp;
     String packageName_zjp;
   double price_zjp ;
   int shootingDuration_zjp ;
   long styleId_zjp;
   String scene_zjp;
   int personCount_zjp;
   int originalcount_zjp ;
    int retouched_zjp ;
   String containsContent_zjp;
   double extraRetouched_zjp;
    double extraOriginal_zjp;
    String status_zjp;
    String createdTime_zjp;
   String sampleImages_zjp;
   double depositAmount_zjp;

    public Package() {
    }

    public double getExtraRetouched_zjp() {
        return extraRetouched_zjp;
    }

    public void setExtraRetouched_zjp(double extraRetouched_zjp) {
        this.extraRetouched_zjp = extraRetouched_zjp;
    }

    public double getExtraOriginal_zjp() {
        return extraOriginal_zjp;
    }

    public void setExtraOriginal_zjp(double extraOriginal_zjp) {
        this.extraOriginal_zjp = extraOriginal_zjp;
    }

    public int getOriginalcount_zjp() {
        return originalcount_zjp;
    }

    public void setOriginalcount_zjp(int originalcount_zjp) {
        this.originalcount_zjp = originalcount_zjp;
    }

    public int getRetouched_zjp() {
        return retouched_zjp;
    }

    public void setRetouched_zjp(int retouched_zjp) {
        this.retouched_zjp = retouched_zjp;
    }

    public Package(long packageId_zjp, String status_zjp) {
        this.packageId_zjp = packageId_zjp;
        this.status_zjp = status_zjp;
    }

    public double getDepositAmount_zjp() {
        return depositAmount_zjp;
    }

    public void setDepositAmount_zjp(double depositAmount_zjp) {
        this.depositAmount_zjp = depositAmount_zjp;
    }

    public Package(long merchantId_zjp, String packageName_zjp, double price_zjp, int shootingDuration_zjp, long styleId_zjp,
                   String scene_zjp, double depositAmount_zjp,int personCount_zjp,
                   String containsContent_zjp,int originalcount_zjp,int retouched_zjp,double extraOriginal_zjp,double extraRetouched_zjp,String createdTime_zjp, String sampleImages_zjp) {
        this.merchantId_zjp = merchantId_zjp;
        this.packageName_zjp = packageName_zjp;
        this.price_zjp = price_zjp;
        this.shootingDuration_zjp = shootingDuration_zjp;
        this.styleId_zjp = styleId_zjp;
        this.scene_zjp = scene_zjp;
        this.depositAmount_zjp=depositAmount_zjp;
        this.personCount_zjp = personCount_zjp;
        this.containsContent_zjp = containsContent_zjp;
        this.originalcount_zjp = originalcount_zjp;
        this.retouched_zjp = retouched_zjp;
        this.extraRetouched_zjp=extraRetouched_zjp;
        this.extraOriginal_zjp=extraOriginal_zjp;
        this.createdTime_zjp = createdTime_zjp;
        this.sampleImages_zjp = sampleImages_zjp;
    }

    public long getPackageId_zjp() {
        return packageId_zjp;
    }

    public void setPackageId_zjp(long packageId_zjp) {
        this.packageId_zjp = packageId_zjp;
    }

    public long getMerchantId_zjp() {
        return merchantId_zjp;
    }

    public void setMerchantId_zjp(long merchantId_zjp) {
        this.merchantId_zjp = merchantId_zjp;
    }

    public String getPackageName_zjp() {
        return packageName_zjp;
    }

    public void setPackageName_zjp(String packageName_zjp) {
        this.packageName_zjp = packageName_zjp;
    }

    public double getPrice_zjp() {
        return price_zjp;
    }

    public void setPrice_zjp(double price_zjp) {
        this.price_zjp = price_zjp;
    }

    public int getShootingDuration_zjp() {
        return shootingDuration_zjp;
    }

    public void setShootingDuration_zjp(int shootingDuration_zjp) {
        this.shootingDuration_zjp = shootingDuration_zjp;
    }

    public long getStyleId_zjp() {
        return styleId_zjp;
    }

    public void setStyleId_zjp(long styleId_zjp) {
        this.styleId_zjp = styleId_zjp;
    }

    public String getScene_zjp() {
        return scene_zjp;
    }

    public void setScene_zjp(String scene_zjp) {
        this.scene_zjp = scene_zjp;
    }

    public int getPersonCount_zjp() {
        return personCount_zjp;
    }

    public void setPersonCount_zjp(int personCount_zjp) {
        this.personCount_zjp = personCount_zjp;
    }

    public String getContainsContent_zjp() {
        return containsContent_zjp;
    }

    public void setContainsContent_zjp(String containsContent_zjp) {
        this.containsContent_zjp = containsContent_zjp;
    }

    public String getStatus_zjp() {
        return status_zjp;
    }

    public void setStatus_zjp(String status_zjp) {
        this.status_zjp = status_zjp;
    }

    public String getCreatedTime_zjp() {
        return createdTime_zjp;
    }

    public void setCreatedTime_zjp(String createdTime_zjp) {
        this.createdTime_zjp = createdTime_zjp;
    }

    public String getSampleImages_zjp() {
        return sampleImages_zjp;
    }

    public void setSampleImages_zjp(String sampleImages_zjp) {
        this.sampleImages_zjp = sampleImages_zjp;
    }
}
