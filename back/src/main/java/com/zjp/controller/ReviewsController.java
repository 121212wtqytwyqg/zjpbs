package com.zjp.controller;

import com.zjp.entity.Appointment;
import com.zjp.entity.Merchant;
import com.zjp.entity.Reviews;
import com.zjp.entity.User;
import com.zjp.service.AdminService;
import com.zjp.service.AppointmentService;
import com.zjp.service.ReviewsService;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartRequest;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.*;
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
@Controller
@RequestMapping("/reviews")
public class ReviewsController {
    static final Log logger= LogFactory.getLog(com.zjp.controller.UserController.class);

    @Autowired
    ReviewsService rs;
    @Autowired
    AppointmentService aps;

    //    查询评论
    @GetMapping("/getReview")
    @ResponseBody
    public Reviews getReview(@RequestParam("appointmentId") Long appointmentId, HttpSession session) {
        User user = (User) session.getAttribute("u");
        if (user == null) return null;

        Reviews review = rs.getReviewByAppointmentId(appointmentId);
        if (review != null && review.getUserId_zjp()==user.getUserId_zjp()){
            return review;
        }
        return null;
    }

    @PostMapping("/submitReview")
    @ResponseBody
    public Map<String, Object> submitReview(
            @RequestParam("appointmentId") Long appointmentId,
            @RequestParam("rating") Integer rating,
            @RequestParam("content") String content,
//            @RequestParam(value = "photos", required = false) MultipartFile[] photoFiles,
//            MultipartRequest filesReq ,
            HttpServletRequest request,
            HttpSession session) {
        List<MultipartFile> photoFiles = new ArrayList<>();


        if (request instanceof MultipartRequest) {
            MultipartRequest multipartRequest = (MultipartRequest) request;
            Map<String, MultipartFile> allFiles = multipartRequest.getFileMap();
            multipartRequest.getMultiFileMap()
                    .forEach((fieldName, multipartFiles) -> {
                        photoFiles.addAll(multipartFiles);
                    });
        }


        Map<String, Object> result = new HashMap<>();
        try {
            User user = (User) session.getAttribute("u");
            if (user == null) {
                result.put("success", false);
                result.put("message", "请先登录");
                return result;
            }

            Appointment appointment = aps.getAppointmentById(appointmentId);
            if (appointment == null || appointment.getUserId_zjp() != user.getUserId_zjp()) {
                result.put("success", false);
                result.put("message", "预约不存在或无权限");
                return result;
            }

            Reviews existing = rs.getReviewByAppointmentId(appointmentId);
            if (existing != null) {
                result.put("success", false);
                result.put("message", "您已评论过此订单");
                return result;
            }

            List<String> photoUrls = new ArrayList<>();
            String baseDir = "d:/upload/reviewPhotos/";
            File dir = new File(baseDir);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            int maxPhotos = 10;
            if (photoFiles != null && photoFiles.size() > 0) {
                if (photoFiles.size() > maxPhotos) {
                    result.put("success", false);
                    result.put("message", "最多只能上传 " + maxPhotos + " 张照片");
                    return result;
                }

                for (MultipartFile file : photoFiles) {
                    if (file.isEmpty()) continue;

                    if (file.getSize() > 10 * 1024 * 1024) {
                        result.put("success", false);
                        result.put("message", "图片大小不能超过10MB：" + file.getOriginalFilename());
                        return result;
                    }

                    String contentType = file.getContentType();
                    if (contentType == null || !contentType.startsWith("image/")) {
                        result.put("success", false);
                        result.put("message", "仅允许上传图片文件：" + file.getOriginalFilename());
                        return result;
                    }

                    String originalFilename = file.getOriginalFilename();
                    String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
                    String fileName = System.currentTimeMillis() + "_" +
                            UUID.randomUUID().toString().substring(0, 4) + fileExtension;

                    File targetFile = new File(dir, fileName);
                    file.transferTo(targetFile);
                    photoUrls.add("/reviewPhotos/" + fileName);
                }
            }

            String photos = String.join(",", photoUrls);
            Reviews review = new Reviews();
            review.setAppointmentId_zjp(appointmentId);
            review.setUserId_zjp(user.getUserId_zjp());
            review.setUserType_zjp("user");
            review.setPackageId_zjp(appointment.getPackageId_zjp());
            review.setParentId_zjp(0L);
            review.setRating_zjp(rating);
            review.setContent_zjp(content);
            review.setPhotos_zjp(photos);

            int saved = rs.saveReview(review);
            if (saved > 0) {
                result.put("success", true);
                result.put("message", "评论提交成功");
            } else {
                result.put("success", false);
                result.put("message", "评论保存失败，请重试");
            }
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "服务器内部错误，请稍后重试");
        }
        return result; // 确保始终返回 JSON
    }

    @PostMapping("/submitReply")
    @ResponseBody
    public Map<String, Object> submitReply(
            @RequestParam("parentId") Long parentId,
            @RequestParam("packageId") Long packageId,
            @RequestParam("content") String content,
            HttpSession session) {

        Map<String, Object> result = new HashMap<>();
        try {
            // 从session中获取商家信息
            Merchant merchant = (Merchant) session.getAttribute("m");
            if (merchant == null) {
                result.put("success", false);
                result.put("message", "请先登录商家账号");
                return result;
            }
            // 创建回复
            Reviews reply = new Reviews();
            reply.setParentId_zjp(parentId);
            reply.setPackageId_zjp(packageId);
            reply.setUserId_zjp(merchant.getMerchantId_zjp());
            reply.setUserType_zjp("merchant");
            reply.setUserName_zjp(merchant.getShopName_zjp()); // 设置商家名称作为用户名
            reply.setRating_zjp(0); // 回复不需要评分
            reply.setContent_zjp(content);
            reply.setPhotos_zjp(""); // 回复不需要照片
            reply.setStatus_zjp(1);

            int saved = rs.saveReview(reply);
            if (saved > 0) {
                result.put("success", true);
                result.put("message", "回复成功");
                result.put("replyId", saved);
                result.put("shopName", merchant.getShopName_zjp());
                result.put("createdTime", new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date()));
            } else {
                result.put("success", false);
                result.put("message", "回复保存失败，请重试");
            }
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "服务器内部错误，请稍后重试");
        }
        return result;
    }
}
