package com.zjp.service.impl;

import com.zjp.dao.MessageDao;
import com.zjp.entity.Merchant;
import com.zjp.entity.Messages;
import com.zjp.entity.User;
import com.zjp.service.MessageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service("mss")
@Transactional
public class MessageServiceImpl implements MessageService {
    @Autowired
    MessageDao msd;

    @Override
    public List<Messages> selectAllMessagesByMerchantId(long senderId) {
        return msd.selectAllMessagesByMerchantId(senderId);
    }

    @Override
    public List<Messages> selectAllMessagesByUserId(long senderId) {
        return msd.selectAllMessagesByUserId(senderId);
    }

    @Override
    public List<Messages> selectMessagesBetween(long senderId, long receiverId, String senderType, String receiverType) {
        return msd.selectMessagesBetween(senderId,receiverId,senderType,receiverType);
    }

    @Override
    public int insertMessage(Messages msg) {
        return msd.insertMessage(msg);
    }

    @Override
    public int updateMessagesAsRead(Long senderId, String senderType, Long receiverId, String receiverType) {
        return msd.updateMessagesAsRead(senderId,senderType,receiverId,receiverType);
    }

    @Override
    public List<Merchant> selectMerchantsByUserId(long userId) {
        return msd.selectMerchantsByUserId(userId);
    }

    @Override
    public List<User> selectUsersByMerchantId(long merchantId) {
        return msd.selectUsersByMerchantId(merchantId);
    }

}
