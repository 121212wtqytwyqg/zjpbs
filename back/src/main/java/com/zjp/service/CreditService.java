package com.zjp.service;

import com.zjp.entity.Credits;
import com.zjp.entity.Merchant;
import com.zjp.entity.User;

import java.util.List;

public interface CreditService {
    public int addCredits(Credits credits);
    public int updateUserCredit(User user);
    public int updateMerchantCredit(Merchant merchant);
    public List<Credits>selectCreditsByMerchantId(long merchantId);
    public List<Credits>selectCreditsByUserId(long userId);
    public double getDepositAppointmentsByMerchant(long merchantId);
}
