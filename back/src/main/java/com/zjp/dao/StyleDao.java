package com.zjp.dao;

import com.zjp.entity.Style;
import org.apache.ibatis.annotations.Mapper;
import org.springframework.stereotype.Repository;

import java.util.List;
@Repository("sd")
@Mapper
public interface StyleDao {
    public List<Style> selectAll();
    public int addStyle(Style style);
    public int updateStyle(Style style);
    public int deleteStyle(long styleId);
}
