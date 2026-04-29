package com.zjp.dao;

import com.zjp.entity.FinalPhotos;
import com.zjp.entity.OriginalPhotos;
import com.zjp.entity.Package;
import com.zjp.entity.SelectPhotos;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Map;

@Repository("ptd")
@Mapper
public interface PhotosDao {
    public int addPhotos(OriginalPhotos optg);
    public List<OriginalPhotos> selectAllPhotosByMerchantId(long merchantId);
    public List<OriginalPhotos> selectAllPhotosByUserId(long userId);
    public OriginalPhotos findByAppointmentId(long appointmentId);
    public int updatePhotos(OriginalPhotos optg);

    public int insertSelection(SelectPhotos selection);
    public SelectPhotos getSelectionByAppointmentId(long appointmentId);
    public int updateSelection(Long selectionId);
   public List<SelectPhotos> getAllSelectionsByUserId(long userId);
    public List<SelectPhotos> getAllSelectionsByMerchantId(long merchantId);


    public int saveFinalPhoto(FinalPhotos finalPhotos);
    public List<FinalPhotos> getFinalPhotosByMerchantId(long merchantId);
    public List<FinalPhotos> getFinalPhotosByUserId(long userId);
    public FinalPhotos getFinalPhotoById(long id);
    public int markAsConfirmed(long id);
}
