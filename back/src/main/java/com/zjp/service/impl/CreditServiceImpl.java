package com.zjp.service.impl;

import com.zjp.dao.CreditDao;
import com.zjp.entity.Credits;
import com.zjp.entity.Merchant;
import com.zjp.entity.User;
import com.zjp.service.CreditService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service("cs")
@Transactional
public class CreditServiceImpl implements CreditService {
    @Autowired
    CreditDao cd;

    @Override
    public int addCredits(Credits credits) {
        return cd.addCredits(credits);
    }

    @Override
    public int updateUserCredit(User user) {
        return cd.updateUserCredit(user);
    }

    @Override
    public int updateMerchantCredit(Merchant merchant) {
        return cd.updateMerchantCredit(merchant);
    }

    @Override
    public List<Credits> selectCreditsByMerchantId(long merchantId) {
        return cd.selectCreditsByMerchantId(merchantId);
    }

    @Override
    public List<Credits> selectCreditsByUserId(long userId) {
        return cd.selectCreditsByUserId(userId);
    }

    @Override
    public double getDepositAppointmentsByMerchant(long merchantId) {
        return cd.getDepositAppointmentsByMerchant(merchantId);
    }
}
