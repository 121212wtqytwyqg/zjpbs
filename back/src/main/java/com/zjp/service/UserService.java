package com.zjp.service;

import com.zjp.entity.Package;
import com.zjp.entity.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface UserService {
    public User selectUserByUserNameAndPwd(User u);
    public User selectUserByPhone(String phone);
    public int addUser(User u);
    public User selectUserByUserName(String username);
    public int updateUserImageUrl(User u);
    public List<Package> selectAllPackage();
    public User getUserById(long userId);
    int updateById (User user);
}
