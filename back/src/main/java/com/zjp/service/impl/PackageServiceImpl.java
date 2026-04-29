package com.zjp.service.impl;

import com.zjp.dao.PackageDao;
import com.zjp.dao.StyleDao;
import com.zjp.entity.Favorites;
import com.zjp.entity.Package;
import com.zjp.service.PackageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service("ps")
@Transactional
public class PackageServiceImpl implements PackageService {
    @Autowired
    PackageDao pd;

    @Override
    public List<Package> selectByMerchantId(long merchantId) {
        return pd.selectByMerchantId(merchantId);
    }

    @Override
    public List<Package> getPackagesByMerchantId(long merchantId) {
        return pd.getPackagesByMerchantId(merchantId);
    }

    @Override
    public int addPackage(Package pkg) {
        return pd.addPackage(pkg);
    }

    @Override
    public int updatePackage(Package pkg) {
        return pd.updatePackage(pkg);
    }

    @Override
    public int updateStatus(Package pkg) {
        return pd.updateStatus(pkg);
    }

    @Override
    public Package getPackageById(long packageId) {
        return pd.getPackageById(packageId);
    }

    @Override
    public List<Package> getPackagesByStyle(long styleId) {
        return pd.getPackagesByStyle(styleId);
    }

    @Override
    public Package getPackageByappointmentId(long appointmentId) {
        return pd.getPackageByappointmentId(appointmentId);
    }

    @Override
    public List<Package> getAllPackages() {
        return pd.getAllPackages();
    }

    @Override
    public List<Favorites> getFavoritesByUserId(long userId) {
        return pd.getFavoritesByUserId(userId);
    }

    @Override
    public Favorites getFavoriteByUserAndPackage(long userId, long packageId) {
        return pd.getFavoriteByUserAndPackage(userId,packageId);
    }

    @Override
    public int updateFavorite(Favorites favorites) {
        return pd.updateFavorite(favorites);
    }

    @Override
    public int addFavorite(Favorites favorites) {
        return pd.addFavorite(favorites);
    }

    @Override
    public List<Favorites> getFavoritesByUserIdAndStatus(long userId) {
        return pd.getFavoritesByUserIdAndStatus(userId);
    }
}
