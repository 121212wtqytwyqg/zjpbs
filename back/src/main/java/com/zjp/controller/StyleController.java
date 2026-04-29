package com.zjp.controller;

import com.zjp.entity.Style;
import com.zjp.service.StyleService;
import org.apache.commons.logging.Log;
import org.apache.commons.logging.LogFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.text.SimpleDateFormat;
import java.util.List;
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
@Controller
@RequestMapping("/style")
public class StyleController {
    @Autowired
    StyleService ss;
    static final Log logger= LogFactory.getLog(com.zjp.controller.UserController.class);
    @RequestMapping("/addStyle")
    public String addStyle(@RequestParam String styleName_zjp, @RequestParam String description_zjp, Model model) {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        String createdTime_zjp = sdf.format(System.currentTimeMillis());
        try {
            int result = ss.addStyle(new Style(styleName_zjp,description_zjp,createdTime_zjp));
            if (result > 0) {
                List<Style> styles = ss.selectAll();
                model.addAttribute("styleList",styles);
                model.addAttribute("msg", "风格添加成功");
                logger.info("添加风格成功");
            } else {
                model.addAttribute("msg", "风格添加失败");
                logger.warn("添加风格失败" );
            }
        } catch (Exception e) {
            model.addAttribute("msg", "服务器错误：" + e.getMessage());
            logger.error("添加风格时发生错误：" + e.getMessage(), e);
        }
        return "Style"; // 返回到风格管理页面
    }
    // 获取所有风格
    @RequestMapping("/styleList")
    public String styleList(Model model) {
            List<Style> styles = ss.selectAll();
           model.addAttribute("styleList",styles);
           return "Style";
    }

    // 更新风格
    @RequestMapping("/updateStyle")
    public String updateStyle(@RequestParam long styleId_zjp,
                              @RequestParam String styleName_zjp,
                              @RequestParam String description_zjp,
                              Model model) {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        String createdTime_zjp = sdf.format(System.currentTimeMillis());
        try {
            Style style = new Style(styleName_zjp, description_zjp, createdTime_zjp);
            style.setStyleId_zjp(styleId_zjp);
            int result = ss.updateStyle(style); // 需要实现此方法
            if (result > 0) {
                model.addAttribute("msg", "风格更新成功");
                List<Style> styles = ss.selectAll();
                model.addAttribute("styleList",styles);
            } else {
                model.addAttribute("msg", "风格更新失败");
            }
        } catch (Exception e) {
            model.addAttribute("msg", "服务器错误：" + e.getMessage());
        }
        return "Style";
    }

    // 删除风格
    @RequestMapping("/deleteStyle")
    public String deleteStyle(@RequestParam int styleId_zjp, Model model) {
        try {
            int result = ss.deleteStyle(styleId_zjp); // 需要实现此方法
            if (result > 0) {
                List<Style> styles = ss.selectAll();
                model.addAttribute("styleList",styles);
                model.addAttribute("msg", "风格删除成功");
            } else {
                model.addAttribute("msg", "风格删除失败");
            }
        } catch (Exception e) {
            model.addAttribute("msg", "服务器错误：" + e.getMessage());
        }
        return "Style";
    }
    @RequestMapping("/toBack")
    public String toBack() {
        return "AdminMain";
    }
}
