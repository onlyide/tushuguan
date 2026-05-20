package com.itmk.upload.image;

import com.itmk.utils.ResultUtils;
import com.itmk.utils.ResultVo;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.UUID;

/**
 * 图片上传控制器
 * 支持按类型分类存储：room / lost / student
 */
@RestController
@RequestMapping("/api/upload")
public class ImageUploadController {

    /** 上传根目录（来自 application.yml 的 web.uploadpath） */
    @Value("${web.uploadpath}")
    private String uploadBasePath;

    /**
     * 图片上传
     * @param file  图片文件
     * @param type  存储类型：room / lost / student（默认 room）
     */
    @PostMapping("/uploadImage")
    public ResultVo uploadImage(
            @RequestParam("file") MultipartFile file,
            @RequestParam(value = "type", defaultValue = "room") String type) {
        try {
            // 1. 校验文件类型
            String contentType = file.getContentType();
            if (contentType == null || !contentType.startsWith("image/")) {
                return ResultUtils.error("只能上传图片文件！");
            }

            // 2. 确定存储子目录（room / lost / student）
            String subDir = type + "/";
            File dir = new File(uploadBasePath + subDir);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            // 3. 生成唯一文件名，保留原扩展名
            String originalName = file.getOriginalFilename();
            String ext = (originalName != null && originalName.contains("."))
                    ? originalName.substring(originalName.lastIndexOf("."))
                    : ".jpg";
            String newFileName = UUID.randomUUID().toString().replace("-", "") + ext;

            // 4. 保存文件
            File targetFile = new File(dir, newFileName);
            file.transferTo(targetFile);

            // 5. 返回相对路径（前端自行拼接基地址）
            String relativePath = subDir + newFileName;
            return ResultUtils.success("上传成功", relativePath);

        } catch (Exception e) {
            e.printStackTrace();
            return ResultUtils.error("上传失败：" + e.getMessage());
        }
    }

    /**
     * 删除图片（按相对路径删除）
     * @param path  相对路径，如 "room/abc123.jpg"
     */
    @DeleteMapping("/deleteImage")
    public ResultVo deleteImage(@RequestParam("path") String path) {
        try {
            // 安全检查：防止路径遍历攻击
            if (path.contains("..") || path.contains("\\")) {
                return ResultUtils.error("非法路径！");
            }

            File file = new File(uploadBasePath + path);
            if (file.exists() && file.isFile()) {
                Files.delete(Paths.get(file.getAbsolutePath()));
                return ResultUtils.success("删除成功");
            }
            return ResultUtils.success("文件不存在，无需删除");
        } catch (IOException e) {
            e.printStackTrace();
            return ResultUtils.error("删除失败：" + e.getMessage());
        }
    }
}
