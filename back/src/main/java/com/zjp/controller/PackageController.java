package com.zjp.controller;

import com.zjp.entity.*;
import com.zjp.entity.Package;
import com.zjp.service.*;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartRequest;

import javax.imageio.metadata.IIOMetadataNode;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.*;
import java.io.File;
import java.text.SimpleDateFormat;
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
@Controller
@RequestMapping("/package")
public class PackageController {
    @Autowired
    PackageService ps;
    @Autowired
    StyleService ss;
    @Autowired
    ReviewsService rs;
    @Autowired
    MerchantService ms;
    @Autowired
    AdminService as;
    @Autowired
    UserService us;

    static final Log logger= LogFactory.getLog(com.zjp.controller.UserController.class);
    @RequestMapping("/addPackage")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> addPackage(
            @RequestParam String packageName_zjp,
            @RequestParam double price_zjp,
            @RequestParam int shootingDuration_zjp,
            @RequestParam long styleId_zjp,
            @RequestParam String scene_zjp,
            @RequestParam double depositAmount_zjp,
            @RequestParam int personCount_zjp,
            @RequestParam String containsContent_zjp,
            @RequestParam int originalcount_zjp,
            @RequestParam int retouched_zjp,
            @RequestParam("extraFee_zjp") Double extraOriginal_zjp,
            @RequestParam("extraRetouched_zjp") Double extraRetouched_zjp,
//            @RequestParam("sampleImages_zjp") MultipartFile[] sampleImages_zjp,
            MultipartRequest filesReq,

            HttpSession session) {

        Map<String, Object> response = new HashMap<>();

        List<MultipartFile> sampleImages_zjp = new ArrayList<>();
        filesReq.getMultiFileMap()
                .forEach((fieldName, multipartFiles) -> {
                    sampleImages_zjp.addAll(multipartFiles);
                });


        try {
            // 文件校验与上传逻辑（保持不变）
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            String createdTime_zjp = sdf.format(System.currentTimeMillis());
            StringBuilder sampleImagesPaths = new StringBuilder();

            for (MultipartFile file : sampleImages_zjp) {
                if (!file.isEmpty()) {
                    long maxFileSize = 10 * 1024 * 1024;
                    if (file.getSize() > maxFileSize) {
                        response.put("success", false);
                        response.put("message", "文件大小不能超过10MB");
                        return ResponseEntity.badRequest().body(response);
                    }

                    String originalFilename = file.getOriginalFilename();
                    if (originalFilename == null || !originalFilename.contains(".")) {
                        response.put("success", false);
                        response.put("message", "无效的文件名");
                        return ResponseEntity.badRequest().body(response);
                    }

                    String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
                    String fileName = System.currentTimeMillis() + "_" + UUID.randomUUID().toString().substring(0, 4) + fileExtension;

                    String baseDir = "d:" + File.separator + "upload" + File.separator + "sampleImages" + File.separator;
                    File dir = new File(baseDir);
                    if (!dir.exists()) {
                        dir.mkdirs();
                    }

                    File targetFile = new File(dir, fileName);
                    file.transferTo(targetFile);

                    if (sampleImagesPaths.length() > 0) {
                        sampleImagesPaths.append(",");
                    }
                    sampleImagesPaths.append("sampleImages/" + fileName);
                } else {
                    response.put("success", false);
                    response.put("message", "请选择有效的文件");
                    return ResponseEntity.badRequest().body(response);
                }
            }

            String sampleImagesPath_zjp = sampleImagesPaths.toString();
            long merchantId_zjp = ((Merchant) session.getAttribute("m")).getMerchantId_zjp();

            Package pck = new Package(merchantId_zjp, packageName_zjp, price_zjp, shootingDuration_zjp,
                    styleId_zjp, scene_zjp, depositAmount_zjp, personCount_zjp, containsContent_zjp,
                    originalcount_zjp, retouched_zjp, extraOriginal_zjp, extraRetouched_zjp,
                    createdTime_zjp, sampleImagesPath_zjp);

            int x = ps.addPackage(pck);
            if (x >= 1) {
                session.setAttribute("pck", pck);
                logger.info("添加成功");
                response.put("success", true);
                response.put("message", "套餐添加成功");
            } else {
                logger.info("添加失败");
                response.put("success", false);
                response.put("message", "添加失败，请重试");
            }

        } catch (IOException e) {
            logger.error("文件上传异常", e);
            response.put("success", false);
            response.put("message", "文件上传失败，请重试");
            return ResponseEntity.status(500).body(response);
        } catch (Exception e) {
            logger.error("系统异常", e);
            response.put("success", false);
            response.put("message", "系统错误，请联系管理员");
            return ResponseEntity.status(500).body(response);
        }

        return ResponseEntity.ok(response);
    }

    @RequestMapping("/updatePackage")
    public String updatePackage(
            @RequestParam("packageId") Long packageId,
            @RequestParam("packageName") String packageName,
            @RequestParam("price") Double price,
            @RequestParam("shootingDuration") Integer shootingDuration,
            @RequestParam("styleId") Long styleId,
            @RequestParam("scene") String scene,
            @RequestParam("depositAmount") Double depositAmount,
            @RequestParam("personCount") Integer personCount,
            @RequestParam("containsContent") String containsContent,
            @RequestParam("originalcount")int originalcount,
            @RequestParam("retouched") int retouched,
            @RequestParam("extraOriginal_zjp") Double extraOriginal_zjp,
            @RequestParam("extraRetouched_zjp") Double extraRetouched_zjp,
            @RequestParam(value = "deletedImages", required = false) String deletedImages,
//            @RequestParam(value = "newImages", required = false) MultipartFile[] newImages,
            @RequestParam(value = "originalImagePaths", required = false) String[] originalImagePaths,
//            @RequestParam(value = "replacementImages", required = false) MultipartFile[] replacementImages,
//            MultipartRequest filesReq,
//            @RequestParam(value = "filesReq", required = false) MultipartRequest filesReq,


            Model model,
            HttpServletRequest request,HttpSession session) {
        long id=((Merchant)session.getAttribute("m")).getMerchantId_zjp();

        List<MultipartFile> newImages = new ArrayList<>();
        List<MultipartFile> replacementImages = new ArrayList<>();


        if (request instanceof MultipartRequest) {
            MultipartRequest multipartRequest = (MultipartRequest) request;
            Map<String, MultipartFile> allFiles = multipartRequest.getFileMap();
            multipartRequest.getMultiFileMap()
                    .forEach((fieldName, multipartFiles) -> {
                        if(fieldName.startsWith("newImages")){
                            newImages.addAll(multipartFiles);
                        }
                        else if(fieldName.startsWith("replacementImages")){
                            replacementImages.addAll(multipartFiles);
                        }
                    });
        }




        try {
            // 1. 获取原有套餐信息
            Package existingPackage = ps.getPackageById(packageId);
            if (existingPackage == null) {
                model.addAttribute("message", "套餐不存在");
                return getAll(model, id);
            }

            // 2. 处理图片更新
            List<String> currentImages = new ArrayList<>();
            if (existingPackage.getSampleImages_zjp() != null && !existingPackage.getSampleImages_zjp().isEmpty()) {
                currentImages = new ArrayList<>(Arrays.asList(existingPackage.getSampleImages_zjp().split(",")));
            }

            // 2.1 处理删除的图片
            if (deletedImages != null && !deletedImages.isEmpty()) {
                List<String> toDelete = Arrays.asList(deletedImages.split(","));
                currentImages.removeAll(toDelete);

                // 物理删除图片文件
                for (String imagePath : toDelete) {
                    deleteImageFile(imagePath, request);
                }
            }

            // 2.2 处理新添加的图片
            if (newImages != null) {
                for (MultipartFile file : newImages) {
                    if (!file.isEmpty()) {
                        try {
                            String imagePath = saveImageFile(file, request);
                            if (imagePath != null) {
                                currentImages.add(imagePath);
                            }
                        } catch (IOException e) {
                            // 处理文件保存错误
                            model.addAttribute("message", "图片保存失败: " + e.getMessage());
                            return getAll(model, id);
                        }
                    }
                }
            }

            // 2.3 处理替换的图片 - 需要特殊处理
            if (replacementImages != null && replacementImages.size() > 0
                    && originalImagePaths != null && originalImagePaths.length == replacementImages.size()) {
                for (int i = 0; i < replacementImages.size(); i++) {
                    MultipartFile file = replacementImages.get(i);
                    String originalPath = originalImagePaths[i];

                    // 从当前图片列表中移除原图
                    currentImages.remove(originalPath);

                    // 物理删除原图文件
                    deleteImageFile(originalPath, request);

                    // 保存新图并添加到列表
                    if (!file.isEmpty()) {
                        String imagePath = saveImageFile(file, request);
                        if (imagePath != null) {
                            currentImages.add(imagePath);
                        }
                    }
                }
            }

            // 3. 更新套餐信息
            Package updatedPackage = new Package();
            updatedPackage.setPackageId_zjp(packageId);
            updatedPackage.setPackageName_zjp(packageName);
            updatedPackage.setPrice_zjp(price);
            updatedPackage.setShootingDuration_zjp(shootingDuration);
            updatedPackage.setStyleId_zjp(styleId);
            updatedPackage.setScene_zjp(scene);
            updatedPackage.setDepositAmount_zjp(depositAmount);
            updatedPackage.setPersonCount_zjp(personCount);
            updatedPackage.setContainsContent_zjp(containsContent);
            updatedPackage.setOriginalcount_zjp(originalcount);
            updatedPackage.setRetouched_zjp(retouched);
            updatedPackage.setExtraOriginal_zjp(extraOriginal_zjp);
            updatedPackage.setExtraRetouched_zjp(extraRetouched_zjp);
            updatedPackage.setSampleImages_zjp(String.join(",", currentImages));

            int result = ps.updatePackage(updatedPackage);
            if (result > 0) {
                model.addAttribute("success", true); // 添加成功标识
                return getAll(model, id);
            } else {
                model.addAttribute("message", "更新套餐失败");
                return getAll(model, id);
            }
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("message", "系统错误: " + e.getMessage());
            return getAll(model, id);
        }
    }

    @PostMapping("/updateStatus")
    @ResponseBody
    public String updateStatus(
            @RequestParam("packageId") Long packageId,
            @RequestParam("status") String status) {

        int x = ps.updateStatus(new Package(packageId, status));
        if (x > 0) {
            System.out.println("更新成功");
            return "UpadatePackage";
        }
        System.out.println("更新失败");
        return "Error";
    }
    // 保存图片文件
    private String saveImageFile(MultipartFile file, HttpServletRequest request) throws IOException {
        // 1. 检查文件大小（限制10MB）
        long maxFileSize = 10 * 1024 * 1024; // 10MB
        if (file.getSize() > maxFileSize) {
            throw new IOException("文件大小不能超过10MB");
        }

        // 2. 检查文件名合法性
        String originalFilename = file.getOriginalFilename();
        if (originalFilename == null || !originalFilename.contains(".")) {
            throw new IOException("无效的文件名");
        }

        // 3. 生成唯一文件名
        String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
        String fileName = System.currentTimeMillis() + "_" + UUID.randomUUID().toString().substring(0, 4) + fileExtension;

        // 4. 确定存储路径
        String baseDir = "d:" + File.separator + "upload" + File.separator + "sampleImages" + File.separator;
        File dir = new File(baseDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }

        // 5. 保存文件
        File targetFile = new File(dir, fileName);
        file.transferTo(targetFile);

        // 6. 返回相对路径
        return "sampleImages/" + fileName;
    }

    // 删除图片文件
    private void deleteImageFile(String imagePath, HttpServletRequest request) {
        try {
            String realPath = request.getServletContext().getRealPath("/");
            if (realPath == null) {
                realPath = "";
            }

            // 构建完整文件路径
            String fullPath = "d:" + File.separator + "upload" + File.separator + imagePath;
            File file = new File(fullPath);

            if (file.exists()) {
                if (!file.delete()) {
                    System.err.println("无法删除文件: " + fullPath);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    private String getAll(Model model, long merchantId) {
        List<Package> packages = ps.selectByMerchantId(merchantId);
        List<Style> styles = ss.selectAll();
        model.addAttribute("styleList", styles);
        model.addAttribute("packageList", packages);
        return "UpadatePackage";
    }
    @RequestMapping("/toMain")
    public String toMain()
    {
        return "MerchantMain";
    }

    @GetMapping("/getByStyle")
    public Map<String, Object> getPackagesByStyle(@RequestParam("styleId") Long styleId) {
        Map<String, Object> result = new HashMap<>();
        try {
            List<Package> packages = ps.getPackagesByStyle(styleId);
            result.put("success", true);
            result.put("packages", packages);
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "获取套餐失败: " + e.getMessage());
        }
        return result;
    }

    @GetMapping("/getAll")
    public Map<String, Object> getAllPackages() {
        Map<String, Object> result = new HashMap<>();
        try {
            List<Package> packages = ps.getAllPackages();
            result.put("success", true);
            result.put("packages", packages);
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "获取套餐失败: " + e.getMessage());
        }
        return result;
    }

    @RequestMapping("/toDetail")
    public String toDetail(@RequestParam("id") Long packegId,@RequestParam("merchantId") Long merchantId,Model model, HttpSession session)
    {

        Package packages=ps.getPackageById(packegId);
        List<Reviews> reviews = rs.getReviewByPackegId(packegId); // 主评论 + 用户信息
        Merchant merchants=ms.getMerchantByPackageId(packegId);
        if (packages == null) {
            throw new RuntimeException("套餐不存在，ID: " + packegId);
        }
        if (merchants == null) {
            throw new RuntimeException("商家不存在，ID: " + merchantId);
        }
        model.addAttribute("m", merchants);
        model.addAttribute("packages", packages);
        model.addAttribute("reviews", reviews);
        return "PackageDetail";
    }

    @PostMapping("/toggleFavorite")
    @ResponseBody
    public Map<String, Object> toggleFavorite(@RequestParam Long packageId,
                                              @RequestParam String action,
                                              HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        try {
            User user = (User) session.getAttribute("u");
            if (user == null) {
                result.put("success", false);
                result.put("message", "请先登录");
                return result;
            }

            Long userId = user.getUserId_zjp();

            if ("add".equals(action)) {
                // 检查是否已存在收藏记录
                Favorites existingFavorite = ps.getFavoriteByUserAndPackage(userId, packageId);

                if (existingFavorite != null) {
                    // 更新状态为1（收藏）
                    existingFavorite.setStatus_zjp(1);
                    ps.updateFavorite(existingFavorite);
                } else {
                    // 创建新的收藏记录
                    Favorites favorite = new Favorites();
                    favorite.setUserId_zjp(userId);
                    favorite.setPackageId_zjp(packageId);
                    ps.addFavorite(favorite);
                }
            } else {
                // 移除收藏（将状态设为0）
                Favorites favorite = ps.getFavoriteByUserAndPackage(userId, packageId);
                if (favorite != null) {
                    favorite.setStatus_zjp(0);
                    ps.updateFavorite(favorite);
                }
            }

            result.put("success", true);
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "操作失败: " + e.getMessage());
        }

        return result;
    }

    @RequestMapping("/toFavorites")
    public String toFavorites(HttpSession session,Model model)
    {
        User user = (User) session.getAttribute("u");
        List<Favorites> favorites=ps.getFavoritesByUserIdAndStatus(user.getUserId_zjp());
        List<Merchant> merchants = as.selectAllMerchant();
        List<Package> packages = us.selectAllPackage();
        model.addAttribute("favorites", favorites);
        model.addAttribute("packages", packages);
        model.addAttribute("merchants", merchants);
        return "MyFavorites";
    }

    @RequestMapping("/toMerchantMainDetail")
    public String toMerchantMainDetail(@RequestParam Long packageId,HttpSession session,Model model)
    {
        List<Reviews> reviews=rs.getReviewByPackegId(packageId);
        Package packages=ps.getPackageById(packageId);
        Merchant merchant=ms.getMerchantByPackageId(packageId);
        model.addAttribute("packages", packages);
        model.addAttribute("reviews", reviews);
        model.addAttribute("merchant", merchant);
        return "MerchantMainDetail";
    }
}
