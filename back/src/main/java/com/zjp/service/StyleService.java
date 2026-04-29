package com.zjp.service;

import com.zjp.entity.Style;

import java.util.List;

public interface StyleService {
    public List<Style> selectAll();
    public int addStyle(Style style);
    public int updateStyle(Style style);
    public int deleteStyle(long styleId);
}
