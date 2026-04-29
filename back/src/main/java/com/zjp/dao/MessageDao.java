package com.zjp.dao;

import com.zjp.entity.Merchant;
import com.zjp.entity.Messages;
import com.zjp.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository("msd")
@Mapper
public interface MessageDao {
    public List<Messages> selectAllMessagesByMerchantId(long senderId);
    public List<Messages> selectAllMessagesByUserId(long senderId);
    public List<Messages> selectMessagesBetween(
            @Param("senderId") long senderId,
            @Param("receiverId") long receiverId,
            @Param("senderType") String senderType,
            @Param("receiverType") String receiverType
    );
    public int insertMessage (Messages msg);
    public int updateMessagesAsRead( @Param("senderId") long senderId,
                                     @Param("senderType") String senderType,
                                     @Param("receiverId") long receiverId,
                                     @Param("receiverType") String receiverType);
    public List<Merchant> selectMerchantsByUserId(@Param("userId")long userId);
    public List<User> selectUsersByMerchantId(@Param("merchantId")long merchantId);
}
