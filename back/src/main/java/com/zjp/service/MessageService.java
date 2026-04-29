package com.zjp.service;

import com.zjp.entity.Merchant;
import com.zjp.entity.Messages;
import com.zjp.entity.User;

import java.util.List;

public interface MessageService {
    public List<Messages> selectAllMessagesByMerchantId(long senderId);
    public List<Messages> selectAllMessagesByUserId(long senderId);
    public List<Messages> selectMessagesBetween(long senderId, long receiverId,String senderType,String receiverType);
    public int insertMessage (Messages msg);
    public int updateMessagesAsRead(Long senderId, String senderType, Long receiverId, String receiverType);
    public List<Merchant> selectMerchantsByUserId(long userId);
    public List<User> selectUsersByMerchantId(long merchantId);
}
