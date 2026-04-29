package com.zjp.service;

import com.zjp.entity.Reviews;

import java.util.List;

public interface ReviewsService {
    public Reviews getReviewByAppointmentId(long id);
    public int saveReview(Reviews rs);
    public List<Reviews> getReviewByPackegId(long packegId);
    public Reviews getReviewById(long parentId_zjp);
    public Reviews getReplyByParentIdAndMerchant(long parentId_zjp,long userId_zjp);

}
