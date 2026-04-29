package com.zjp.controller;

import com.zjp.entity.Admin;
import com.zjp.entity.Merchant;
import com.zjp.service.AdminService;
import com.zjp.service.MerchantService;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
@Controller
@RequestMapping("/admin")
public class AdminController {
    static final Log logger= LogFactory.getLog(com.zjp.controller.UserController.class);

    @Autowired
    AdminService as;
    @Autowired
    MerchantService ms;

    @RequestMapping(value = "/updateStatus", method = RequestMethod.POST)
    @ResponseBody
    public ResponseEntity<Map<String, Object>> updateStatus(
            @RequestParam("merchantId") Long merchantId,
            @RequestParam("status") String status,
            @RequestParam(value = "reason", required = false) String reason) {

        try {
           Merchant merchant=ms.getMerchantById(merchantId);
           merchant.setStatus_zjp(status);
           merchant.setReason_zjp(reason);
            as.updateMerchantStatus(merchant);
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "商家状态更新成功");
            return ResponseEntity.ok(response);

        } catch (Exception e) {
            e.printStackTrace();
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", "操作失败：" + e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
@RequestMapping("/toMain")
    public String toMain(HttpSession session ,Model model)
{
   Admin admin=(Admin)session.getAttribute("a");
    if(admin!=null)
    {
        List<Merchant> merchants = as.selectAllMerchant();
        model.addAttribute("m", merchants);
        logger.info("登录成功");
        session.setAttribute("a",admin);
        return "AdminMain";
    }
    logger.info("登录失败");
    return null;
}



    @RequestMapping("/logout")
    public String toLogout() {
        return "redirect:/index.jsp";
    }
}
