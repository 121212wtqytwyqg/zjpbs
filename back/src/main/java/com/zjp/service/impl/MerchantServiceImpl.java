package com.zjp.service.impl;

import com.zjp.dao.MerchantDao;
import com.zjp.entity.Merchant;
import com.zjp.entity.User;
import com.zjp.service.MerchantService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service("ms")
@Transactional
public class MerchantServiceImpl implements MerchantService {
    @Autowired
    MerchantDao md;

    @Override
    public Merchant selectMerchantByUserNameAndPwd(Merchant u) {
        return md.selectMerchantByMerchantNameAndPwd(u);
    }

    @Override
    public int addMerchant(Merchant u) {
        return md.addMerchant(u);
    }

    @Override
    public Merchant selectMerchantByPhone(String phone) {
        return md.selectMerchantByPhone(phone);
    }

    @Override
    public Merchant selectMerchantByMerchantName(String merchantName) {
        return md.selectMerchantByMerchantName(merchantName);
    }

    @Override
    public int updateMerchantImageUrl(Merchant u) {
        return md.updateMerchantImageUrl(u);
    }

    @Override
    public Merchant getMerchantById(long merchantId) {
        return md.getMerchantById(merchantId);
    }


    @Override
    public String getMerchantImageUrl(long id) {
        return md.getMerchantImageUrl(id);
    }

    @Override
    public List<User> selectAllUser() {
        return md.selectAllUser();
    }

    @Override
    public int updatePhotoStatus(long photoId) {
        return md.updatePhotoStatus(photoId);
    }

    @Override
    public Merchant getMerchantByPackageId(long packageId) {
        return md.getMerchantByPackageId(packageId);
    }

    @Override
    public int updateMerchant(Merchant merchant) {
        return md.updateMerchant(merchant);
    }

    @Override
    public boolean updateMerchantPassword(long merchantId, String newPassword) {
        return md.updateMerchantPassword(merchantId,newPassword);
    }


}
