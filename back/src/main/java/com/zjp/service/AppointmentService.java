package com.zjp.service;

import com.zjp.entity.Appointment;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface AppointmentService {
    public int addAppointment(Appointment a);
    public List<Appointment> selectAppointmentByUserId(long userId);
    public List<Appointment> selectAppointmentByMerchantId(long merchantId);
    public boolean cancelAppointment(long appointmentId, String cancelReason);
    public boolean updateAppointmentStatus( long appointmentId, String status);
    public List<Appointment>selectAppointmentByUserIdAndStatus(long userId);
    public List<Appointment>selectAppointmentByUserIdAndStatus2(long userId);
    public List<Appointment>selectAppointmentByUserIdAndStatus3(long userId);
    public List<Appointment> selectAppointmentByMerchantIdAndStatus(long merchantId);
    public List<Appointment> selectAppointmentByMerchantIdAndStatus2(long merchantId);
    public List<Appointment> selectAppointmentByMerchantIdAndStatus3(long merchantId);

    public Appointment getAppointmentById(long id);
    public int updateQRCodePath(Appointment appointment);
    public int updatePaymentStatus(long appointmentId,String payStatus);

    public List<Appointment> findExpiredAppointments(String currentTime);

}
