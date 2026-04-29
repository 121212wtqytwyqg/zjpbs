package com.zjp.controller;

import com.zjp.entity.*;
import com.zjp.service.*;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.*;
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
@Controller
@RequestMapping("/messages")
public class MessageController {
    @Autowired
    PhotosService pts;
    @Autowired
    AppointmentService aps;
    @Autowired
    UserService us;
    @Autowired
    MerchantService ms;
    @Autowired
    AdminService as;
    @Autowired
    MessageService mss;

    static final Log logger= LogFactory.getLog(MessageController.class);

    @RequestMapping("/chatList")
    public String toUploadOriginalPhotos(Model model, HttpSession session) {
        Merchant merchant = (Merchant) session.getAttribute("m");
        long id = merchant.getMerchantId_zjp();

        List<User> users = mss.selectUsersByMerchantId(id);
        List<Messages> msg = mss.selectAllMessagesByMerchantId(id);

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

        // 存储每个用户最后聊天时间
        Map<Long, Date> lastMessageTimes = new HashMap<>();
        Map<Long, Integer> unreadCounts = new HashMap<>();


        for (Messages message : msg) {
            Long userId = null;
            boolean isIncoming = false;
            // 判断消息方向
            if (message.getSenderId_zjp() == id && "merchant".equals(message.getSenderType_zjp())) {
                // 商户发送给用户
                userId = message.getReceiverId_zjp();

            } else if (message.getReceiverId_zjp() == id && "merchant".equals(message.getReceiverType_zjp())) {
                // 用户发送给商户
                userId = message.getSenderId_zjp();
                isIncoming = true;
            }
            // 统计未读消息
            if (isIncoming && message.getIsRead_zjp() == 0) {
                unreadCounts.put(userId, unreadCounts.getOrDefault(userId, 0) + 1);
            }
            if (userId != null) {
                String timeStr = message.getCreatedTime_zjp();
                try {
                    Date currentTime = sdf.parse(timeStr);
                    Date existingTime = lastMessageTimes.get(userId);

                    if (existingTime == null || currentTime.after(existingTime)) {
                        lastMessageTimes.put(userId, currentTime);
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }

        // 按最后聊天时间排序：最近的在前
        users.sort((u1, u2) -> {
            Date t1 = lastMessageTimes.get(u1.getUserId_zjp());
            Date t2 = lastMessageTimes.get(u2.getUserId_zjp());
            if (t1 == null && t2 == null) return 0;
            if (t1 == null) return 1;
            if (t2 == null) return -1;
            return t2.compareTo(t1); // 降序
        });
        model.addAttribute("users", users);
        model.addAttribute("lastMessageTimes", lastMessageTimes);
         model.addAttribute("msg", msg);
        model.addAttribute("unreadCounts", unreadCounts);
        return "MerchantChatList";
    }

//获取聊天记录并且将信息标记为已读
@RequestMapping("/getMessageHistory")
@ResponseBody
public List<Messages> getMessageHistory(@RequestParam Long senderId,
                                        @RequestParam Long receiverId,
                                        @RequestParam String senderType,
                                        @RequestParam String receiverType,
                                        HttpSession session) {

    // 如果是商户查看用户发来的消息，先标记为已读
    if ("user".equals(senderType) && "merchant".equals(receiverType)) {
        Merchant merchant = (Merchant) session.getAttribute("m");
        if (merchant != null && merchant.getMerchantId_zjp()==receiverId) {
            mss.updateMessagesAsRead(senderId, senderType, receiverId, receiverType);
        }
    }

    return mss.selectMessagesBetween(senderId, receiverId, senderType, receiverType);
}


    //后期发送信息
    @RequestMapping("/sendMessage")
    @ResponseBody
    public Map<String, Object> sendMessage(@RequestParam Long senderId, @RequestParam String senderType,
                                           @RequestParam Long receiverId, @RequestParam String receiverType,
                                           @RequestParam String message) {
        Messages msg = new Messages();
        msg.setSenderId_zjp(senderId);
        msg.setSenderType_zjp(senderType);
        msg.setReceiverId_zjp(receiverId);
        msg.setReceiverType_zjp(receiverType);
        msg.setMessage_zjp(message);
        msg.setIsRead_zjp(0);

        boolean success = mss.insertMessage(msg) > 0;
        Map<String, Object> result = new HashMap<>();
        result.put("success", success);
        return result;
    }

    //后期发送信息
    @RequestMapping("/sendMessage2")
    @ResponseBody
    public Map<String, Object> sendMessage2(@RequestParam Long senderId, @RequestParam String senderType,
                                           @RequestParam Long receiverId, @RequestParam String receiverType,
                                           @RequestParam String message) {
        Messages msg = new Messages();
        msg.setSenderId_zjp(senderId);
        msg.setSenderType_zjp(senderType);
        msg.setReceiverId_zjp(receiverId);
        msg.setReceiverType_zjp(receiverType);
        msg.setMessage_zjp(message);
        msg.setIsRead_zjp(0);

        boolean success = mss.insertMessage(msg) > 0;
        Map<String, Object> result = new HashMap<>();
        result.put("success", success);
        return result;
    }


    //上传文件（图片/文档）
@PostMapping("/uploadMessageFile")
@ResponseBody
public Map<String, Object> uploadMessageFile(@RequestParam("file") MultipartFile file,
                                             @RequestParam Long senderId,
                                             @RequestParam String senderType,
                                             @RequestParam Long receiverId,
                                             @RequestParam String receiverType) {
    Map<String, Object> result = new HashMap<>();

    try {
        // 1. 验证文件是否为空
        if (file.isEmpty()) {
            result.put("success", false);
            result.put("message", "请选择要上传的文件");
            return result;
        }

        // 2. 验证文件大小 (限制为 10MB)
        long maxSize = 10 * 1024 * 1024; // 10MB
        if (file.getSize() > maxSize) {
            result.put("success", false);
            result.put("message", "文件大小不能超过 10MB");
            return result;
        }

        // 3. 验证文件类型
        String originalFilename = file.getOriginalFilename();
        if (originalFilename == null || originalFilename.lastIndexOf(".") == -1) {
            result.put("success", false);
            result.put("message", "文件类型不合法");
            return result;
        }

        String fileExtension = originalFilename.substring(originalFilename.lastIndexOf(".")).toLowerCase();

        Set<String> allowedExtensions = new HashSet<>(Arrays.asList(
                ".jpg", ".jpeg", ".png", ".gif", ".webp",
                ".pdf", ".doc", ".docx", ".txt", ".zip", ".rar"
        ));

        if (!allowedExtensions.contains(fileExtension)) {
            result.put("success", false);
            result.put("message", "不支持的文件类型：" + fileExtension);
            return result;
        }

        // 4. 生成文件名：图片重命名，其他文件保留原名
        String fileName;

        // 判断是否为图片类型
        Set<String> imageExtensions = new HashSet<>(Arrays.asList(
                ".jpg", ".jpeg", ".png", ".gif", ".webp"
        ));

        if (imageExtensions.contains(fileExtension)) {
            // 图片：重命名，防止冲突
            fileName = System.currentTimeMillis() +
                    "_" + UUID.randomUUID().toString().substring(0, 8) +
                    fileExtension;
        } else {
            // 非图片（文档类）：保留原始文件名
            fileName = originalFilename; // 可选：可做安全过滤，如去掉特殊字符
        }

        // 5. 设置保存路径
        String saveDir = "D:/upload/messages/";
        File dir = new File(saveDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }

        File destFile = new File(dir, fileName);

        // ✅ 防止同名文件被覆盖（仅对文档类）
        // 如果文件已存在，添加序号
        if (destFile.exists() && !imageExtensions.contains(fileExtension)) {
            String nameWithoutExt = originalFilename.substring(0, originalFilename.lastIndexOf("."));
            int counter = 1;
            while (destFile.exists()) {
                fileName = nameWithoutExt + "(" + counter + ")" + fileExtension;
                destFile = new File(dir, fileName);
                counter++;
            }
        }

        // 6. 保存文件
        file.transferTo(destFile);

        // 7. 构建可访问的 URL
        String fileUrl = "/messages/" + fileName;

        // 8. 存入数据库
        Messages msg = new Messages();
        msg.setSenderId_zjp(senderId);
        msg.setSenderType_zjp(senderType);
        msg.setReceiverId_zjp(receiverId);
        msg.setReceiverType_zjp(receiverType);
        msg.setMessage_zjp(fileUrl);
        msg.setIsRead_zjp(0);
        mss.insertMessage(msg);

        // 9. 返回结果
        result.put("success", true);
        result.put("fileUrl", fileUrl);
        result.put("fileName", originalFilename); // 前端显示原始文件名
        result.put("message", "文件上传成功");

    } catch (IOException e) {
        result.put("success", false);
        result.put("message", "文件保存失败：" + e.getMessage());
        e.printStackTrace();
    } catch (Exception e) {
        result.put("success", false);
        result.put("message", "上传过程中发生错误：" + e.getMessage());
        e.printStackTrace();
    }

    return result;
}

    @RequestMapping("/userChatList")
    public String userChatList(Model model, HttpSession session) {
        User user = (User) session.getAttribute("u");
        long userId = user.getUserId_zjp();

        List<Merchant> merchants = mss.selectMerchantsByUserId(userId);

        // 获取用户的所有消息
        List<Messages> msg = mss.selectAllMessagesByUserId(userId);
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

        // 存储每个商家最后聊天时间
        Map<Long, Date> lastMessageTimes = new HashMap<>();
        Map<Long, Integer> unreadCounts = new HashMap<>();

        for (Messages message : msg) {
            Long merchantId = null;
            boolean isIncoming = false;

            // 判断消息方向
            if (message.getSenderId_zjp() == userId && "user".equals(message.getSenderType_zjp())) {
                // 用户发送给商家
                merchantId = message.getReceiverId_zjp();
            } else if (message.getReceiverId_zjp() == userId && "user".equals(message.getReceiverType_zjp())) {
                // 商家发送给用户
                merchantId = message.getSenderId_zjp();
                isIncoming = true;
            }

            // 统计未读消息
            if (isIncoming && message.getIsRead_zjp() == 0) {
                unreadCounts.put(merchantId, unreadCounts.getOrDefault(merchantId, 0) + 1);
            }

            if (merchantId != null) {
                String timeStr = message.getCreatedTime_zjp();
                try {
                    Date currentTime = sdf.parse(timeStr);
                    Date existingTime = lastMessageTimes.get(merchantId);

                    if (existingTime == null || currentTime.after(existingTime)) {
                        lastMessageTimes.put(merchantId, currentTime);
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }

        // 按最后聊天时间排序：最近的在前
        merchants.sort((m1, m2) -> {
            Date t1 = lastMessageTimes.get(m1.getMerchantId_zjp());
            Date t2 = lastMessageTimes.get(m2.getMerchantId_zjp());
            if (t1 == null && t2 == null) return 0;
            if (t1 == null) return 1;
            if (t2 == null) return -1;
            return t2.compareTo(t1); // 降序
        });
        model.addAttribute("merchants", merchants);
        model.addAttribute("lastMessageTimes", lastMessageTimes);
        model.addAttribute("unreadCounts", unreadCounts);
        return "UserChatList";
    }


    @RequestMapping("/getMessageHistory2")
    @ResponseBody
    public List<Messages> getMessageHistory2(@RequestParam Long senderId,
                                            @RequestParam Long receiverId,
                                            @RequestParam String senderType,
                                            @RequestParam String receiverType,
                                            HttpSession session) {

        if ("merchant".equals(senderType) && "user".equals(receiverType)) {
            User user = (User) session.getAttribute("u"); // 获取当前登录用户
            if (user != null && user.getUserId_zjp()==receiverId) {
                mss.updateMessagesAsRead(senderId, senderType, receiverId, receiverType);
            }
        }

        return mss.selectMessagesBetween(senderId, receiverId, senderType, receiverType);
    }
}
