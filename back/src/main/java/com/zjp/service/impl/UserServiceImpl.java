package com.zjp.service.impl;

import com.zjp.dao.UserDao;
import com.zjp.entity.Package;
import com.zjp.entity.User;
import com.zjp.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service("us")
@Transactional
public class UserServiceImpl implements UserService {
    @Autowired
    UserDao ud;

    @Override
    public User selectUserByUserNameAndPwd(User u) {
        User user=ud.selectUserByUserNameAndPwd(u);
        return user;
    }

    @Override
    public User selectUserByPhone(String phone) {
        return ud.selectUserByPhone(phone);
    }

    @Override
    public int addUser(User u) {
        int x=ud.addUser(u);
        return x;
    }

    @Override
    public User selectUserByUserName(String username) {
        User user=ud.selectUserByUserName(username);
        return user;
    }

    @Override
    public int updateUserImageUrl(User u) {
        int x=ud.updateUserImageUrl(u);
        return x;
    }

    @Override
    public List<Package> selectAllPackage() {
        return ud.selectAllPackage();
    }

    @Override
    public User getUserById(long userId) {
        return ud.getUserById(userId);
    }

    @Override
    public int updateById(User user) {
        return ud.updateById(user);
    }


}
