package com.zjp.service.impl;

import com.zjp.dao.MerchantDao;
import com.zjp.dao.StyleDao;
import com.zjp.entity.Style;
import com.zjp.service.StyleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
@Service("ss")
@Transactional
public class StyleServiceImpl implements StyleService {
    @Autowired
    StyleDao sd;
    @Override
    public List<Style> selectAll() {
        return sd.selectAll();
    }

    @Override
    public int addStyle(Style style) {
        return sd.addStyle(style);
    }

    @Override
    public int updateStyle(Style style) {
        return sd.updateStyle(style);
    }

    @Override
    public int deleteStyle(long styleId) {
        return sd.deleteStyle(styleId);
    }
}
