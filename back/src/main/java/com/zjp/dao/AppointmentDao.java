package com.zjp.dao;

import com.zjp.entity.Appointment;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository("apd")
@Mapper
public interface AppointmentDao {
    public int addAppointment(Appointment a);
    public List<Appointment> selectAppointmentByUserId(long userId);
    public List<Appointment> selectAppointmentByMerchantId(long merchantId);
    public boolean cancelAppointment(@Param("appointmentId") long appointmentId,
                                     @Param("cancelReason") String cancelReason);
    public boolean updateAppointmentStatus(@Param("appointmentId") long appointmentId,
                                     @Param("status") String status);
    public List<Appointment>selectAppointmentByUserIdAndStatus(long userId);
    public List<Appointment>selectAppointmentByUserIdAndStatus2(long userId);
    public List<Appointment>selectAppointmentByUserIdAndStatus3(long userId);
    public List<Appointment> selectAppointmentByMerchantIdAndStatus(long merchantId);
    public List<Appointment> selectAppointmentByMerchantIdAndStatus2(long merchantId);
    public List<Appointment> selectAppointmentByMerchantIdAndStatus3(long merchantId);

    public Appointment getAppointmentById(long id);
    public int updateQRCodePath(Appointment appointment);
    public int updatePaymentStatus( @Param("appointmentId_zjp") long appointmentId,
                                    @Param("paymentStatus_zjp") String payStatus);

    public List<Appointment> findExpiredAppointments(String currentTime);

}
