package com.zjp.service.impl;

import com.zjp.dao.PackageDao;
import com.zjp.dao.PhotosDao;
import com.zjp.entity.FinalPhotos;
import com.zjp.entity.OriginalPhotos;
import com.zjp.entity.Package;
import com.zjp.entity.SelectPhotos;
import com.zjp.service.PhotosService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;

@Service("pts")
@Transactional
public class PhotosServiceImpl implements PhotosService {
    @Autowired
    PhotosDao ptd;
    @Override
    public int addPhotos(OriginalPhotos optg) {
        return ptd.addPhotos(optg);
    }

    @Override
    public List<OriginalPhotos> selectAllPhotosByMerchantId(long merchantId) {
        return ptd.selectAllPhotosByMerchantId(merchantId);
    }

    @Override
    public List<OriginalPhotos> selectAllPhotosByUserId(long userId) {
        return ptd.selectAllPhotosByUserId(userId);
    }

    @Override
    public OriginalPhotos findByAppointmentId(long appointmentId) {
        return ptd.findByAppointmentId(appointmentId);
    }

    @Override
    public int updatePhotos(OriginalPhotos optg) {
        return ptd.updatePhotos(optg);
    }


    @Override
    public int insertSelection(SelectPhotos selection) {
        return ptd.insertSelection(selection);
    }

    @Override
    public SelectPhotos getSelectionByAppointmentId(long appointmentId) {
        return ptd.getSelectionByAppointmentId(appointmentId);
    }

    @Override
    public int updateSelection(Long selectionId) {
        return ptd.updateSelection(selectionId);
    }

    @Override
    public List<SelectPhotos> getAllSelectionsByUserId(long userId) {
        return ptd.getAllSelectionsByUserId(userId);
    }

    @Override
    public List<SelectPhotos> getAllSelectionsByMerchantId(long merchantId) {
        return ptd.getAllSelectionsByMerchantId(merchantId);
    }

    @Override
    public int saveFinalPhoto(FinalPhotos finalPhotos) {
        return ptd.saveFinalPhoto(finalPhotos);
    }

    @Override
    public List<FinalPhotos> getFinalPhotosByMerchantId(long merchantId) {
        return ptd.getFinalPhotosByMerchantId(merchantId);
    }

    @Override
    public List<FinalPhotos> getFinalPhotosByUserId(long userId) {
        return ptd.getFinalPhotosByUserId(userId);
    }

    @Override
    public FinalPhotos getFinalPhotoById(long id) {
        return ptd.getFinalPhotoById(id);
    }

    @Override
    public int markAsConfirmed(long id) {
        return ptd.markAsConfirmed(id);
    }

}
