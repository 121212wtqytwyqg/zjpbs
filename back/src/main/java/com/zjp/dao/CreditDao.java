package com.zjp.dao;

import com.zjp.entity.Credits;
import com.zjp.entity.Merchant;
import com.zjp.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository("cd")
@Mapper
public interface CreditDao {
    public int addCredits(Credits credits);
    public int updateUserCredit(User user);
    public int updateMerchantCredit(Merchant merchant);
    public List<Credits>selectCreditsByMerchantId(long merchantId);
    public List<Credits>selectCreditsByUserId(long userId);
public double getDepositAppointmentsByMerchant(long merchantId);
}
