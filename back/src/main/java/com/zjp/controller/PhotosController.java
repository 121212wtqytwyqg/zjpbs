package com.zjp.controller;

import com.zjp.entity.*;
import com.zjp.entity.Package;
import com.zjp.service.*;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartRequest;

import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import javax.servlet.http.HttpSession;
import java.io.*;
import java.net.URLConnection;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.text.SimpleDateFormat;
import java.util.*;
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
@Controller
@RequestMapping("/photos")
public class PhotosController {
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
    ReviewsService rs;
    @Autowired
    CreditService cs;
    @Autowired
    PackageService ps;

    static final Log logger= LogFactory.getLog(com.zjp.controller.UserController.class);

    @RequestMapping("toUploadOriginalPhotos")
    public String toUploadOriginalPhotos(Model model, HttpSession session)
    {
        long id = ((Merchant) session.getAttribute("m")).getMerchantId_zjp();
        List<Appointment> appointments = aps.selectAppointmentByMerchantIdAndStatus(id);
        List<User> users = ms.selectAllUser();
        List<Package> packages = us.selectAllPackage();
        List<OriginalPhotos> originalPhotos=pts.selectAllPhotosByMerchantId(id);
        model.addAttribute("appointments", appointments);
        model.addAttribute("users", users);
        model.addAttribute("packages", packages);
        model.addAttribute("originalPhotos", originalPhotos);
        return "UploadOriginalPhotos";
    }

    // 处理原片上传
    @RequestMapping(value = "continueUploadOriginalPhotos", method = RequestMethod.POST)
    public String continueUploadOriginalPhotos(
            @RequestParam("appointmentId") Long appointmentId,
            @RequestParam("userId") Long userId,
            @RequestParam("merchantId") Long merchantId,
            @RequestParam("existingPhotos") String existingPhotos,
//            @RequestParam("photos") MultipartFile[] files,
            MultipartRequest filesReq,

            Model model, HttpSession session) {

        List<MultipartFile> files = new ArrayList<>();


        filesReq.getMultiFileMap()
                .forEach((fieldName, multipartFiles) -> {
                    files.addAll(multipartFiles);
                });

        try {
            // 验证文件数量
            if (files == null || files.size() == 0) {
                model.addAttribute("error", "请选择至少一张照片");
                return "UploadOriginalPhotos";
            }

            // 计算总照片数量不能超过500
            int existingCount = existingPhotos.split(",").length;
            if (existingCount + files.size() > 500) {
                model.addAttribute("error", "该订单照片总数不能超过500张，当前已有" + existingCount + "张");
                return "UploadOriginalPhotos";
            }

            // 存储新照片并更新数据库
            StringBuilder newFilePaths = new StringBuilder();
            String baseDir = "d:/upload/originalPhotos/";

            for (int i = 0; i < files.size(); i++) {
                MultipartFile file = files.get(i);
                if (!file.isEmpty()) {
                    // 验证文件大小
                    if (file.getSize() > 10 * 1024 * 1024) { // 10MB
                        model.addAttribute("error", "文件大小不能超过10MB");
                        return "UploadOriginalPhotos";
                    }

                    // 生成唯一文件名
                    String originalFilename = file.getOriginalFilename();
                    String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
                    String fileName = System.currentTimeMillis() + "_" + UUID.randomUUID().toString().substring(0, 4) + fileExtension;

                    // 创建目录
                    File dir = new File(baseDir);
                    if (!dir.exists()) {
                        dir.mkdirs();
                    }

                    // 保存文件
                    File targetFile = new File(dir, fileName);
                    file.transferTo(targetFile);

                    // 拼接文件路径，用逗号分隔
                    if (i > 0 || !existingPhotos.isEmpty()) {
                        newFilePaths.append(",");
                    }
                    newFilePaths.append("originalPhotos/").append(fileName);
                }
            }

            // 合并新旧照片路径
            String allFilePaths = existingPhotos + newFilePaths.toString();

            // 更新数据库中的照片记录
            OriginalPhotos photo = pts.findByAppointmentId(appointmentId);
            if (photo != null) {
                photo.setFileUrl_zjp(allFilePaths);
                photo.setStatus_zjp("待选片");
                pts.updatePhotos(photo);
            } else {
                // 如果没有记录，则创建新记录
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
                String createdTime_zjp = sdf.format(System.currentTimeMillis());

                photo = new OriginalPhotos();
                photo.setAppointmentId_zjp(appointmentId);
                photo.setUserId_zjp(userId);
                photo.setMerchantId_zjp(merchantId);
                photo.setFileUrl_zjp(allFilePaths);
                photo.setStatus_zjp("待选片");
                photo.setCreatedTime_zjp(createdTime_zjp);
                pts.addPhotos(photo);
            }

            // 重新加载数据
            long id = ((Merchant) session.getAttribute("m")).getMerchantId_zjp();
            List<Appointment> appointments = aps.selectAppointmentByMerchantIdAndStatus(id);
            List<User> users = ms.selectAllUser();
            List<Package> packages = us.selectAllPackage();
            List<OriginalPhotos> originalPhotos = pts.selectAllPhotosByMerchantId(id);

            model.addAttribute("appointments", appointments);
            model.addAttribute("users", users);
            model.addAttribute("packages", packages);
            model.addAttribute("originalPhotos", originalPhotos);
            model.addAttribute("message", "成功继续上传 " + files.size() + " 张照片，当前共 " + allFilePaths.split(",").length + " 张");

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "照片上传失败: " + e.getMessage());
        }
        return "UploadOriginalPhotos";
    }

    @RequestMapping("/SelectPhotos")
    public String SelectPhotos(Model model, HttpSession session) {
        // 强制刷新session中的用户信息
        User currentUser = (User) session.getAttribute("u");
        if (currentUser != null) {
            User updatedUser = us.getUserById(currentUser.getUserId_zjp());
            session.setAttribute("u", updatedUser);
            currentUser = updatedUser; // 使用更新后的用户
        }
        long id = currentUser.getUserId_zjp();
        List<Appointment> appointments = aps.selectAppointmentByUserIdAndStatus2(id);
        List<Merchant> merchants = as.selectAllMerchant();
        List<Package> packages = us.selectAllPackage();
        List<OriginalPhotos> originalPhotosList = pts.selectAllPhotosByUserId(id);
        model.addAttribute("originalPhotos", originalPhotosList);
        model.addAttribute("appointments", appointments);
        model.addAttribute("m", merchants);
        model.addAttribute("packages", packages);
        return "SelectPhotos";
    }

    @RequestMapping("/toSelectPhotosDetail")
    public String toSelectPhotosDetail(@RequestParam("appointmentId") Long appointmentId,Model model, HttpSession session) {
        long id = ((User) session.getAttribute("u")).getUserId_zjp();
        Appointment appointments = aps.getAppointmentById(appointmentId);
        List<Merchant> merchants = as.selectAllMerchant();
        Package packages = ps.getPackageById(appointments.getPackageId_zjp());
        OriginalPhotos originalPhotos = pts.findByAppointmentId(appointmentId);
        SelectPhotos selectPhotos = pts.getSelectionByAppointmentId(appointmentId);

        model.addAttribute("appointments", appointments);
        model.addAttribute("m", merchants);
        model.addAttribute("packages", packages);
        model.addAttribute("originalPhotos", originalPhotos);
        model.addAttribute("selectionResults", selectPhotos);
        return "SelectPhotosDetail";
    }

    // 保存选中的照片
    @RequestMapping(value = "/saveSelection", method = RequestMethod.POST)
        @ResponseBody
        public Map<String, Object> saveSelection(@RequestBody Map<String, Object> requestData) {
            Map<String, Object> response = new HashMap<>();

        try {
            // 1. 解析请求数据（注意字段名要与前端一致）
            Long appointmentId = Long.parseLong(requestData.get("appointmentId").toString());
            Long userId = Long.parseLong(requestData.get("userId").toString());
            Long merchantId = Long.parseLong(requestData.get("merchantId").toString());

            List<String> originalPhotos = (List<String>) requestData.get("originalPhotos");
            List<String> retouchedPhotos = (List<String>) requestData.get("retouchedPhotos");
            String retouchContent = (String) requestData.get("content");
            Double extraFee = requestData.get("extraFee") != null ?
                    Double.parseDouble(requestData.get("extraFee").toString()) : 0.0;

            // 2. 校验必要字段
            if (originalPhotos == null || originalPhotos.isEmpty()) {
                response.put("success", false);
                response.put("message", "请至少选择指定数量的原片");
                return response;
            }
            if (retouchedPhotos == null || retouchedPhotos.isEmpty()) {
                response.put("success", false);
                response.put("message", "请至少选择指定数量的精修照片");
                return response;
            }
            if (retouchContent == null || retouchContent.trim().isEmpty()) {
                response.put("success", false);
                response.put("message", "请填写修图要求");
                return response;
            }

            OriginalPhotos ophoto= pts.findByAppointmentId(appointmentId);
            if (ophoto == null || ophoto.getFileUrl_zjp() == null) {
                response.put("success", false);
                response.put("message", "未找到该预约的原始照片");
                return response;
            }

            ophoto.setStatus_zjp("已选片");
            pts.updatePhotos(ophoto);

            String[] allValidPaths = ophoto.getFileUrl_zjp().split(",");
            Set<String> validPhotoSet = new HashSet<>(Arrays.asList(allValidPaths));

            // 4. 校验原始照片和精修照片是否都属于原始照片集
            List<String> confirmedOriginals = new ArrayList<>();
            List<String> confirmedRetouched = new ArrayList<>();

            for (String path : originalPhotos) {
                if (validPhotoSet.contains(path)) {
                    confirmedOriginals.add(path);
                }
            }
            for (String path : retouchedPhotos) {
                if (validPhotoSet.contains(path)) {
                    confirmedRetouched.add(path);
                }
            }

            if (confirmedOriginals.isEmpty()) {
                response.put("success", false);
                response.put("message", "所选原片无效");
                return response;
            }
            if (confirmedRetouched.isEmpty()) {
                response.put("success", false);
                response.put("message", "所选精修照片无效");
                return response;
            }

            // 5. 文件复制目标路径
            String sourceBasePath = "d:/upload/originalPhotos/";
            String targetBaseDir = "d:/upload/selectPhotos/originalPhotos/";
            File targetDir = new File(targetBaseDir);
            if (!targetDir.exists()) {
                targetDir.mkdirs();
            }

            // 构建数据库存储的路径（相对路径）
            StringBuilder savedOriginalPaths = new StringBuilder();
            StringBuilder savedRetouchedPaths = new StringBuilder();

            for (String photoPath : confirmedOriginals) {
                String fileName = photoPath.substring(photoPath.lastIndexOf("/") + 1);
                File sourceFile = new File(sourceBasePath + fileName);
                File targetFile = new File(targetBaseDir + fileName);

                if (sourceFile.exists()) {
                    Files.copy(sourceFile.toPath(), targetFile.toPath(), StandardCopyOption.REPLACE_EXISTING);

                    if (savedOriginalPaths.length() > 0) savedOriginalPaths.append(",");
                    savedOriginalPaths.append("selectPhotos/originalPhotos/").append(fileName);
                }
            }

            // 精修照片也复制到不同目录（可选：也可以和原片同目录）
            String retouchedTargetDirPath = "d:/upload/selectPhotos/retouchedPhotos/";
            File retouchedTargetDir = new File(retouchedTargetDirPath);
            if (!retouchedTargetDir.exists()) {
                retouchedTargetDir.mkdirs();
            }

            for (String photoPath : confirmedRetouched) {
                String fileName = photoPath.substring(photoPath.lastIndexOf("/") + 1);
                File sourceFile = new File(sourceBasePath + fileName);
                File targetFile = new File(retouchedTargetDirPath + fileName);

                if (sourceFile.exists()) {
                    Files.copy(sourceFile.toPath(), targetFile.toPath(), StandardCopyOption.REPLACE_EXISTING);

                    if (savedRetouchedPaths.length() > 0) savedRetouchedPaths.append(",");
                    savedRetouchedPaths.append("selectPhotos/retouchedPhotos/").append(fileName);
                }
            }

                // 新建
              SelectPhotos selectPhotos = new SelectPhotos();
                selectPhotos.setAppointmentId_zjp(appointmentId);
                selectPhotos.setUserId_zjp(userId);
                selectPhotos.setMerchantId_zjp(merchantId);
                selectPhotos.setOriginalPhotos_zjp(savedOriginalPaths.toString());
                selectPhotos.setRetouchedPhotos_zjp(savedRetouchedPaths.toString());
                selectPhotos.setContent_zjp(retouchContent);
                selectPhotos.setExtraFee_zjp(extraFee);
                pts.insertSelection(selectPhotos);
            response.put("success", true);
            response.put("message", "选片保存成功");
            return response;

        } catch (Exception e) {
            e.printStackTrace();
            response.put("success", false);
            response.put("message", "服务器错误: " + e.getMessage());
            return response;
        }
    }

    @RequestMapping("/download")
    public String download(Model model, HttpSession session) {
        long id = ((Merchant) session.getAttribute("m")).getMerchantId_zjp();
        List<Appointment> appointments = aps.selectAppointmentByMerchantIdAndStatus2(id);
        List<User> users = ms.selectAllUser();
        List <Package> packages=ps.getAllPackages();
        List<SelectPhotos> allSelections = pts.getAllSelectionsByMerchantId(id);
        Map<Long, SelectPhotos> selectionResults = new HashMap<>();
        for (SelectPhotos sp : allSelections) {
            selectionResults.put(sp.getAppointmentId_zjp(), sp);
        }
        model.addAttribute("packageList",packages);
        model.addAttribute("appointments", appointments);
        model.addAttribute("u", users);
        model.addAttribute("selectionResults", selectionResults);
        return "DownloadFile";
    }

    @RequestMapping("/downloadSelection")
    public void downloadSelection(
            @RequestParam("appointmentId") Long appointmentId,
            @RequestParam("userId") Long userId,
            HttpServletResponse response) {

        try {
            // 1. 根据appointmentId获取选片信息
           SelectPhotos selection = pts.getSelectionByAppointmentId(appointmentId);
Package pak=ps.getPackageByappointmentId(appointmentId);
            if (selection == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "未找到选片信息");
                return;
            }

            // 2. 获取用户信息
            User user = us.getUserById(userId);
            String userName = user != null ? user.getUserName_zjp() : "未知用户";

            // 3. 设置响应头
            String zipFileName = userName+"-"+pak.getPackageName_zjp() + "_选片内容.zip";
            response.setContentType("application/zip");
            response.setHeader("Content-Disposition", "attachment; filename=\"" +
                    new String(zipFileName.getBytes(StandardCharsets.UTF_8), StandardCharsets.ISO_8859_1) + "\"");

            // 4. 创建ZIP输出流
            ZipOutputStream zipOut = new ZipOutputStream(response.getOutputStream());

            // 5. 添加备注内容为TXT文件
            if (selection.getContent_zjp() != null && !selection.getContent_zjp().isEmpty()) {
                ZipEntry txtEntry = new ZipEntry("客户备注.txt");
                zipOut.putNextEntry(txtEntry);
                zipOut.write(selection.getContent_zjp().getBytes(StandardCharsets.UTF_8));
                zipOut.closeEntry();
            }

            // 6. 添加精修照片到ZIP
            if (selection.getRetouchedPhotos_zjp() != null && !selection.getRetouchedPhotos_zjp().isEmpty()) {
                String[] photoPaths = selection.getRetouchedPhotos_zjp().split(",");

                for (String photoPath : photoPaths) {
                    if (photoPath != null && !photoPath.trim().isEmpty()) {
                        // 提取文件名
                        String fileName = photoPath.substring(photoPath.lastIndexOf('/') + 1);
                        File photoFile = new File("d:/upload/selectPhotos/retouchedPhotos/" + fileName);

                        if (photoFile.exists()) {
                            ZipEntry photoEntry = new ZipEntry("photos/" + fileName);
                            zipOut.putNextEntry(photoEntry);

                            // 读取文件并写入ZIP
                            try (FileInputStream fis = new FileInputStream(photoFile)) {
                                byte[] buffer = new byte[1024];
                                int length;
                                while ((length = fis.read(buffer)) > 0) {
                                    zipOut.write(buffer, 0, length);
                                }
                            }
                            zipOut.closeEntry();
                        }
                    }
                }
            }

            // 7. 完成并关闭ZIP流
            zipOut.finish();
            zipOut.close();

        } catch (Exception e) {
            e.printStackTrace();
            try {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "下载失败");
            } catch (IOException ex) {
                ex.printStackTrace();
            }
        }
    }

    @RequestMapping("/toMerchantFinalPhotos")
    public String toMerchantFinalPhotos(Model model, HttpSession session) {
        long id = ((Merchant) session.getAttribute("m")).getMerchantId_zjp();
        List<Appointment> appointments = aps.selectAppointmentByMerchantIdAndStatus2(id);
        List<Package> packages = us.selectAllPackage();
        List<User> users = ms.selectAllUser();
        List<SelectPhotos> selectPhotos=pts.getAllSelectionsByMerchantId(id);
        List<FinalPhotos> finalPhotosList = pts.getFinalPhotosByMerchantId(id);
        Map<Long, FinalPhotos> finalPhotosMap = new HashMap<>();
        for (FinalPhotos fp : finalPhotosList) {
            finalPhotosMap.put(fp.getAppointmentId_zjp(), fp);
        }
        model.addAttribute("appointments", appointments);
        model.addAttribute("selectPhotos",selectPhotos);
        model.addAttribute("u", users);
        model.addAttribute("packages", packages);
        model.addAttribute("finalPhotosMap", finalPhotosMap);
        return "MerchantFinalPhotos";
    }

    @PostMapping("/uploadFinalPhotos")
    @ResponseBody
    public Map<String, Object> uploadFinalPhotos(
            @RequestParam("appointmentId") Long appointmentId,
            @RequestParam("userId") Long userId,
            @RequestParam("merchantId") Long merchantId,
//            @RequestParam("finalPhotos") MultipartFile[] files,
            MultipartRequest filesReq,

            HttpSession session) {
        List<MultipartFile> files = new ArrayList<>();


        filesReq.getMultiFileMap()
                .forEach((fieldName, multipartFiles) -> {
                    files.addAll(multipartFiles);
                });
        Map<String, Object> result = new HashMap<>();

        try {
            // 验证商家权限
            Merchant merchant = (Merchant) session.getAttribute("m");
            if (merchant == null) {
                result.put("success", false);
                result.put("message", "商家未登录");
                return result;
            }

            if (files == null || files.size() == 0) {
                result.put("success", false);
                result.put("message", "请选择要上传的文件");
                return result;
            }
            String baseDir = "d:/upload/finalFile/";
            File dir = new File(baseDir);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            StringBuilder fileUrls = new StringBuilder();

            // 定义图片扩展名
            Set<String> imageExtensions = new HashSet<>(Arrays.asList(
                    ".jpg", ".jpeg", ".png", ".gif", ".bmp", ".webp", ".tiff"
            ));

            for (MultipartFile file : files) {
                if (file.isEmpty()) continue;

                if (file.getSize() > 50 * 1024 * 1024) {
                    result.put("success", false);
                    result.put("message", "文件 [" + file.getOriginalFilename() + "] 超过50MB限制");
                    return result;
                }

                String originalFilename = file.getOriginalFilename();
                if (originalFilename == null || originalFilename.trim().isEmpty()) {
                    continue; // 忽略无名文件
                }

                String fileExtension = originalFilename.substring(originalFilename.lastIndexOf(".")).toLowerCase();

                String fileName;
                // 判断是否为图片
                if (imageExtensions.contains(fileExtension)) {
                    // 图片：重命名
                    fileName = System.currentTimeMillis() + "_" +
                            UUID.randomUUID().toString().substring(0, 8) + fileExtension;
                } else {
                    // 非图片：保留原名
                    fileName = originalFilename; // 可以考虑过滤非法字符，如 ../ 等
                }

                Path filePath = Paths.get(baseDir, fileName);
                Files.write(filePath, file.getBytes());

                // 拼接 URL（相对路径）
                String url = "finalFile/" + fileName;
                if (fileUrls.length() > 0) fileUrls.append(",");
                fileUrls.append(url);

                // 保存到数据库
                FinalPhotos finalPhoto = new FinalPhotos();
                finalPhoto.setAppointmentId_zjp(appointmentId);
                finalPhoto.setUserId_zjp(userId);
                finalPhoto.setMerchantId_zjp(merchantId);
                finalPhoto.setFileUrl_zjp(url);
                pts.saveFinalPhoto(finalPhoto);
            }

            // 更新预约状态
         boolean success= aps.updateAppointmentStatus(appointmentId, "已完成");
if (success)
{
    result.put("success", true);
    result.put("message", "成片上传成功！");
    return result;
}else {
    result.put("success", false);
    result.put("message", "成片上传失败！");
    return result;
}
        } catch (IOException e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "文件写入失败：" + e.getMessage());
            return result;
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "系统错误：" + e.getMessage());
            return result;
        }
    }

    @RequestMapping("/toUserFinalPhotos")
    public String toUserFinalPhotos(Model model, HttpSession session) {
        long id = ((User) session.getAttribute("u")).getUserId_zjp();
        List<Appointment> appointments = aps.selectAppointmentByUserIdAndStatus3(id);
        List<Package> packages = us.selectAllPackage();
        List<Merchant> merchants = as.selectAllMerchant();
        List<FinalPhotos> finalPhotos = pts.getFinalPhotosByUserId(id);
        model.addAttribute("appointments", appointments);
        model.addAttribute("merchants", merchants);
        model.addAttribute("packages", packages);
        model.addAttribute("finalPhotos", finalPhotos);
        return "UserFinalPhotos";
    }

    @GetMapping("/downloadFinalPhoto")
    public void downloadFinalPhoto(
            @RequestParam("fileUrl") String fileUrl,
            @RequestParam("id") Long finalPhotoId,
            HttpServletResponse response) {

        try {
            // 1. 根据ID验证文件存在性和用户权限
            FinalPhotos finalPhoto = pts.getFinalPhotoById(finalPhotoId);
            if (finalPhoto == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "文件不存在");
                return;
            }

            // 2. 将相对路径转换为绝对路径
            String basePath = "D:\\upload\\"; // 您的文件存储根目录
            String filePath;

            if (fileUrl.startsWith("finalFile/")) {
                filePath = basePath + fileUrl;
            } else if (fileUrl.contains("finalFile")) {
                // 如果已经是相对路径但格式不同
                filePath = basePath + fileUrl;
            } else {
                // 直接使用完整路径（如果已经是绝对路径）
                filePath = fileUrl;
            }

            // 3. 创建文件对象
            File file = new File(filePath);

            // 4. 检查文件是否存在
            if (!file.exists()) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "文件不存在，路径: " + filePath);
                return;
            }

            // 5. 设置响应头
            String fileName = file.getName();
            String mimeType = URLConnection.guessContentTypeFromName(fileName);
            if (mimeType == null) {
                mimeType = "application/octet-stream";
            }

            response.setContentType(mimeType);
            response.setHeader("Content-Disposition",
                    "attachment; filename=\"" + URLEncoder.encode(fileName, "UTF-8") + "\"");
            response.setContentLength((int) file.length());

            // 6. 将文件写入响应输出流
            try (InputStream inputStream = new BufferedInputStream(new FileInputStream(file));
                 OutputStream outputStream = response.getOutputStream()) {

                byte[] buffer = new byte[1024];
                int bytesRead;
                while ((bytesRead = inputStream.read(buffer)) != -1) {
                    outputStream.write(buffer, 0, bytesRead);
                }
                outputStream.flush();
            }

        } catch (IOException e) {
            // 记录日志
            logger.error("下载文件失败: " + e.getMessage(), e);
            try {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "下载失败");
            } catch (IOException ex) {
                logger.error("发送错误响应失败: " + ex.getMessage(), ex);
            }
        }
    }

//    标记为已确认
    @PostMapping("/markAsConfirmed")
    @ResponseBody
    public Map<String, Object> markAsConfirmed(@RequestParam("id") Long finalPhotoId,@RequestParam("appointmentId") Long appointmentId,HttpSession session) {
        Map<String, Object> result = new HashMap<>();

        try {
        // 更新确认状态
            int success1 = pts.markAsConfirmed(finalPhotoId);
            if (success1<0)
            {
                result.put("success", false);
                result.put("message", "更新状态失败");
            }else {
                result.put("success", true);
            }
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "服务器错误: " + e.getMessage());
        }

        return result;
    }

    //下载原片
    @PostMapping("/downloadOriginalPhotos")
    public void downloadOriginalPhotos(
            @RequestParam("appointmentId") Long appointmentId,
            @RequestParam("userId") Long userId,
            HttpServletResponse response) throws Exception {

        // 1. 验证支付状态
        Appointment appointment = aps.getAppointmentById(appointmentId);
        if (appointment == null || !"已支付".equals(appointment.getPaymentStatus_zjp())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "未支付或无权下载");
            return;
        }

        // 2. 获取选片结果
        SelectPhotos selectionResult = pts.getSelectionByAppointmentId(appointmentId);
        if (selectionResult == null || !StringUtils.hasText(selectionResult.getOriginalPhotos_zjp())) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "未找到原片");
            return;
        }

        // 3. 获取用户名用于 ZIP 文件名
        User user = us.getUserById(userId);
        String userName = user != null ? user.getUserName_zjp() : "用户";
        String zipFileName = userName + "_原片.zip";

        // 4. 设置响应头（关键：使用 ISO-8859-1 编码文件名）
        response.setContentType("application/zip");
        response.setHeader("Content-Disposition", "attachment; filename=\"" +
                new String(zipFileName.getBytes(StandardCharsets.UTF_8), StandardCharsets.ISO_8859_1) + "\"");

        // 5. 创建 ZIP 流
        try (ZipOutputStream zipOut = new ZipOutputStream(response.getOutputStream())) {
            String[] photoUrls = selectionResult.getOriginalPhotos_zjp().split(",");
            int fileCount = 0;

            for (String photoUrl : photoUrls) {
                if (StringUtils.hasText(photoUrl)) {
                    String trimmedUrl = photoUrl.trim();
                    try {
                        String fileName = trimmedUrl.substring(trimmedUrl.lastIndexOf("/") + 1);
                        String filePath = "d:/upload/selectPhotos/originalPhotos/" + fileName;
                        File photoFile = new File(filePath);

                        if (photoFile.exists() && photoFile.isFile()) {
                            ZipEntry zipEntry = new ZipEntry("originals/" + fileName); // 可选子目录
                            zipOut.putNextEntry(zipEntry);

                            try (FileInputStream fis = new FileInputStream(photoFile)) {
                                byte[] buffer = new byte[1024];
                                int length;
                                while ((length = fis.read(buffer)) > 0) {
                                    zipOut.write(buffer, 0, length);
                                }
                            }
                            zipOut.closeEntry();
                            fileCount++;
                        }
                    } catch (Exception e) {
                        System.err.println("处理原片失败: " + trimmedUrl + ", 错误: " + e.getMessage());
                        e.printStackTrace();
                    }
                }
            }

            if (fileCount == 0) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "未找到可下载的原片文件");
                return;
            }

            zipOut.finish();
//            System.out.println("成功打包 " + fileCount + " 个原片文件");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "生成原片压缩包失败");
        }
    }
}

