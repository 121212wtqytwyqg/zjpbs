package com.zjp.service.impl;

import com.zjp.dao.AdminDao;
import com.zjp.dao.UserDao;
import com.zjp.entity.Admin;
import com.zjp.entity.Merchant;
import com.zjp.entity.Style;
import com.zjp.service.AdminService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service("as")
@Transactional
public class AdminServiceImpl implements AdminService {
    @Autowired
    AdminDao ad;
    @Override
    public Admin selectAdminByAdminNameAndPwd(Admin a) {
        return ad.selectAdminByAdminNameAndPwd(a);
    }

    @Override
    public List<Merchant> selectAllMerchant() {
        return ad.selectAllMerchant();
    }

    @Override
    public int updateMerchantStatus(Merchant merchant) {
        return ad.updateMerchantStatus(merchant);
    }

    @Override
    public Admin selectAdminByName(String name) {
        return ad.selectAdminByName(name);
    }


}
