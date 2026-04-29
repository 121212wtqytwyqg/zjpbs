package com.zjp.service;

import com.zjp.entity.Merchant;
import com.zjp.entity.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface MerchantService {
    public Merchant selectMerchantByUserNameAndPwd(Merchant u);
    public int addMerchant(Merchant u);
    public Merchant selectMerchantByPhone(String phone);
    public Merchant selectMerchantByMerchantName(String merchantName);
    public int updateMerchantImageUrl(Merchant u);
    public Merchant getMerchantById(long merchantId);
    public String getMerchantImageUrl(long id);
    public List<User> selectAllUser();
    public int updatePhotoStatus(long photoId);

    public Merchant getMerchantByPackageId(long packageId);
    int updateMerchant(Merchant merchant);
    boolean updateMerchantPassword(long merchantId,String newPassword);
}
