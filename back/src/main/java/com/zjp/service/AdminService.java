package com.zjp.service;

import com.zjp.entity.Admin;
import com.zjp.entity.Merchant;
import com.zjp.entity.Style;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface AdminService {
    public Admin selectAdminByAdminNameAndPwd(Admin a);
    public List<Merchant> selectAllMerchant();
    public int updateMerchantStatus(Merchant merchant);
    public Admin selectAdminByName(String name);
}
