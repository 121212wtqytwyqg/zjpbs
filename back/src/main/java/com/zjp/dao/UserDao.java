package com.zjp.dao;

import com.zjp.entity.Package;
import com.zjp.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository("ud")
@Mapper
public interface UserDao {
    public User selectUserByUserNameAndPwd(User u);
    public User selectUserByPhone(String phone);
    public int addUser(User u);
    public User selectUserByUserName(String username);
    public int updateUserImageUrl(User u);
    public String getUserImageUrl(long id);
    public List<Package> selectAllPackage();
    public User getUserById(long userId);
    int updateById (User user);
}
