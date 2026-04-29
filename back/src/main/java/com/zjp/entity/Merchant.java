package com.zjp.entity;

import org.springframework.web.multipart.MultipartFile;

public class Merchant {
    long merchantId_zjp;
    String merchantName_zjp;
    String avatarUrl_zjp;
    String shopName_zjp;
    String phone_zjp;
   String password_zjp;
     String businessLicense_zjp;
    String  province_zjp;
    String city_zjp;
    String district_zjp ;
   String address_zjp;
   String businessHours_zjp;
    String description_zjp;
     String status_zjp;
     String gender_zjp;
    String createdTime_zjp;
    String reason_zjp;
    MultipartFile headImage;
    double credit_zjp;

    public Merchant() {
    }

    public String getReason_zjp() {
        return reason_zjp;
    }

    public void setReason_zjp(String reason_zjp) {
        this.reason_zjp = reason_zjp;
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

    public Merchant(long merchantId_zjp, String avatarUrl_zjp) {
        this.merchantId_zjp = merchantId_zjp;
        this.avatarUrl_zjp = avatarUrl_zjp;
    }

    public Merchant(String merchantName_zjp, String shopName_zjp, String phone_zjp, String password_zjp, String businessLicense_zjp, String province_zjp, String city_zjp, String district_zjp, String address_zjp, String businessHours_zjp, String description_zjp, String gender_zjp, String createdTime_zjp) {
        this.merchantName_zjp = merchantName_zjp;
        this.shopName_zjp = shopName_zjp;
        this.phone_zjp = phone_zjp;
        this.password_zjp = password_zjp;
        this.businessLicense_zjp = businessLicense_zjp;
        this.province_zjp = province_zjp;
        this.city_zjp = city_zjp;
        this.district_zjp = district_zjp;
        this.address_zjp = address_zjp;
        this.businessHours_zjp = businessHours_zjp;
        this.description_zjp = description_zjp;
        this.gender_zjp = gender_zjp;
        this.createdTime_zjp = createdTime_zjp;
    }

    public String getProvince_zjp() {
        return province_zjp;
    }

    public void setProvince_zjp(String province_zjp) {
        this.province_zjp = province_zjp;
    }

    public String getCity_zjp() {
        return city_zjp;
    }

    public void setCity_zjp(String city_zjp) {
        this.city_zjp = city_zjp;
    }

    public String getDistrict_zjp() {
        return district_zjp;
    }

    public void setDistrict_zjp(String district_zjp) {
        this.district_zjp = district_zjp;
    }

    public String getGender_zjp() {
        return gender_zjp;
    }

    public void setGender_zjp(String gender_zjp) {
        this.gender_zjp = gender_zjp;
    }

    public Merchant(String merchantName_zjp, String password_zjp) {
        this.merchantName_zjp = merchantName_zjp;
        this.password_zjp = password_zjp;
    }

    public String getMerchantName_zjp() {
        return merchantName_zjp;
    }

    public void setMerchantName_zjp(String merchantName_zjp) {
        this.merchantName_zjp = merchantName_zjp;
    }

    public long getMerchantId_zjp() {
        return merchantId_zjp;
    }

    public void setMerchantId_zjp(long merchantId_zjp) {
        this.merchantId_zjp = merchantId_zjp;
    }

    public String getAvatarUrl_zjp() {
        return avatarUrl_zjp;
    }

    public void setAvatarUrl_zjp(String avatarUrl_zjp) {
        this.avatarUrl_zjp = avatarUrl_zjp;
    }

    public String getShopName_zjp() {
        return shopName_zjp;
    }

    public void setShopName_zjp(String shopName_zjp) {
        this.shopName_zjp = shopName_zjp;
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

    public String getBusinessLicense_zjp() {
        return businessLicense_zjp;
    }

    public void setBusinessLicense_zjp(String businessLicense_zjp) {
        this.businessLicense_zjp = businessLicense_zjp;
    }

    public String getAddress_zjp() {
        return address_zjp;
    }

    public void setAddress_zjp(String address_zjp) {
        this.address_zjp = address_zjp;
    }

    public String getBusinessHours_zjp() {
        return businessHours_zjp;
    }

    public void setBusinessHours_zjp(String businessHours_zjp) {
        this.businessHours_zjp = businessHours_zjp;
    }

    public String getDescription_zjp() {
        return description_zjp;
    }

    public void setDescription_zjp(String description_zjp) {
        this.description_zjp = description_zjp;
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
}
