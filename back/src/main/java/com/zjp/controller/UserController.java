package com.zjp.controller;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;
import com.zjp.entity.*;
import com.zjp.entity.Package;
import com.zjp.service.*;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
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
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.*;
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
@Controller
@RequestMapping("/user")
public class UserController {
    static final Log logger= LogFactory.getLog(UserController.class);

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
    CreditService cs;
    @Autowired
    MerchantService ms;

    @PostMapping("/login")
    @ResponseBody
    public Map<String, Object> login(@RequestParam String userName_zjp,
                                     @RequestParam String pwd_zjp,
                                     HttpSession session) {
        Map<String, Object> result = new HashMap<>();

        // 1. 首先尝试作为普通用户登录
        User user = us.selectUserByUserNameAndPwd(new User(userName_zjp, pwd_zjp));
        if (user != null) {
            session.setAttribute("u", user);
            result.put("success", true);
            result.put("redirectUrl", "/user/userMain");
            result.put("message", "用户登录成功");
            logger.info("用户登录成功: {}"+userName_zjp);
            return result;
        }

        // 2. 尝试作为商家登录
        Merchant merchant = ms.selectMerchantByUserNameAndPwd(new Merchant(userName_zjp, pwd_zjp));
        if (merchant != null) {
            session.setAttribute("m", merchant);
            result.put("success", true);
            result.put("redirectUrl", "/merchant/toMerchantMain");
            result.put("message", "商家登录成功");
            logger.info("商家登录成功: {}"+userName_zjp);
            return result;
        }

        // 3. 尝试作为管理员登录
        Admin admin = as.selectAdminByAdminNameAndPwd(new Admin(userName_zjp, pwd_zjp));
        if (admin != null) {
            List<Merchant> merchants = as.selectAllMerchant();
            session.setAttribute("m", merchants);
            session.setAttribute("a", admin);
            result.put("success", true);
            result.put("redirectUrl", "/admin/toMain");
            result.put("message", "管理员登录成功");
            logger.info("管理员登录成功: {}"+ userName_zjp);
            return result;
        }

        // 所有登录尝试都失败
        result.put("success", false);
        result.put("message", "用户名或密码错误");
        logger.info("登录失败: {}"+userName_zjp);
        return result;
    }


    @RequestMapping("/userMain")
    public String toUserMain(Model model,HttpSession session)
    {
        long id = ((User) session.getAttribute("u")).getUserId_zjp();
        List<Package> packages = us.selectAllPackage();
        List<Style> styles = ss.selectAll();
        List<Merchant> merchants = as.selectAllMerchant();
        List<Favorites> favorites=ps.getFavoritesByUserId(id);
        model.addAttribute("merchantList", merchants);
        model.addAttribute("styleList", styles);
        model.addAttribute("favorites", favorites);
        model.addAttribute("packageList", packages);
        return "UserMain";
    }
    @RequestMapping("/toReg")
    public String toReg() {
        return "reg";
    }

    @RequestMapping("/logout")
    public String toLogout() {
        return "redirect:/index.jsp";
    }

    @RequestMapping("/reg")
    public String reg(@RequestParam String userName_zjp, @RequestParam String pwd_zjp,  @RequestParam String phone_zjp, @RequestParam String gender_zjp,
                      HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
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
        PrintWriter out=resp.getWriter();
        SimpleDateFormat sdf=new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        String regTime=sdf.format(System.currentTimeMillis());
        int x=us.addUser(new User(userName_zjp,phone_zjp,pwd_zjp,gender_zjp,regTime));
        if (x>=1)
        {
            req.setAttribute("userName_zjp",userName_zjp);
            logger.info("注册成功");
            req.getRequestDispatcher("/index.jsp").forward(req,resp);
        }else {
            req.setAttribute("userName_zjp",userName_zjp);
            req.getRequestDispatcher("reg.jsp").forward(req,resp);
            logger.info("注册失败");
        }
        return null;
    }
//检查用户名
    @RequestMapping("/checkUserName")
    @ResponseBody
    public Map<String,Object> checkUserName(@RequestParam String userName_zjp,HttpServletRequest request)
    {
        Map<String,Object> result=new HashMap<>();
        if (us.selectUserByUserName(userName_zjp) != null || ms.selectMerchantByMerchantName(userName_zjp) != null||as.selectAdminByName(userName_zjp)!=null) {
            result.put("code",500);
            result.put("msg","该用户名已存在，请更换");
        }
        else
        {
            result.put("code",200);
            result.put("msg","该用户名可用");
        }
        return result;
    }

//检查电话号码
    @RequestMapping("/checkPhone")
    @ResponseBody
    public Map<String,Object> checkPhone(@RequestParam String phone_zjp)
    {
        Map<String,Object> result=new HashMap<>();
        if (us.selectUserByPhone(phone_zjp) != null || ms.selectMerchantByPhone(phone_zjp) != null) {
            result.put("code",500);
            result.put("msg","该手机号已被注册，请更换");
        }
        else
        {
            result.put("code",200);
            result.put("msg","该手机号可用");
        }
        return result;
    }

    //修改头像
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

            // 获取当前登录用户
            User user = (User) session.getAttribute("u");
            if (user == null) {
                result.put("success", false);
                result.put("message", "用户未登录");
                return result;
            }

            // 生成唯一文件名
            String originalFilename = file.getOriginalFilename();
            String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
            String fileName = System.currentTimeMillis() + "_" + UUID.randomUUID().toString().substring(0, 8) + fileExtension;

            // 保存目录
            String saveDir = "d:/upload/avatarUrl/user/";
            File dir = new File(saveDir);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            // 保存文件
            File destFile = new File(dir, fileName);
            file.transferTo(destFile);

            // 更新用户头像URL (相对路径)
            String avatarUrl = "/avatarUrl/user/" + fileName;
            user.setAvatarUrl_zjp(avatarUrl);

            // 更新数据库中的用户信息
            us.updateUserImageUrl(new User( user.getUserId_zjp(), avatarUrl));

            // 更新session中的用户信息
            session.setAttribute("u", user);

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

    //积分管理
    @RequestMapping("/toUserCreditManagement")
    public  String toUserCreditManagement(Model model,HttpSession session)
    {
        long id=((User)session.getAttribute("u")).getUserId_zjp();
        List<Credits> credits=cs.selectCreditsByUserId(id);
        List<Appointment> appointments = aps.selectAppointmentByUserId(id);
        model.addAttribute("credits",credits);
        model.addAttribute("appointments",appointments);
        return "UserCreditManagement";
    }

    /**
     * 更新用户个人信息
     */
    @PostMapping("/updateProfile")
    @ResponseBody
    public Map<String, Object> updateProfile(HttpServletRequest request,
                                             @RequestParam Long userId_zjp,
                                             @RequestParam String userName_zjp,
                                             @RequestParam String gender_zjp,
                                             @RequestParam String phone_zjp,
                                             @RequestParam(required = false) String currentPassword,
                                             @RequestParam(required = false) String newPassword) {

        Map<String, Object> result = new HashMap<>();

        try {
            // 获取当前登录用户
            User user = (User) request.getSession().getAttribute("u");
            if (user == null || user.getUserId_zjp()!=userId_zjp) {
                result.put("success", false);
                result.put("message", "用户未登录或权限不足");
                return result;
            }
            User u1=us.selectUserByUserName(userName_zjp);
            User u2=us.selectUserByPhone(phone_zjp);
            Merchant m1=ms.selectMerchantByMerchantName(userName_zjp);
            Merchant m2=ms.selectMerchantByPhone(phone_zjp);
            Admin a=as.selectAdminByName(userName_zjp);
            // ✅ 检查用户名是否已存在（用户或商家）,除了自己
            if (m1 != null||a!=null) {
                // 有其他商家用了这个用户名 → 冲突
                result.put("success", false);
                result.put("message", "用户名已存在，请更换");
                return result;
            }
            if (u1 != null && u1.getUserId_zjp() != userId_zjp) {
                // 有普通用户用了这个用户名 → 冲突
                result.put("success", false);
                result.put("message", "用户名已存在，请更换");
                return result;
            }

            // ✅ 检查电话是否已存在（用户或商家），除了自己
            if (m2 != null) {
                // 有其他商家用了这个手机号 → 冲突

                result.put("success", false);
                result.put("message", "该手机号已被注册，请更换");
                return result;
            }
            if (u2 != null && u2.getUserId_zjp() != userId_zjp) {
                // 有用户用了这个手机号 → 冲突
                result.put("success", false);
                result.put("message", "该手机号已被注册，请更换");
                return result;
            }
            // 验证并更新用户信息
            user.setUserName_zjp(userName_zjp);
            user.setGender_zjp(gender_zjp);
            user.setPhone_zjp(phone_zjp);

            // 如果修改密码
            if (newPassword != null && !newPassword.trim().isEmpty()) {
                if (currentPassword == null || currentPassword.trim().isEmpty()) {
                    throw new RuntimeException("修改密码需要输入当前密码");
                }

                // 验证当前密码
                if (!currentPassword.equals(user.getPassword_zjp())) {
                    throw new RuntimeException("当前密码错误");
                }
                // 更新密码
                user.setPassword_zjp(newPassword);
            }

            // 更新数据库
            int updateCount = us.updateById(user);

            if (updateCount>0)
            {
                User updatedUser = us.getUserById(user.getUserId_zjp());
                request.getSession().setAttribute("u", updatedUser);
                result.put("success", true);
                result.put("message", "个人信息更新成功");
                result.put("user", updatedUser);
            } else {
                result.put("success", false);
                result.put("message", "更新失败，请检查输入信息");
            }

        } catch (Exception e) {
            result.put("success", false);
            result.put("message", e.getMessage());
        }

        return result;
    }

//支付全款
@PostMapping("/payCredit")
@ResponseBody
public Map<String, Object> payCredit(@RequestBody Map<String, Object> payload, HttpSession session) {
    Map<String, Object> result = new HashMap<>();

    try {
        // 直接获取参数
        long appointmentId = Long.parseLong(payload.get("appointmentId").toString());
        long userId = Long.parseLong(payload.get("userId").toString());
        double totalAmount = Double.parseDouble(payload.get("totalAmount").toString());
        Appointment appointment = aps.getAppointmentById(appointmentId);
        User user = us.getUserById(userId);
        Merchant merchant = ms.getMerchantById(appointment.getMerchantId_zjp());

        if (user.getCredit_zjp() < totalAmount) {
            result.put("success", false);
            result.put("message", "积分不足");
            return result;
        }

        // 修改积分
        double userCredit = user.getCredit_zjp() - totalAmount;
        user.setCredit_zjp(userCredit);
        int x = cs.updateUserCredit(user);

        double merchantCredit = merchant.getCredit_zjp() + totalAmount;
        merchant.setCredit_zjp(merchantCredit);
        int y = cs.updateMerchantCredit(merchant);

        // 添加支付记录
        Credits credits = new Credits();
        credits.setAppointmentId_zjp(appointmentId);
        credits.setUserId_zjp(userId);
        credits.setMerchantId_zjp(appointment.getMerchantId_zjp());
        credits.setAmount_zjp(totalAmount);
        credits.setPaymentType_zjp("全额付款");
        credits.setReason_zjp("用户支付全款");
        credits.setCreditsType_zjp("user_to_merchant");
        int success1 = cs.addCredits(credits);

        int success2 = aps.updatePaymentStatus(appointmentId, "已支付");

        if (x > 0 && y > 0 && success1 > 0 && success2 > 0) {
            session.setAttribute("u",user);
            result.put("success", true);
            result.put("message", "支付成功");
        } else {
            result.put("success", false);
            result.put("message", "支付失败");
        }

    } catch (Exception e) {
        e.printStackTrace();
        result.put("success", false);
        result.put("message", "系统异常");
    }
    return result;
}

    /**
     * 用户充值积分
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
            User currentUser = (User) session.getAttribute("u");
            if (currentUser == null) {
                result.put("success", false);
                result.put("message", "用户未登录");
                return result;
            }

            // 3. 更新用户积分
            long userId = currentUser.getUserId_zjp();
            double newCredit = currentUser.getCredit_zjp() + amount;
            currentUser.setCredit_zjp(newCredit);
            // 更新用户表中的积分
            int success1 = cs.updateUserCredit(currentUser);
            if (success1<0) {
                result.put("success", false);
                result.put("message", "更新用户积分失败");
                return result;
            }

            // 添加充值记录
            Credits credits = new Credits();
            credits.setAppointmentId_zjp(0);
            credits.setUserId_zjp(userId);
            credits.setMerchantId_zjp(0);
            credits.setAmount_zjp(amount);
            credits.setPaymentType_zjp("充值");
            credits.setReason_zjp(reason);
            credits.setCreditsType_zjp("merchant_to_user");
            int success2 = cs.addCredits(credits);

            if (success2<0) {
                result.put("success", false);
                result.put("message", "保存充值记录失败");
                return result;
            }
            session.setAttribute("u", currentUser);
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

    /**
     * 用户提现积分
     */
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

            // 2. 获取当前登录用户
            User currentUser = (User) session.getAttribute("u");
            if (currentUser == null) {
                result.put("success", false);
                result.put("message", "用户未登录");
                return result;
            }

            // 3. 检查积分是否足够
            double currentCredit = currentUser.getCredit_zjp();
            if (currentCredit < amount) {
                result.put("success", false);
                result.put("message", "积分不足，无法提现");
                return result;
            }

            // 4. 更新用户积分
            long userId = currentUser.getUserId_zjp();
            double newCredit = currentCredit - amount;
        currentUser.setCredit_zjp(newCredit);
            // 更新用户表中的积分
           int success1 = cs.updateUserCredit(currentUser);
            if (success1<0) {
                result.put("success", false);
                result.put("message", "更新用户积分失败");
                return result;
            }
            // 添加提现记录
            Credits credits = new Credits();
            credits.setAppointmentId_zjp(0);
            credits.setUserId_zjp(userId);
            credits.setMerchantId_zjp(0);
            credits.setAmount_zjp(amount);
            credits.setPaymentType_zjp("提现");
            credits.setReason_zjp(reason);
            credits.setCreditsType_zjp("user_to_merchant");
            int success2 = cs.addCredits(credits);
            if (success2<0) {
                result.put("success", false);
                result.put("message", "保存提现记录失败");
                return result;
            }

            session.setAttribute("u", currentUser);
            // 7. 返回成功结果
            result.put("success", true);
            result.put("message", "提现成功");
            result.put("newCredit", newCredit);

        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "系统错误: " + e.getMessage());
        }

        return result;
    }
}