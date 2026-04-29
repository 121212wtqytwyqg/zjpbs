package com.zjp.dao;

import com.zjp.entity.*;
import com.zjp.entity.Package;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository("md")
@Mapper
public interface MerchantDao {
    public Merchant selectMerchantByMerchantNameAndPwd(Merchant u);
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
    boolean updateMerchantPassword(@Param("merchantId") long merchantId,@Param("newPassword")String newPassword);
}
