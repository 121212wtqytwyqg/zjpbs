package com.zjp.dao;

import com.zjp.entity.Favorites;
import com.zjp.entity.Package;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
@Repository("pd")
@Mapper
public interface PackageDao {
    public List<Package> selectByMerchantId(long merchantId);
    public List<Package> getPackagesByMerchantId(long merchantId);
    public int addPackage(Package pkg);
    public int updatePackage(Package pkg);
    public int updateStatus(Package pkg);
    public Package getPackageById(long packageId);
    public Package getPackageByappointmentId(long appointmentId);
    public List<Package> getPackagesByStyle(long styleId);
    public List<Package> getAllPackages();

    public List<Favorites> getFavoritesByUserId(long userId);
    public Favorites getFavoriteByUserAndPackage(@Param("userId") long userId,@Param("packageId") long packageId);
    public int updateFavorite(Favorites favorites);
    public int addFavorite(Favorites favorites);
    public List<Favorites> getFavoritesByUserIdAndStatus(long userId);

}
