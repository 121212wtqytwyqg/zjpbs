package com.zjp.controller;


import com.zjp.entity.*;
import com.zjp.entity.Package;
import com.zjp.service.*;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.*;
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
@Controller
@RequestMapping("/merchant")
public class MerchantController {
    static final Log logger= LogFactory.getLog(com.zjp.controller.UserController.class);

    @Autowired
    MerchantService ms;

    @Autowired
    StyleService ss;

    @Autowired
    PackageService ps;

    @Autowired
    UserService us;

    @Autowired
    AdminService as;

    @Autowired
    AppointmentService aps;

    @Autowired
    CreditService cs;

    @RequestMapping("/toMerchantMain")
    public String toMerchantMain(HttpSession session) {
        List<Package> packages=ps.getAllPackages();
        List<Merchant> merchants=as.selectAllMerchant();
        List<Style> styles=ss.selectAll();
        session.setAttribute("styles",styles);
        session.setAttribute("merchants",merchants);
        session.setAttribute("packages",packages);
        return "MerchantMain";
    }
    @RequestMapping("/reg")
    public String reg(@RequestParam String userName_zjp,
                      @RequestParam String pwd_zjp,
                      @RequestParam String phone_zjp,
                      @RequestParam String gender_zjp,
                      @RequestParam String shopName_zjp,
                      @RequestParam String description_zjp,
                      @RequestParam String province,
                      @RequestParam String city,
                      @RequestParam String district,
                      @RequestParam String merchant_address,
                      @RequestParam String startDay,
                      @RequestParam String endDay,
                      @RequestParam String openTime,
                      @RequestParam String closeTime,
                      @RequestParam("businessLicense") MultipartFile businessLicense,
                      HttpServletRequest req,
                      HttpServletResponse resp,HttpSession session) throws ServletException, IOException {
        // ✅ 检查用户名是否已存在（用户或商家）
        if (us.selectUserByUserName(userName_zjp) != null || ms.selectMerchantByMerchantName(userName_zjp) != null||as.selectAdminByName(userName_zjp)!=null) {
            logger.info("用户名已存在，请更换");
            req.setAttribute("mess", "用户名已存在，请更换");
            req.setAttribute("userName_zjp", userName_zjp);
            return "reg";
        }

        // ✅ 检查电话是否已存在（用户或商家）
        if (us.selectUserByPhone(phone_zjp) != null || ms.selectMerchantByPhone(phone_zjp) != null) {
            req.setAttribute("mess", "该手机号已被注册，请更换");
            req.setAttribute("userName_zjp", userName_zjp);
            return "reg";
        }

        // 处理营业执照文件上传
        String businessLicensePath = null;
        if (businessLicense != null && !businessLicense.isEmpty()) {
            try {
                // 1. 检查文件大小（限制10MB）
                long maxFileSize = 10 * 1024 * 1024; // 10MB
                if (businessLicense.getSize() > maxFileSize) {
                    req.setAttribute("mess", "文件大小不能超过10MB");
                    return "reg";
                }

                // 2. 检查文件名合法性
                String originalFilename = businessLicense.getOriginalFilename();
                if (originalFilename == null || !originalFilename.contains(".")) {
                    req.setAttribute("mess", "无效的文件名");
                    return "reg";
                }

                // 3. 生成唯一文件名（时间戳 + 随机数）
                String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
                String fileName = System.currentTimeMillis() + "_" +
                        UUID.randomUUID().toString().substring(0, 4) + fileExtension;

                // 4. 跨平台路径处理（Windows/Linux兼容）
                String baseDir = "d:" + File.separator + "upload" + File.separator + "license" + File.separator;
                File dir = new File(baseDir);
                if (!dir.exists()) {
                    dir.mkdirs();
                }

                // 5. 保存文件
                File targetFile = new File(dir, fileName);
                businessLicense.transferTo(targetFile);

                // 6. 存储相对路径到数据库（通过静态资源映射访问）
                businessLicensePath = "license/" + fileName;

            } catch (IOException e) {
                logger.error("营业执照上传失败", e);
                req.setAttribute("mess", "文件上传失败，请重试");
                return "reg";
            }
        } else {
            req.setAttribute("mess", "请选择有效的文件");
            return "reg";
        }

        // 格式化营业时间
        String businessHours = formatBusinessHours(startDay, endDay, openTime, closeTime);

        // 设置注册时间
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        String regTime = sdf.format(System.currentTimeMillis());

        // 创建商户对象并保存
        Merchant newMerchant = new Merchant(
                userName_zjp,
                shopName_zjp,
                phone_zjp,
                pwd_zjp,
                businessLicensePath,  // 营业执照路径
                province,
                city,
                district,
                merchant_address,
                businessHours,        // 营业时间
                description_zjp,
                gender_zjp,
                regTime
        );

        int x = ms.addMerchant(newMerchant);

        if (x >= 1) {
            // 注册成功后，将商户信息存入session以便展示
           session = req.getSession();
            session.setAttribute("merchant", newMerchant);
            req.setAttribute("userName_zjp",userName_zjp);
            logger.info("注册成功");
            req.getRequestDispatcher("/index.jsp").forward(req,resp);
        } else {
            req.setAttribute("userName_zjp", userName_zjp);
            req.setAttribute("mess", "注册失败，请重试");
            logger.info("注册失败");

        }
        return null;
    }

    // 辅助方法：格式化营业时间
    private String formatBusinessHours(String startDay, String endDay, String openTime, String closeTime) {
        // 将数字转换为星期几
        String[] weekDays = {"", "星期一", "星期二", "星期三", "星期四", "星期五", "星期六", "星期日"};
        String startDayStr = weekDays[Integer.parseInt(startDay)];
        String endDayStr = weekDays[Integer.parseInt(endDay)];

        // 格式化时间字符串
        return startDayStr + "至" + endDayStr + " " + openTime + "-" + closeTime;
    }

    @RequestMapping("/checkUserName")
    @ResponseBody
    public Map<String,Object> checkUserName(@RequestParam String userName_zjp)
    {
        Map<String,Object> result=new HashMap<>();
        if (us.selectUserByUserName(userName_zjp) != null || ms.selectMerchantByMerchantName(userName_zjp) != null||as.selectAdminByName(userName_zjp)!=null)
        {
            result.put("code",200);
            result.put("msg","该用户名可用");
        }else {
            result.put("code",500);
            result.put("msg","该用户名已存在，请更换");
        }
        return result;
    }

    @RequestMapping("/showHead")
    public String showHead(HttpSession session,HttpServletRequest req)
    {
        long id=((Merchant)session.getAttribute("m")).getMerchantId_zjp();
        String imageUrl=ms.getMerchantImageUrl(id);
        String showPath;
        if (imageUrl==null||"".equals(imageUrl))
        {
            showPath=null;
        }else {
            String fileName=imageUrl.substring(imageUrl.lastIndexOf("\\"));
            System.out.println(fileName);
            showPath=id+fileName;
            System.out.println(showPath);
            req.setAttribute("showPath",showPath);
        }
        return "head";
    }

    @PostMapping("/uploadAvatar")
    @ResponseBody
    public Map<String, Object> uploadAvatar(@RequestParam("avatar") MultipartFile file, HttpSession session) {
        Map<String, Object> result = new HashMap<>();

        try {
            // 验证文件是否为空
            if (file.isEmpty()) {
                result.put("success", false);
                result.put("message", "请选择要上传的图片");
                return result;
            }

            // 验证文件类型
            String contentType = file.getContentType();
            if (contentType == null || !contentType.startsWith("image/")) {
                result.put("success", false);
                result.put("message", "只支持图片文件上传");
                return result;
            }

            // 验证文件大小 (限制为2MB)
            if (file.getSize() > 2 * 1024 * 1024) {
                result.put("success", false);
                result.put("message", "图片大小不能超过2MB");
                return result;
            }

            // 获取当前登录商户
            Merchant merchant = (Merchant) session.getAttribute("m");
            if (merchant == null) {
                result.put("success", false);
                result.put("message", "商户未登录");
                return result;
            }

            // 生成唯一文件名
            String originalFilename = file.getOriginalFilename();
            String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
            String fileName = System.currentTimeMillis() + "_" + UUID.randomUUID().toString().substring(0, 8) + fileExtension;

            // 保存目录
            String saveDir = "d:/upload/avatarUrl/mercahnt/";
            File dir = new File(saveDir);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            // 保存文件
            File destFile = new File(dir, fileName);
            file.transferTo(destFile);

            // 更新商户头像URL (相对路径)
            String avatarUrl = "/avatarUrl/mercahnt/" + fileName;
            merchant.setAvatarUrl_zjp(avatarUrl);

            // 更新数据库中的商户信息
            // 假设您有merchantService.updateMerchantAvatar方法
            ms.updateMerchantImageUrl(new Merchant(merchant.getMerchantId_zjp(), avatarUrl));

            // 更新session中的商户信息
            session.setAttribute("m", merchant);

            result.put("success", true);
            result.put("avatarUrl", avatarUrl);
            result.put("message", "头像上传成功");

        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "头像上传失败: " + e.getMessage());
        }

        return result;
    }

    @RequestMapping("/toAddPackeage")
    public String toAddPackeage(Model model) {
        List<Style> styles = ss.selectAll();
        model.addAttribute("styleList",styles);
        return "AddPackage";
    }
    @RequestMapping("/toUpdatePackage")
    public String toUpdatePackeage(Model model,HttpSession session) {
        long id=((Merchant)session.getAttribute("m")).getMerchantId_zjp();
        List<Package> packages=ps.selectByMerchantId(id);
        List<Style> styles = ss.selectAll();
        model.addAttribute("styleList",styles);
        model.addAttribute("packageList",packages);
        return "UpadatePackage";
    }
    @RequestMapping("/logout")
    public String toLogout() {
        return "redirect:/index.jsp";
    }

    @RequestMapping(value = "/updatePhotoStatus", method = RequestMethod.POST)
    @ResponseBody
    public ResponseEntity<Map<String, Object>> updatePhotoStatus(@RequestParam long photoId) {
        Map<String, Object> response = new HashMap<>();

        try {
            int result = ms.updatePhotoStatus(photoId);
            if (result > 0) {
                response.put("success", true);
                response.put("message", "状态更新成功");
                return ResponseEntity.ok(response);
            } else {
                response.put("success", false);
                response.put("message", "未找到对应照片或更新失败");
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
            }
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", "服务器错误: " + e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
  //积分管理
    @RequestMapping("/toMerchantCreditManagement")
    public  String toMerchantCreditManagement(Model model,HttpSession session)
    {
        long id=((Merchant)session.getAttribute("m")).getMerchantId_zjp();
        List<Credits> credits=cs.selectCreditsByMerchantId(id);
        List<Appointment> appointments = aps.selectAppointmentByMerchantId(id);
        model.addAttribute("credits",credits);
        model.addAttribute("appointments",appointments);
        return "MerchantCreditManagement";
    }

  //店铺管理
    @RequestMapping("/toMerchantSetting")
    public  String toMerchantSetting(Model model,HttpSession session)
    {
        long id=((Merchant)session.getAttribute("m")).getMerchantId_zjp();
       Merchant merchant=ms.getMerchantById(id);
        return "MerchantSetting";
    }
    /**
     * 更新商户信息
     */
    @RequestMapping(value = "/updateMerchant", method = RequestMethod.POST)
    public String updateMerchant(
            @RequestParam("merchantId_zjp") Long merchantId,
            @RequestParam("merchantName_zjp") String merchantName,
            @RequestParam("gender_zjp") String gender,
            @RequestParam("shopName_zjp") String shopName,
            @RequestParam("startDay") String startDay,
            @RequestParam("endDay") String endDay,
            @RequestParam("openTime") String openTime,
            @RequestParam("closeTime") String closeTime,
            @RequestParam("province_zjp") String province,
            @RequestParam("city_zjp") String city,
            @RequestParam("district_zjp") String district,
            @RequestParam("address_zjp") String address,
            @RequestParam("phone_zjp") String phone,
            @RequestParam("description_zjp") String description,
            @RequestParam(value = "businessLicense", required = false) MultipartFile businessLicense,
            HttpServletRequest request,
            Model model) {

        try {
            // 1. 获取当前商户信息
            Merchant currentMerchant = (Merchant) request.getSession().getAttribute("m");
            if (currentMerchant == null || currentMerchant.getMerchantId_zjp() != merchantId) {
                model.addAttribute("error", "用户信息不匹配");
                return "MerchantSetting";
            }

            User u1=us.selectUserByUserName(merchantName);
            User u2=us.selectUserByPhone(phone);
            Merchant m1=ms.selectMerchantByMerchantName(merchantName);
            Merchant m2=ms.selectMerchantByPhone(phone);
            Admin a=as.selectAdminByName(merchantName);
            // ✅ 检查用户名是否已存在（用户或商家）,除了自己
            if (u1 != null||a!=null) {
                // 有普通用户用了这个用户名 → 冲突
                model.addAttribute("error", "用户名已存在，请更换");
                return "MerchantSetting";
            }
            if (m1 != null && m1.getMerchantId_zjp() != merchantId) {
                // 有其他商家用了这个用户名 → 冲突
                model.addAttribute("error", "用户名已存在，请更换");
                return "MerchantSetting";
            }

            // ✅ 检查电话是否已存在（用户或商家），除了自己
            if (u2 != null) {
                // 有用户用了这个手机号 → 冲突
                model.addAttribute("error", "该手机号已被注册，请更换");
                return "MerchantSetting";
            }
            if (m2 != null && m2.getMerchantId_zjp() != merchantId) {
                // 有其他商家用了这个手机号 → 冲突
                model.addAttribute("error", "该手机号已被注册，请更换");
                return "MerchantSetting";
            }
            // 2. 格式化营业时间
            String businessHours = formatBusinessHours(startDay, endDay, openTime, closeTime);

            // 3. 处理营业执照文件上传（如果有新文件）
            String businessLicensePath = currentMerchant.getBusinessLicense_zjp(); // 保持原有路径
            boolean hasNewLicense = false; // 标记是否上传了新的营业执照

            if (businessLicense != null && !businessLicense.isEmpty()) {
                businessLicensePath = handleBusinessLicenseUpload(businessLicense, request);
                hasNewLicense = true;
            }

            // 4. 创建更新对象
            Merchant updateMerchant = new Merchant();
            updateMerchant.setMerchantId_zjp(merchantId);
            updateMerchant.setMerchantName_zjp(merchantName);
            updateMerchant.setGender_zjp(gender);
            updateMerchant.setShopName_zjp(shopName);
            updateMerchant.setProvince_zjp(province);
            updateMerchant.setCity_zjp(city);
            updateMerchant.setPhone_zjp(phone);
            updateMerchant.setDistrict_zjp(district);
            updateMerchant.setAddress_zjp(address);

            updateMerchant.setBusinessHours_zjp(businessHours);
            updateMerchant.setDescription_zjp(description);
            updateMerchant.setBusinessLicense_zjp(businessLicensePath);

            // 5. 如果上传了新的营业执照，设置状态为“待处理”
            if (hasNewLicense) {
                updateMerchant.setStatus_zjp("待处理");
            }else {
                updateMerchant.setStatus_zjp(currentMerchant.getStatus_zjp());
            }
            // 6. 执行更新
            int success = ms.updateMerchant(updateMerchant);

            if (success > 0) {
                // 7. 更新session中的商户信息
                Merchant updatedMerchant = ms.getMerchantById(merchantId);
                request.getSession().setAttribute("m", updatedMerchant);
                model.addAttribute("success", "店铺信息更新成功");
            } else {
                model.addAttribute("error", "店铺信息更新失败");
            }

            // 重新加载数据到页面
            model.addAttribute("m", ms.getMerchantById(merchantId));
            return "MerchantSetting";

        } catch (Exception e) {
            logger.error("更新商户信息失败", e);
            model.addAttribute("error", "系统错误，请稍后重试");
            return "MerchantSetting";
        }
    }

    /**
     * 处理营业执照文件上传
     */
    private String handleBusinessLicenseUpload(MultipartFile businessLicense, HttpServletRequest request) {
        try {
            // 1. 检查文件大小（限制5MB，与前端一致）
            long maxFileSize = 5 * 1024 * 1024;
            if (businessLicense.getSize() > maxFileSize) {
                throw new RuntimeException("文件大小不能超过5MB");
            }

            // 2. 检查文件类型
            String originalFilename = businessLicense.getOriginalFilename();
            if (originalFilename == null || !originalFilename.contains(".")) {
                throw new RuntimeException("无效的文件名");
            }

            // 3. 验证文件格式
            String fileExtension = originalFilename.substring(originalFilename.lastIndexOf(".")).toLowerCase();
            if (!Arrays.asList(".jpg", ".jpeg", ".png", ".pdf").contains(fileExtension)) {
                throw new RuntimeException("只支持 JPG、PNG、PDF 格式");
            }

            // 4. 生成唯一文件名
            String fileName = System.currentTimeMillis() + "_" +
                    UUID.randomUUID().toString().substring(0, 8) + fileExtension;

            // 5. 创建保存目录
            String baseDir = "d:" + File.separator + "upload" + File.separator + "license" + File.separator;
            File dir = new File(baseDir);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            // 6. 保存文件
            File targetFile = new File(dir, fileName);
            businessLicense.transferTo(targetFile);

            // 7. 返回相对路径
            return "license/" + fileName;

        } catch (IOException e) {
            logger.error("营业执照上传失败", e);
            throw new RuntimeException("文件上传失败，请重试");
        }
    }

    //修改商家密码
    @PostMapping("/changePassword")
    @ResponseBody
    public Map<String, Object> changePassword(@RequestParam String currentPassword,
                                              @RequestParam String newPassword,
                                              HttpSession session) {
        Map<String, Object> result = new HashMap<>();

        try {
            // 获取当前商户信息
            Merchant merchant = (Merchant) session.getAttribute("m");
            // 验证当前密码
            if (!currentPassword.equals(merchant.getPassword_zjp())) {
                result.put("success", false);
                result.put("message", "当前密码不正确!");
                return result;
            }

            // 更新密码
            boolean updateSuccess = ms.updateMerchantPassword(merchant.getMerchantId_zjp(), newPassword);

            if (updateSuccess) {
                result.put("success", true);
                result.put("message", "密码修改成功");
            } else {
                result.put("success", false);
                result.put("message", "密码修改失败");
            }

        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "系统错误：" + e.getMessage());
        }

        return result;
    }

    /**
     * 重新上传商家信息审核
     */
    @PostMapping("/updateMerchantInfo")
    @ResponseBody
    public Map<String, Object> updateMerchantInfo(
            @RequestParam("merchantName_zjp") String merchantName,
            @RequestParam("phone_zjp") String phone,
            @RequestParam("shopName_zjp") String shopName,
            @RequestParam("gender_zjp") String gender,
            @RequestParam("province_zjp") String province,
            @RequestParam("city_zjp") String city,
            @RequestParam("startDay") String startDay,
            @RequestParam("endDay") String endDay,
            @RequestParam("openTime") String openTime,
            @RequestParam("closeTime") String closeTime,
            @RequestParam("district_zjp") String district,
            @RequestParam("address_zjp") String address,
            @RequestParam("description_zjp") String description,
            @RequestParam(value = "businessLicense", required = false) MultipartFile businessLicenseFile,
            Model model,
            HttpServletRequest request) {

        Map<String, Object> result = new HashMap<>();

        try {
            // 1. 获取当前商户信息
            Merchant merchant = (Merchant) request.getSession().getAttribute("m");
            if (merchant == null) {
                model.addAttribute("error", "用户信息不匹配");
                return result;
            }

            User u1=us.selectUserByUserName(merchantName);
            User u2=us.selectUserByPhone(phone);
            Merchant m1=ms.selectMerchantByMerchantName(merchantName);
            Merchant m2=ms.selectMerchantByPhone(phone);
            Admin a=as.selectAdminByName(merchantName);
            // ✅ 检查用户名是否已存在（用户或商家）,除了自己
            if (u1 != null||a!=null) {
                // 有普通用户用了这个用户名 → 冲突
                result.put("success", false);
                result.put("title", "更新失败");
                result.put("message", "用户名已存在，请更换");
                result.put("type", "error");
                return result;
            }
            if (m1 != null && m1.getMerchantId_zjp() != merchant.getMerchantId_zjp()) {
                // 有其他商家用了这个用户名 → 冲突
                result.put("success", false);
                result.put("title", "更新失败");
                result.put("message", "用户名已存在，请更换");
                result.put("type", "error");
                return result;
            }

            // ✅ 检查电话是否已存在（用户或商家），除了自己
            if (u2 != null) {
                // 有用户用了这个手机号 → 冲突
                result.put("success", false);
                result.put("title", "更新失败");
                result.put("message", "该手机号已被注册，请更换");
                result.put("type", "error");
                return result;
            }
            if (m2 != null && m2.getMerchantId_zjp() != m2.getMerchantId_zjp()) {
                // 有其他商家用了这个手机号 → 冲突
                result.put("success", false);
                result.put("title", "更新失败");
                result.put("message", "该手机号已被注册，请更换");
                result.put("type", "error");
                return result;
            }
            // 2. 格式化营业时间
            String businessHours = formatBusinessHours(startDay, endDay, openTime, closeTime);
            // 创建商户对象并设置属性
            Merchant updateMerchant = new Merchant();
            updateMerchant.setMerchantId_zjp(merchant.getMerchantId_zjp());
            updateMerchant.setMerchantName_zjp(merchantName);
            updateMerchant.setPhone_zjp(phone);
            updateMerchant.setShopName_zjp(shopName);
            updateMerchant.setGender_zjp(gender);
            updateMerchant.setProvince_zjp(province);
            updateMerchant.setCity_zjp(city);
            updateMerchant.setDistrict_zjp(district);
            updateMerchant.setAddress_zjp(address);
            updateMerchant.setBusinessHours_zjp(businessHours);
            updateMerchant.setDescription_zjp(description);
            // 处理营业执照文件上传
            if (businessLicenseFile != null && !businessLicenseFile.isEmpty()) {
                String licensePath = handleBusinessLicenseUpload(businessLicenseFile, request);
                if (licensePath != null) {
                    updateMerchant.setBusinessLicense_zjp(licensePath);
                }
            }

            // 更新状态为待审核
            updateMerchant.setStatus_zjp("待处理");
            // 调用Service层更新数据
            int updateResult = ms.updateMerchant(updateMerchant);

            if (updateResult > 0) {
                // 更新session中的商户信息
                Merchant updatedMerchant = ms.getMerchantById(merchant.getMerchantId_zjp());
                request.getSession().setAttribute("m", updatedMerchant);

                result.put("success", true);
                result.put("title", "提交成功");
                result.put("message", "资料提交成功，请等待管理员审核");
                result.put("type", "success");
                result.put("autoClose", true); // 自动关闭
            } else {
                result.put("success", false);
                result.put("title", "更新失败");
                result.put("message", "资料更新失败，请稍后重试");
                result.put("type", "error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("title", "系统错误");
            result.put("message", "系统错误: " + e.getMessage());
            result.put("type", "error");
        }

        return result;
    }

    /**
     * 商家充值积分
     */
    @PostMapping("/addCredit")
    @ResponseBody
    public Map<String, Object> addCredit(
            @RequestParam("amount") Double amount,
            @RequestParam("reason") String reason,
            HttpSession session) {

        Map<String, Object> result = new HashMap<>();

        try {
            // 1. 参数验证
            if (amount == null || amount <= 0) {
                result.put("success", false);
                result.put("message", "充值金额必须大于0");
                return result;
            }

            // 2. 获取当前登录用户
            Merchant currentMerchant = (Merchant) session.getAttribute("m");
            if (currentMerchant == null) {
                result.put("success", false);
                result.put("message", "用户未登录");
                return result;
            }

            // 3. 更新用户积分
            long id = currentMerchant.getMerchantId_zjp();
            double newCredit = currentMerchant.getCredit_zjp() + amount;
            currentMerchant.setCredit_zjp(newCredit);
            // 更新用户表中的积分
            int success1 = cs.updateMerchantCredit(currentMerchant);
            if (success1<0) {
                result.put("success", false);
                result.put("message", "更新用户积分失败");
                return result;
            }

            // 添加充值记录
            Credits credits = new Credits();
            credits.setAppointmentId_zjp(0);
            credits.setUserId_zjp(0);
            credits.setMerchantId_zjp(id);
            credits.setAmount_zjp(amount);
            credits.setPaymentType_zjp("充值");
            credits.setReason_zjp(reason);
            credits.setCreditsType_zjp("user_to_merchant");
            int success2 = cs.addCredits(credits);

            if (success2<0) {
                result.put("success", false);
                result.put("message", "保存充值记录失败");
                return result;
            }
            session.setAttribute("m", currentMerchant);
            result.put("success", true);
            result.put("message", "充值成功");
            result.put("newCredit", newCredit);

        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "系统错误: " + e.getMessage());
        }

        return result;
    }

    @PostMapping("/subtractCredit")
    @ResponseBody
    public Map<String, Object> subtractCredit(
            @RequestParam("amount") Double amount,
            @RequestParam("reason") String reason,
            HttpSession session) {

        Map<String, Object> result = new HashMap<>();

        try {
            // 1. 参数验证
            if (amount == null || amount <= 0) {
                result.put("success", false);
                result.put("message", "提现金额必须大于0");
                return result;
            }

            // 2. 获取当前登录商家
            Merchant currentMerchant = (Merchant) session.getAttribute("m");
            if (currentMerchant == null) {
                result.put("success", false);
                result.put("message", "用户未登录");
                return result;
            }

            long merchantId = currentMerchant.getMerchantId_zjp();
            double currentCredit = currentMerchant.getCredit_zjp();

            // 3. 检查积分是否足够（总额）
            if (currentCredit < amount) {
                result.put("success", false);
                result.put("message", "积分不足，无法提现");
                return result;
            }

            // 4. 查询必须保留的押金总额（待确认 + 待到达 的 depositAmount_zjp 总和）
            double requiredReserve = cs.getDepositAppointmentsByMerchant(merchantId);

            // 5. 计算提现后剩余积分
            double newCredit = currentCredit - amount;

            // 6. 判断是否满足保留要求
            if (newCredit < requiredReserve) {
                double maxWithdrawable = Math.max(0, currentCredit - requiredReserve);
                result.put("success", false);
                result.put("message", String.format(
                        "提现失败！您有 %.2f 积分需保留用于可能的退款，当前最多可提现 %.2f 积分。",
                        requiredReserve, maxWithdrawable));
                return result;
            }

            // 7. 执行提现：更新积分
            currentMerchant.setCredit_zjp(newCredit);
            int success1 = cs.updateMerchantCredit(currentMerchant);
            if (success1 <= 0) {
                result.put("success", false);
                result.put("message", "更新商家积分失败");
                return result;
            }

            // 8. 添加提现记录
            Credits credits = new Credits();
            credits.setAppointmentId_zjp(0L);
            credits.setUserId_zjp(0L);
            credits.setMerchantId_zjp(merchantId);
            credits.setAmount_zjp(amount);
            credits.setPaymentType_zjp("提现");
            credits.setReason_zjp(reason);
            credits.setCreditsType_zjp("merchant_to_user");
            int success2 = cs.addCredits(credits);
            if (success2 <= 0) {
                result.put("success", false);
                result.put("message", "保存提现记录失败");
                return result;
            }

            // 9. 更新 session
            session.setAttribute("m", currentMerchant);

            // 10. 返回成功
            result.put("success", true);
            result.put("message", "提现成功");
            result.put("newCredit", newCredit);
            result.put("reservedCredit", requiredReserve);

        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "系统错误: " + e.getMessage());
        }

        return result;
    }
    //跳到该商家的店铺
    @RequestMapping("/shop/{merchantId}")
    public String toMerchantShop(@PathVariable("merchantId") Long merchantId,
                                 HttpSession session,
                                 Model model) {
        try {
            // 1. 获取商家信息
            Merchant merchant = ms.getMerchantById(merchantId);
            if (merchant == null) {
                return "redirect:/error?msg=商家不存在";
            }

            // 2. 获取该商家的所有套餐
            List<Package> merchantPackages = ps.getPackagesByMerchantId(merchantId);

            // 3. 获取所有风格（用于筛选）
            List<Style> allStyles = ss.selectAll();


            // 5. 将数据存入Model
            model.addAttribute("merchant", merchant);
            model.addAttribute("packages", merchantPackages);
            model.addAttribute("styles", allStyles);
            return "MerchantShop";

        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/error?msg=加载商家店铺失败";
        }
    }
}

