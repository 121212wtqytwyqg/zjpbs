package com.zjp.service;

import com.zjp.entity.Favorites;
import com.zjp.entity.Package;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface PackageService {
    public List<Package> selectByMerchantId(long merchantId);
    public List<Package> getPackagesByMerchantId(long merchantId);
    public int addPackage(Package pkg);
    public int updatePackage(Package pkg);
    public int updateStatus(Package pkg);

    public Package getPackageById(long packageId);
    public List<Package> getPackagesByStyle(long styleId);
    public Package getPackageByappointmentId(long appointmentId);
    public List<Package> getAllPackages();

    public List<Favorites> getFavoritesByUserId(long userId);
    public Favorites getFavoriteByUserAndPackage(long userId,long packageId);
    public int updateFavorite(Favorites favorites);
    public int addFavorite(Favorites favorites);
    public List<Favorites> getFavoritesByUserIdAndStatus(long userId);
}
