package com.zjp.dao;

import com.zjp.entity.Reviews;
import org.apache.ibatis.annotations.Mapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository("rd")
@Mapper
public interface ReviewsDao {
   public Reviews getReviewByAppointmentId(long id);
   public int saveReview(Reviews rs);
   public List<Reviews> getReviewByPackegId(long packegId);
public Reviews getReviewById(long parentId_zjp);
public Reviews getReplyByParentIdAndMerchant(long parentId_zjp,long userId_zjp);
}
