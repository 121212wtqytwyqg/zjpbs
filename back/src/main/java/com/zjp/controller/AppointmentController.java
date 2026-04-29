package com.zjp.controller;

import com.zjp.entity.*;
import com.zjp.entity.Package;
import com.zjp.service.*;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import javax.transaction.Transactional;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")

// 这个是解决跨域问题的一种方法
@Controller
@RequestMapping("/appointment")
public class AppointmentController {

    @Autowired
    UserService us;
    @Autowired
    StyleService ss;
    @Autowired
    AdminService as;
    @Autowired
    PackageService ps;
    @Autowired
    AppointmentService aps;
    @Autowired
    MerchantService ms;
    @Autowired
    CreditService cs;
    @Autowired
    PhotosService pts;
    @Value("${qr.code.save.path:d:/upload/QRcode/}")
    private String qrCodeSavePath;


    static final Log logger = LogFactory.getLog(com.zjp.controller.UserController.class);

    @PostMapping("/addAppointment")
    @ResponseBody
    public Map<String, Object> createAppointment(
            @RequestParam("packageId_zjp") Long packageId,
            @RequestParam("merchantId_zjp") Long merchantId,
            @RequestParam("scene_zjp") String scene,
            @RequestParam(value = "address_zjp", required = false) String address,
            @RequestParam("appointmentTime_zjp") @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss") String appointmentTime,
            @RequestParam(value = "specialRequests_zjp", required = false) String specialRequests,
            @RequestParam("depositAmount_zjp") Double depositAmount,
            HttpSession session) {

        Map<String, Object> result = new HashMap<>();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        String createdTime_zjp = sdf.format(System.currentTimeMillis());

        try {
            // 从session获取用户ID
            User user = (User) session.getAttribute("u");
            if (user == null) {
                result.put("success", false);
                result.put("message", "用户未登录");
                return result;
            }

            Package pkg = ps.getPackageById(packageId);
            Merchant merchant = ms.getMerchantById(merchantId);

            // 根据场景确定地址
            String finalAddress;
            if ("室内".equals(scene)) {
                // 使用商家地址
                finalAddress = merchant.getProvince_zjp() + merchant.getCity_zjp() +
                        merchant.getDistrict_zjp() + merchant.getAddress_zjp();
            } else {
                // 使用用户填写的地址
                finalAddress = address;
            }

            // 创建预约对象
            Appointment appointment = new Appointment();
            appointment.setUserId_zjp(user.getUserId_zjp());
            appointment.setPackageId_zjp(packageId);
            appointment.setMerchantId_zjp(merchantId);
            appointment.setScene_zjp(scene);
            appointment.setAddress_zjp(finalAddress);  // 使用确定的地址
            appointment.setAppointmentTime_zjp(appointmentTime);
            appointment.setSpecialRequests_zjp(specialRequests);
            appointment.setDepositAmount_zjp(depositAmount);
            appointment.setTotalAmount_zjp(pkg.getPrice_zjp());
            appointment.setCreatedTime_zjp(createdTime_zjp);

            // 保存预约
            int row1 = aps.addAppointment(appointment);


            if(user.getCredit_zjp()<depositAmount)
            {
                result.put("success", false);
                result.put("message", "当前积分不足，无法预约,请前往积分管理充值积分");
                return result;
            }
            //修改积分
            double userCredit = user.getCredit_zjp() - depositAmount;
            user.setCredit_zjp(userCredit);
            int x = cs.updateUserCredit(user);
            double merchantCredit = merchant.getCredit_zjp() + depositAmount;
            merchant.setCredit_zjp(merchantCredit);
            int y = cs.updateMerchantCredit(merchant);
            //添加支付记录
            Credits credits = new Credits();
            credits.setAppointmentId_zjp(appointment.getAppointmentId_zjp());
            credits.setUserId_zjp(user.getUserId_zjp());
            credits.setMerchantId_zjp(merchantId);
            credits.setAmount_zjp(depositAmount);
            credits.setPaymentType_zjp("押积分");
            credits.setReason_zjp("用户预约扣押的积分");
            credits.setCreditsType_zjp("user_to_merchant");
            int row2 = cs.addCredits(credits);
            if (row1 > 0 && row2 > 0 && x > 0 && y > 0) {
                session.setAttribute("u", user);
                result.put("success", true);
                return result;
            } else {
                result.put("success", false);
                result.put("message", "创建预约失败");
                return result;
            }
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "系统错误: " + e.getMessage());
        }
        return result;
    }


    @RequestMapping("/showMerchantAappointment")
    public String showMerchantAappointment(Model model, HttpSession session) {

        Merchant merchant = (Merchant) session.getAttribute("m");
        List<Appointment> appointments = aps.selectAppointmentByMerchantId(merchant.getMerchantId_zjp());
        List<Package> packages = us.selectAllPackage();
        List<Style> styles = ss.selectAll();
        List<User> users = ms.selectAllUser();
        List<SelectPhotos> selectPhotos=pts.getAllSelectionsByMerchantId(merchant.getMerchantId_zjp());
        model.addAttribute("selectPhotos",selectPhotos);
        model.addAttribute("userList", users);
        model.addAttribute("styleList", styles);
        model.addAttribute("packageList", packages);
        model.addAttribute("appointments", appointments);
        return "ShowMerchantAappointment";
    }

    @RequestMapping("/showUserAappointment")
    public String showUserAappointment(Model model, HttpSession session) {
        User user = (User) session.getAttribute("u");
        List<Appointment> appointments = aps.selectAppointmentByUserId(user.getUserId_zjp());
        List<Package> packages = us.selectAllPackage();
        List<Style> styles = ss.selectAll();
        List<Merchant> merchants = as.selectAllMerchant();
        List<SelectPhotos> selectPhotos=pts.getAllSelectionsByUserId(user.getUserId_zjp());
        model.addAttribute("selectPhotos",selectPhotos);
        model.addAttribute("merchantList", merchants);
        model.addAttribute("styleList", styles);
        model.addAttribute("pkgList", packages);
        model.addAttribute("appointments", appointments);
        return "showUserAappointment";
    }

    // 每5分钟执行一次
    @Scheduled(fixedRate = 300000) // 5分钟 = 300,000 毫秒
    @Transactional
    public void autoCancelExpiredAppointments() {
        // 获取当前时间（格式需与数据库中 appointmentTime_zjp 一致）
        String currentTime = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));

        // 查询所有状态为“待确认”且预约时间已过期的预约
        List<Appointment> expiredAppointments = aps.findExpiredAppointments(currentTime);

        for (Appointment appt : expiredAppointments) {
            // 设置取消原因
            String cancelReason = "系统自动取消：预约时间已过期（" + appt.getAppointmentTime_zjp() + "）";

            // 执行取消逻辑
            handleAutoCancel(appt, cancelReason);
        }
    }

    private void handleAutoCancel(Appointment appointment, String cancelReason) {
        try {
            // 1. 获取用户和商户
            User user = us.getUserById(appointment.getUserId_zjp());
            Merchant merchant = ms.getMerchantById(appointment.getMerchantId_zjp());

            if (merchant == null || user == null) return;

            // 2. 检查商户积分是否足够
            if (merchant.getCredit_zjp() < appointment.getDepositAmount_zjp()) {

                return;
            }

            // 3. 退还用户积分
            double newUserCredit = user.getCredit_zjp() + appointment.getDepositAmount_zjp();
            user.setCredit_zjp(newUserCredit);
            cs.updateUserCredit(user);

            double newMerchantCredit = merchant.getCredit_zjp() - appointment.getDepositAmount_zjp();
            merchant.setCredit_zjp(newMerchantCredit);
            cs.updateMerchantCredit(merchant);

            // 4. 记录积分变动
            Credits creditRecord = new Credits();
            creditRecord.setAppointmentId_zjp(appointment.getAppointmentId_zjp());
            creditRecord.setUserId_zjp(appointment.getUserId_zjp());
            creditRecord.setMerchantId_zjp(appointment.getMerchantId_zjp());
            creditRecord.setAmount_zjp(appointment.getDepositAmount_zjp());
            creditRecord.setPaymentType_zjp("退积分");
            creditRecord.setReason_zjp(cancelReason);
            creditRecord.setCreditsType_zjp("merchant_to_user");
            cs.addCredits(creditRecord);

            // 5. 更新预约状态为“已取消”
            aps.cancelAppointment(appointment.getAppointmentId_zjp(), cancelReason);

        } catch (Exception e) {
            // 记录日志（建议使用 log4j 或 slf4j）
            e.printStackTrace();
        }
    }

    @PostMapping("/cancel")
    @ResponseBody
    public Map<String, Object> cancelAppointment(
            @RequestParam("appointmentId") long appointmentId,
            @RequestParam("cancelReason") String cancelReason, HttpSession session) {

        Map<String, Object> result = new HashMap<>();
        try {
            Appointment appointment = aps.getAppointmentById(appointmentId);
            if (appointment == null) {
                result.put("success", false);
                result.put("message", "预约不存在");
                return result;
            }
            //修改积分
            User user = us.getUserById(appointment.getUserId_zjp());
            Merchant merchant = ms.getMerchantById(appointment.getMerchantId_zjp());

            if (merchant.getCredit_zjp()<appointment.getDepositAmount_zjp())
            {
                result.put("success", false);
                result.put("message", "商家积分不够，暂时无法取消");
                return result;
            }
            //修改积分
            double userCredit = user.getCredit_zjp() + appointment.getDepositAmount_zjp();
            user.setCredit_zjp(userCredit);
            int x = cs.updateUserCredit(user);
            double merchantCredit = merchant.getCredit_zjp() - appointment.getDepositAmount_zjp();
            merchant.setCredit_zjp(merchantCredit);
            int y = cs.updateMerchantCredit(merchant);
            //退积分
            Credits credits = new Credits();
            credits.setAppointmentId_zjp(appointment.getAppointmentId_zjp());
            credits.setUserId_zjp(appointment.getUserId_zjp());
            credits.setPaymentType_zjp("退积分");
            credits.setMerchantId_zjp(appointment.getMerchantId_zjp());
            credits.setAmount_zjp(appointment.getDepositAmount_zjp());
            credits.setReason_zjp(cancelReason);
            credits.setCreditsType_zjp("merchant_to_user");

            int row2 = cs.addCredits(credits);
            if ( x > 0 && y > 0 && row2 > 0) {

                //取消预约成功
                boolean success = aps.cancelAppointment(appointmentId, cancelReason);
                if (success)
                {
                    session.setAttribute("u", user);
                    session.setAttribute("m", merchant);
                    result.put("success", success);
                    result.put("message", success ? "预约取消成功" : "预约取消失败");
                }
            }
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "系统错误: " + e.getMessage());
            e.printStackTrace();
        }
        return result;
    }

    @PostMapping("/updateAppointmentStatus")
    @ResponseBody
    public Map<String, Object> updateAppointmentStatus(
            @RequestParam("appointmentId") Long appointmentId,
            @RequestParam("status") String status,
            HttpSession session,
            @RequestParam(value = "qrCodeData", required = false) String qrCodeData,
            @RequestParam(value = "qrContent", required = false) String qrContent,
            @RequestParam(value = "expiryTime", required = false) String expiryTime) {

        Map<String, Object> result = new HashMap<>();
        try {

            if ("待到达".equals(status) && qrCodeData != null) {
                // 保存二维码信息到数据库或文件系统
                boolean qrSaved = saveQRCodeInfo(appointmentId, qrCodeData, qrContent, expiryTime);
                if (!qrSaved) {
                    result.put("success", false);
                    result.put("message", "状态更新失败，二维码保存失败");
                    return result;
                }
            }
            Appointment appointment=aps.getAppointmentById(appointmentId);
            Merchant merchant = (Merchant) session.getAttribute("m");
            User user=us.getUserById(appointment.getUserId_zjp());
            //修改积分
            if ("待完成".equals(status))
            {
               if (merchant.getCredit_zjp()<200)
               {
                   result.put("success", false);
                   result.put("message", "状态更新失败，当前商家的积分不足扣押");
               }
                //添加支付记录
                //退还用户的押分
                Credits credits2 = new Credits();
                credits2.setAppointmentId_zjp(appointmentId);
                credits2.setUserId_zjp(appointment.getUserId_zjp());
                credits2.setMerchantId_zjp(appointment.getMerchantId_zjp());
                credits2.setAmount_zjp(appointment.getDepositAmount_zjp());
                credits2.setPaymentType_zjp("退积分");
                credits2.setReason_zjp("退还用户预约时扣押的积分");
                credits2.setCreditsType_zjp("merchant_to_user");
                int row1 = cs.addCredits(credits2);
                //修改积分
                double userCredit = user.getCredit_zjp()+appointment.getDepositAmount_zjp();
                user.setCredit_zjp(userCredit);
                int x = cs.updateUserCredit(user);
                double merchantCredit = merchant.getCredit_zjp()-appointment.getDepositAmount_zjp();
                merchant.setCredit_zjp(merchantCredit);
                int y = cs.updateMerchantCredit(merchant);
                if (row1<0||x<0||y<0) {
                    result.put("success", false);
                    result.put("message", "状态更新成功但积分扣除失败");
                    return result;
                }
            }
            // 调用服务层更新状态
            boolean success = aps.updateAppointmentStatus(appointmentId, status);
            if (success) {
                result.put("success", true);
                result.put("message", "状态更新成功");
            } else {
                result.put("success", false);
                result.put("message", "状态更新失败，预约可能不存在");
            }
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "状态更新失败: " + e.getMessage());
        }
        return result;
    }

    private boolean saveQRCodeInfo(Long appointmentId, String qrCodeData, String qrContent, String expiryTime) {
        try {
            // 将Base64数据转换为图片文件
            String qrCodePath = saveQRCodeToFile(appointmentId, qrCodeData);

            // 将二维码信息保存到数据库
            // 这里需要根据您的数据库结构实现
            Appointment appointment = aps.getAppointmentById(appointmentId);
            appointment.setQRcode_zjp(qrCodePath);
            int row = aps.updateQRCodePath(appointment);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }


    private String saveQRCodeToFile(Long appointmentId, String qrCodeData) throws IOException {
        // 解析Base64数据
        String base64Data = qrCodeData.split(",")[1];
        byte[] imageData = Base64.getDecoder().decode(base64Data);

        // 创建文件路径
        String uploadDir = "d:/upload/QRcode/";
        File dir = new File(uploadDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }

        String fileName = "qr_code_" + appointmentId + "_" + System.currentTimeMillis() + ".svg";
        String filePath = uploadDir + fileName;

        // 保存文件
        Files.write(Paths.get(filePath), imageData);

        return "/QRcode/" + fileName;
    }

//    获取预约详情
    @GetMapping("/getAppointmentDetails")
    @ResponseBody
    public Map<String, Object> getAppointmentDetails(@RequestParam("appointmentId") Long appointmentId) {
        Map<String, Object> result = new HashMap<>();
        try {
            // 根据appointmentId查询预约详情
            Appointment appointment = aps.getAppointmentById(appointmentId);
            if (appointment != null) {
                result.put("success", true);
                result.put("data", appointment);
            } else {
                result.put("success", false);
                result.put("message", "预约不存在");
            }
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "获取预约详情失败: " + e.getMessage());
        }
        return result;
    }
//更新支付状态
    @PostMapping("/updatePaymentStatus")
    @ResponseBody
    public Map<String, Object> updatePaymentStatus(
            @RequestParam("appointmentId") Long appointmentId,
            @RequestParam("payStatus") String payStatus) {

        Map<String, Object> result = new HashMap<>();
        try {
            int updated = aps.updatePaymentStatus(appointmentId, payStatus);
            if (updated > 0) {
                result.put("success", true);
            } else {
                result.put("success", false);
                result.put("message", "未找到对应预约或状态未变更");
            }
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "系统异常：" + e.getMessage());
        }
        return result;
    }
}

