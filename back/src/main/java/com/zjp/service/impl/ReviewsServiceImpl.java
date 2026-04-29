package com.zjp.service.impl;

import com.zjp.dao.ReviewsDao;
import com.zjp.dao.StyleDao;
import com.zjp.entity.Reviews;
import com.zjp.service.ReviewsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service("rs")
@Transactional
public class ReviewsServiceImpl implements ReviewsService {
    @Autowired
    ReviewsDao rd;
    @Override
    public Reviews getReviewByAppointmentId(long id) {
        return rd.getReviewByAppointmentId(id);
    }

    @Override
    public int saveReview(Reviews rs) {
        return rd.saveReview(rs);
    }

    @Override
    public List<Reviews> getReviewByPackegId(long packegId) {
        return rd.getReviewByPackegId(packegId);
    }

    @Override
    public Reviews getReviewById(long parentId_zjp) {
        return rd.getReviewById(parentId_zjp);
    }

    @Override
    public Reviews getReplyByParentIdAndMerchant(long parentId_zjp, long userId_zjp) {
        return rd.getReplyByParentIdAndMerchant(parentId_zjp,userId_zjp);
    }

}
