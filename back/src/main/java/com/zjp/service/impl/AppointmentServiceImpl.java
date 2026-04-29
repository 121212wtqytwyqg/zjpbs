package com.zjp.service.impl;

import com.zjp.dao.AppointmentDao;
import com.zjp.entity.Appointment;
import com.zjp.service.AppointmentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service("aps")
@Transactional
public class AppointmentServiceImpl implements AppointmentService {
    @Autowired
    AppointmentDao apd;

    @Override
    public int addAppointment(Appointment a) {
        return apd.addAppointment(a);
    }

    @Override
    public List<Appointment> selectAppointmentByUserId(long userId) {
        return apd.selectAppointmentByUserId(userId);
    }

    @Override
    public List<Appointment> selectAppointmentByMerchantId(long merchantId) {
        return apd.selectAppointmentByMerchantId(merchantId);
    }

    @Override
    public boolean cancelAppointment(long appointmentId, String cancelReason) {
        return apd.cancelAppointment(appointmentId,cancelReason);
    }

    @Override
    public boolean updateAppointmentStatus(long appointmentId, String status) {
        return apd.updateAppointmentStatus(appointmentId,status);
    }

    @Override
    public List<Appointment> selectAppointmentByUserIdAndStatus(long userId) {
        return apd.selectAppointmentByUserIdAndStatus(userId);
    }

    @Override
    public List<Appointment> selectAppointmentByUserIdAndStatus2(long userId) {
        return apd.selectAppointmentByUserIdAndStatus2(userId);
    }

    @Override
    public List<Appointment> selectAppointmentByUserIdAndStatus3(long userId) {
        return apd.selectAppointmentByUserIdAndStatus3(userId);
    }

    @Override
    public List<Appointment> selectAppointmentByMerchantIdAndStatus(long merchantId) {
        return apd.selectAppointmentByMerchantIdAndStatus(merchantId);
    }

    @Override
    public List<Appointment> selectAppointmentByMerchantIdAndStatus2(long merchantId) {
        return apd.selectAppointmentByMerchantIdAndStatus2(merchantId);
    }

    @Override
    public List<Appointment> selectAppointmentByMerchantIdAndStatus3(long merchantId) {
        return apd.selectAppointmentByMerchantIdAndStatus3(merchantId);
    }


    @Override
    public Appointment getAppointmentById(long id) {
        return apd.getAppointmentById(id);
    }

    @Override
    public int updateQRCodePath(Appointment appointment) {
        return apd.updateQRCodePath(appointment);
    }

    @Override
    public int updatePaymentStatus(long appointmentId, String payStatus) {
        return apd.updatePaymentStatus(appointmentId,payStatus);
    }

    @Override
    public List<Appointment> findExpiredAppointments(String currentTime) {
        return apd.findExpiredAppointments(currentTime);
    }

}
