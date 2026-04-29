package com.zjp.dao;

import com.zjp.entity.Admin;
import com.zjp.entity.Merchant;
import com.zjp.entity.Style;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository("ad")
@Mapper
public interface AdminDao {
    public Admin selectAdminByAdminNameAndPwd(Admin a);
    public List<Merchant> selectAllMerchant();
    public int updateMerchantStatus(Merchant merchant);
    public Admin selectAdminByName(String name);
}
