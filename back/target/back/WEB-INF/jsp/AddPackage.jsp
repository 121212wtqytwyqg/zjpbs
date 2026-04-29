<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>套餐管理</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #FF6B6B;
            --secondary-color: #4ECDC4;
            --accent-color: #FFE66D;
            --dark-color: #292F36;
            --light-color: #F7FFF7;
            --primary: var(--primary-color);
            --primary-light: #ff8e8e;
            --secondary: var(--secondary-color);
            --success: #4CD97B;
            --info: #4DB8FF;
            --warning: var(--accent-color);
            --light: var(--light-color);
            --dark: var(--dark-color);
            --gray: #6c757d;
            --gray-light: #e9ecef;
            --border: #dee2e6;
            --card-shadow: 0 4px 6px rgba(0, 0, 0, 0.05), 0 1px 3px rgba(0, 0, 0, 0.1);
            --card-shadow-hover: 0 10px 15px rgba(0, 0, 0, 0.1), 0 4px 6px rgba(0, 0, 0, 0.05);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: var(--light-color);
            color: var(--dark-color);
            line-height: 1.6;
            min-height: 100vh;
        }

        .dashboard-container {
            display: flex;
            height: 100vh; /* 固定高度为视口高度 */
            overflow: hidden; /* 防止整体滚动 */
        }

        /* 侧边栏样式 */
        .sidebar {
            width: 260px;
            background: linear-gradient(180deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white;
            padding: 0;
            transition: all 0.3s;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
            z-index: 1000;
        }

        .sidebar-header {
            padding: 24px 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            text-align: center;
        }

        .sidebar-header .logo {
            font-size: 1.5rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .sidebar-nav {
            padding: 20px 0;
        }

        .nav-item {
            margin-bottom: 5px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            color: rgba(255, 255, 255, 0.85);
            text-decoration: none;
            transition: all 0.3s;
            border-left: 3px solid transparent;
            cursor: pointer;
        }

        .nav-link:hover, .nav-link.active {
            background-color: rgba(255, 255, 255, 0.15);
            color: white;
            border-left-color: var(--success);
        }

        .nav-link i {
            margin-right: 12px;
            width: 20px;
            text-align: center;
        }

        /* 主内容区域 */
        .main-content {
            flex: 1;
            display: flex;
            flex-direction: column;
            overflow-x: hidden;
        }

        /* 顶部栏保持固定 */
        .topbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 16px 30px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.08);
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .page-title h1 {
            font-size: 1.8rem;
            font-weight: 600;
            color: var(--dark-color);
            margin-bottom: 5px;
        }

        .page-title p {
            color: var(--gray);
            font-size: 0.9rem;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid var(--border);
            cursor: pointer;
            transition: transform 0.3s;
        }

        .user-avatar:hover {
            transform: scale(1.05);
        }

        .user-details {
            display: flex;
            flex-direction: column;
        }

        .user-name {
            font-weight: 500;
            font-size: 0.95rem;
        }

        .user-role {
            font-size: 0.8rem;
            color: var(--gray);
        }

        .credit-badge {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        /* 内容区域可滚动 */
        .content-area {
            flex: 1; /* 占据剩余空间 */
            overflow-y: auto; /* 垂直滚动 */
            padding: 30px;
            -webkit-overflow-scrolling: touch; /* iOS 平滑滚动 */
        }
        /* 表单样式 */
        .form-container {
            position: relative;
            min-height: 100%;
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: var(--card-shadow);
            margin-bottom: 30px;
        }

        .form-container h1 {
            text-align: center;
            color: var(--dark-color);
            margin-bottom: 25px;
            font-size: 1.8rem;
            font-weight: 600;
        }

        .form-row {
            display: flex;
            flex-wrap: wrap;
            margin: 0 -15px;
        }

        .form-group {
            flex: 1 0 calc(50% - 30px);
            margin: 0 15px 20px;
            min-width: 250px;
        }

        .form-group.full-width {
            flex: 1 0 100%;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: var(--dark-color);
        }

        .form-group input[type="text"],
        .form-group input[type="number"],
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid var(--border);
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 0.95rem;
            transition: border-color 0.3s;
        }

        .form-group input[type="text"]:focus,
        .form-group input[type="number"]:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 2px rgba(255, 107, 107, 0.1);
        }

        .btn-submit {
            background-color: var(--primary-color);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: 500;
            transition: all 0.3s;
        }

        .btn-submit:hover {
            background-color: var(--primary-light);
            transform: translateY(-2px);
        }

        .btn-return {
            background-color: var(--gray);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: 500;
            transition: all 0.3s;
            margin-right: 15px;
        }

        .btn-return:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
        }

        .error {
            color: var(--primary-color);
            margin-top: 5px;
            font-size: 0.85rem;
        }

        /* 图片上传区域样式 - 修改为与第二个示例一致 */
        .preview-container {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 15px;
        }
        .preview-item {
            position: relative;
            width: 150px;
            height: 150px;
            border: 1px dashed var(--border);
            border-radius: 4px;
            overflow: hidden;
            cursor: pointer;
        }
        .preview-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s;
        }
        .preview-item:hover .preview-image {
            transform: scale(1.05);
        }
        .remove-btn {
            position: absolute;
            top: 5px;
            right: 5px;
            background-color: rgba(255,0,0,0.7);
            color: white;
            border: none;
            border-radius: 50%;
            width: 24px;
            height: 24px;
            font-size: 12px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 2;
        }
        .file-input-container {
            position: relative;
            overflow: hidden;
            display: inline-block;
        }
        .file-input-button {
            border: 1px solid var(--primary-color);
            color: var(--primary-color);
            background-color: white;
            padding: 8px 15px;
            border-radius: 4px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.3s;
        }
        .file-input-button:hover {
            background-color: var(--primary-color);
            color: white;
        }
        #sampleImages_zjp {
            position: absolute;
            left: 0;
            top: 0;
            opacity: 0;
            width: 100%;
            height: 100%;
            cursor: pointer;
        }

        /* 图片放大查看模态框 */
        .modal {
            display: none;
            position: fixed;
            z-index: 1060;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.9);
            overflow: auto;
        }

        .modal-content {
            margin: auto;
            display: block;
            max-width: 90%;
            max-height: 90%;
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
        }

        .close {
            position: absolute;
            top: 20px;
            right: 40px;
            color: #f1f1f1;
            font-size: 40px;
            font-weight: bold;
            transition: 0.3s;
            cursor: pointer;
        }

        .close:hover {
            color: #bbb;
        }

        .deposit-option input[type="radio"] {
            margin-right: 8px;
        }

        .custom-deposit input[type="number"] {
            width: 120px;
            margin-left: 10px;
        }

        .checkbox-group {
            display: flex;
            align-items: center;
            margin-top: 10px;
        }

        .checkbox-group input[type="checkbox"] {
            margin-right: 10px;
            width: 18px;
            height: 18px;
        }

        .extra-fee-container {
            margin-top: 20px;
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 6px;
            border-left: 4px solid var(--secondary-color);
        }

        .extra-fee-info {
            margin-top: 8px;
            font-size: 0.85rem;
            color: var(--gray);
        }

        .success-modal, .error-modal {
            display: none;
            position: fixed;
            z-index: 1060;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.4);
        }

        .success-modal-content, .error-modal-content {
            background-color: #fefefe;
            margin: 15% auto;
            padding: 25px;
            border: 1px solid #888;
            width: 350px;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .success-modal-content h3 {
            color: var(--success);
        }

        .error-modal-content h3 {
            color: var(--primary-color);
        }

        .success-modal-content button, .error-modal-content button {
            background-color: var(--primary-color);
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 15px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .success-modal-content button:hover, .error-modal-content button:hover {
            background-color: var(--primary-light);
        }

        /* 子菜单样式 */
        .submenu {
            list-style: none;
            padding: 0;
            margin: 0;
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease, padding 0.3s ease;
            background: rgba(255, 255, 255, 0.1);
        }

        .submenu li a {
            display: flex;
            align-items: center;
            padding: 10px 20px 10px 50px;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            font-size: 0.9rem;
            transition: all 0.2s;
        }

        .submenu li a:hover {
            color: white;
            background: rgba(255, 255, 255, 0.15);
        }

        .submenu.expanded {
            max-height: 300px;
            padding: 8px 0;
        }

        .toggle-icon {
            margin-left: auto;
            font-size: 0.8rem;
            transition: transform 0.3s ease;
        }

        .collapsible.expanded .toggle-icon {
            transform: rotate(180deg);
        }

        /* 头像上传模态框样式 */
        .avatar-upload-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px 0;
        }

        .avatar-preview {
            width: 180px;
            height: 180px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid var(--primary-color);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            margin-bottom: 25px;
            transition: all 0.3s ease;
        }

        .avatar-preview:hover {
            transform: scale(1.02);
        }

        .avatar-upload-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 12px 24px;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color));
            color: white;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 500;
            box-shadow: 0 4px 8px rgba(255, 107, 107, 0.3);
            margin-bottom: 15px;
            width: 200px;
        }

        .avatar-upload-btn:hover {
            background: linear-gradient(135deg, #ff5252, #ff5252);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(255, 107, 107, 0.4);
        }

        .avatar-upload-btn:active {
            transform: translateY(0);
        }

        .avatar-upload-info {
            font-size: 12px;
            color: var(--gray);
            text-align: center;
            margin-top: 10px;
            max-width: 250px;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .deposit-options,
            .photo-options {
                flex-direction: column;
                gap: 15px;
            }

            .preview-item {
                width: 120px;
                height: 120px;
            }

            .content-area {
                padding: 20px;
            }

            .form-container {
                padding: 20px;
            }

            .form-group {
                flex: 1 0 100%;
            }

            .photo-upload-btn {
                width: 100%;
            }

            /* 移动端头像上传样式 */
            .avatar-preview {
                width: 140px;
                height: 140px;
            }
            .avatar-upload-btn {
                width: 180px;
                padding: 10px 20px;
            }
        }
    </style>
</head>
<body>
<div class="dashboard-container">
    <!-- 侧边栏 -->
    <div class="sidebar">
        <div class="sidebar-header">
            <div class="logo">
                <i class="fas fa-camera-retro"></i>
                <span>浮光艺约</span>
            </div>
        </div>
        <div class="sidebar-nav">
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/merchant/toMerchantMain" class="nav-link">
                    <i class="fas fa-home"></i>
                    <span>商户中心</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="#" class="nav-link collapsible expanded" data-target="package-submenu">
                    <i class="fas fa-edit"></i>
                    <span>套餐管理</span>
                    <i class="fas fa-chevron-down ms-auto toggle-icon"></i>
                </a>
                <ul id="package-submenu" class="submenu expanded">
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/merchant/toAddPackeage">
                            <i class="fas fa-plus-circle me-2"></i> 套餐创建
                        </a>
                    </li>
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/merchant/toUpdatePackage">
                            <i class="fas fa-edit me-2"></i> 套餐上下架与编辑
                        </a>
                    </li>
                </ul>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/appointment/showMerchantAappointment" class="nav-link">
                    <i class="fas fa-calendar-check"></i>
                    <span>预约管理</span>
                </a>
            </div>

            <div class="nav-item">
                <a href="#" class="nav-link collapsible" data-target="photo-submenu">
                    <i class="fas fa-cloud-upload-alt"></i>
                    <span>选片与后期</span>
                    <i class="fas fa-chevron-down ms-auto toggle-icon"></i>
                </a>
                <ul id="photo-submenu" class="submenu">
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/photos/toUploadOriginalPhotos">
                            <i class="fas fa-cloud-upload-alt me-2"></i> 原片上传
                        </a>
                    </li>
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/photos/download">
                            <i class="fas fa-check-double me-2"></i> 选片处理
                        </a>
                    </li>
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/messages/chatList">
                            <i class="fas fa-comments me-2"></i> 后期需求
                        </a>
                    </li>
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/photos/toMerchantFinalPhotos">
                            <i class="fas fa-file-export me-2"></i> 成片交付
                        </a>
                    </li>
                </ul>
            </div>

            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/merchant/toMerchantCreditManagement" class="nav-link">
                    <i class="fas fa-coins"></i>
                    <span>积分管理</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/merchant/toMerchantSetting" class="nav-link">
                    <i class="fas fa-cog"></i>
                    <span>店铺设置</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/merchant/logout" class="nav-link">
                    <i class="fas fa-sign-out-alt"></i>
                    <span>退出登录</span>
                </a>
            </div>
        </div>
    </div>

    <!-- 主内容区域 -->
    <div class="main-content">
        <!-- 顶部栏 -->
        <div class="topbar">
            <div class="page-title">
                <h1>添加摄影套餐</h1>
                <p>创建新的摄影服务套餐</p>
            </div>
            <div class="user-info">
                <div class="user-details">
                    <span class="user-name">${sessionScope.m.merchantName_zjp}</span>
                    <span class="user-role">商户账号</span>
                </div>
                <div class="credit-badge">
                    积分: ${m.credit_zjp}
                </div>
                <img src="${empty sessionScope.m.avatarUrl_zjp ? '/img/photo119.jpg' : sessionScope.m.avatarUrl_zjp}"
                     alt="商家头像"
                     class="user-avatar"
                     id="userAvatar"
                     data-bs-toggle="modal"
                     data-bs-target="#avatarUploadModal">
            </div>
        </div>

        <!-- 内容区域 -->
        <div class="content-area">
            <div class="form-container">
                <form id="packageForm" method="post" enctype="multipart/form-data">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="packageName_zjp">套餐名称：</label>
                            <input type="text" id="packageName_zjp" name="packageName_zjp" required>
                        </div>

                        <div class="form-group">
                            <label for="price_zjp">套餐价格：</label>
                            <input type="number" id="price_zjp" name="price_zjp" min="0" step="0.01" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="depositAmount_zjp">扣押积分：</label>
                            <input type="number" id="depositAmount_zjp" name="depositAmount_zjp" min="0" step="1"
                                   value="100">
                        </div>

                        <div class="form-group">
                            <label for="shootingDuration_zjp">拍摄时长（分钟）：</label>
                            <input type="number" id="shootingDuration_zjp" name="shootingDuration_zjp" min="0" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="styleId_zjp">拍摄风格：</label>
                            <select id="styleId_zjp" name="styleId_zjp" required>
                                <option value="">--请选择风格--</option>
                                <c:forEach items="${styleList}" var="style">
                                    <option value="${style.styleId_zjp}">${style.styleName_zjp}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="scene_zjp">拍摄场景：</label>
                            <select id="scene_zjp" name="scene_zjp" required>
                                <option value="">--请选择场景--</option>
                                <option value="室内">室内</option>
                                <option value="室外">室外</option>
                                <option value="室内加室外">室内加室外</option>
                            </select>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="personCount_zjp">适用人数：</label>
                            <input type="number" id="personCount_zjp" name="personCount_zjp" min="1" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="originalcount_zjp">原片数量：</label>
                            <input type="number" id="originalcount_zjp" name="originalcount_zjp" min="0" required>
                        </div>

                        <div class="form-group">
                            <label for="retouched_zjp">精修数量：</label>
                            <input type="number" id="retouched_zjp" name="retouched_zjp" min="0" required>
                        </div>
                    </div>

                    <!-- 新增的超额费用设置 -->
                    <div class="form-group full-width extra-fee-container">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="extraFee_zjp">超额原片费用（元/张）：</label>
                                <input type="number"
                                       id="extraFee_zjp"
                                       name="extraFee_zjp"
                                       min="0"
                                       step="0.01"
                                       value="0">
                            </div>

                            <div class="form-group">
                                <label for="extraRetouched_zjp">超额精修费用（元/张）：</label>
                                <input type="number"
                                       id="extraRetouched_zjp"
                                       name="extraRetouched_zjp"
                                       min="0"
                                       step="0.01"
                                       value="0">
                            </div>
                        </div>
                        <!-- 说明文字 -->
                        <div class="extra-fee-info">
                            当客户选择的照片数量超过套餐包含数量时，每张额外原片或精修照片的费用。
                        </div>
                    </div>

                    <div class="form-group full-width">
                        <label for="containsContent_zjp">套餐包含内容：</label>
                        <textarea id="containsContent_zjp" name="containsContent_zjp" rows="4" required></textarea>
                    </div>

                    <div class="form-group full-width">
                        <label>样片展示（可多选，不超过10MB/张）：</label>
                        <div class="file-input-container">
                            <button type="button" class="file-input-button">选择图片</button>
                            <input type="file" id="sampleImages_zjp" name="sampleImages_zjp" multiple accept="image/*" required>
                        </div>
                        <p class="error">${message}</p>
                        <div class="preview-container" id="imagePreview"></div>
                    </div>

                    <div class="form-group full-width">
                        <button type="submit" class="btn-submit">添加套餐</button>
                        <button type="button" class="btn-return" onclick="window.location.href='${pageContext.request.contextPath}/package/toMerchantMain'">
                            返回
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- 图片放大查看模态框 -->
<div id="imageModal" class="modal">
    <span class="close">&times;</span>
    <img class="modal-content" id="modalImage">
</div>

<!-- 成功模态框 -->
<div id="successModal" class="success-modal">
    <div class="success-modal-content">
        <h3>添加成功!</h3>
        <p>套餐已成功添加至系统</p>
        <button id="confirmBtn">确认</button>
    </div>
</div>

<!-- 失败模态框 -->
<div id="errorModal" class="error-modal">
    <div class="error-modal-content">
        <h3>添加失败!</h3>
        <p id="errorMessage">添加失败，请重试</p>
        <button id="errorConfirmBtn">确认</button>
    </div>
</div>

<!-- 头像上传模态框 -->
<div class="modal fade" id="avatarUploadModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">更改头像</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="avatar-upload-container">
                    <img id="avatarPreview" src="${empty sessionScope.m.avatarUrl_zjp ? '/img/photo119.jpg' : sessionScope.m.avatarUrl_zjp}" alt="头像预览" class="avatar-preview">

                    <label for="avatarInput" class="avatar-upload-btn">
                        <i class="fas fa-upload me-2"></i>选择图片
                    </label>
                    <input type="file" id="avatarInput" accept="image/*" style="display: none;">

                    <div class="avatar-upload-info">
                        支持 JPG、PNG 格式，文件大小不超过 2MB
                    </div>

                    <div class="progress d-none" id="avatarUploadProgress" style="height: 10px; margin-top: 15px; width: 100%;">
                        <div class="progress-bar" role="progressbar" style="width: 0%; background-color: var(--primary-color);"></div>
                    </div>

                    <div class="upload-status" id="avatarUploadStatus"></div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal" style="background: var(--gray); border: none; padding: 8px 16px; border-radius: 6px;">取消</button>
                <button type="button" class="btn btn-primary" id="uploadAvatarBtn" style="background: var(--primary-color); border: none; padding: 8px 16px; border-radius: 6px;">上传头像</button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 存储已选择的文件
    let selectedFiles = [];

    document.getElementById('sampleImages_zjp').addEventListener('change', function(e) {
        const previewContainer = document.getElementById('imagePreview');

        if (this.files && this.files.length > 0) {
            // 将新选择的文件添加到已选择文件数组
            Array.from(this.files).forEach(file => {
                if (!selectedFiles.some(f => f.name === file.name && f.size === file.size && f.lastModified === file.lastModified)) {
                    selectedFiles.push(file);
                }
            });

            // 清空文件输入，以便可以再次选择相同的文件
            this.value = '';

            // 更新预览
            updatePreview(previewContainer);

            // 更新文件输入
            updateFileInput();
        }
    });

    function updatePreview(container) {
        container.innerHTML = '';

        selectedFiles.forEach((file, index) => {
            if (file.type.match('image.*')) {
                const reader = new FileReader();

                reader.onload = function(e) {
                    const previewItem = document.createElement('div');
                    previewItem.className = 'preview-item';

                    const img = document.createElement('img');
                    img.className = 'preview-image';
                    img.src = e.target.result;
                    img.onclick = function() {
                        openModal(e.target.result);
                    };

                    const removeBtn = document.createElement('button');
                    removeBtn.className = 'remove-btn';
                    removeBtn.innerHTML = '×';
                    removeBtn.onclick = function(e) {
                        e.stopPropagation(); // 阻止事件冒泡
                        selectedFiles.splice(index, 1);
                        updatePreview(container);
                        updateFileInput();
                    };

                    previewItem.appendChild(img);
                    previewItem.appendChild(removeBtn);
                    container.appendChild(previewItem);
                }

                reader.readAsDataURL(file);
            }
        });
    }

    function updateFileInput() {
        const input = document.getElementById('sampleImages_zjp');
        const dataTransfer = new DataTransfer();

        selectedFiles.forEach(file => {
            dataTransfer.items.add(file);
        });

        input.files = dataTransfer.files;
    }

    // 图片放大查看功能
    const modal = document.getElementById('imageModal');
    const modalImg = document.getElementById('modalImage');
    const span = document.getElementsByClassName('close')[0];

    function openModal(imgSrc) {
        modal.style.display = "block";
        modalImg.src = imgSrc;
    }

    span.onclick = function() {
        modal.style.display = "none";
    }

    window.onclick = function(event) {
        if (event.target == modal) {
            modal.style.display = "none";
        }
    }

    // 表单提交处理
    document.getElementById('packageForm').addEventListener('submit', function(e) {
        e.preventDefault();

        const formData = new FormData(this);

        fetch('${pageContext.request.contextPath}/package/addPackage', {
            method: 'POST',
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    // 显示成功模态框
                    document.getElementById('successModal').style.display = 'block';
                } else {
                    // 显示失败模态框
                    document.getElementById('errorMessage').textContent = data.message;
                    document.getElementById('errorModal').style.display = 'block';
                }
            })
            .catch(error => {
                console.error('Error:', error);
                document.getElementById('errorMessage').textContent = '系统错误，请联系管理员';
                document.getElementById('errorModal').style.display = 'block';
            });
    });

    // 成功模态框确认按钮
    document.getElementById('confirmBtn').addEventListener('click', function() {
        document.getElementById('successModal').style.display = 'none';
        resetForm();
    });

    // 失败模态框确认按钮
    document.getElementById('errorConfirmBtn').addEventListener('click', function() {
        document.getElementById('errorModal').style.display = 'none';
    });

    // 侧边栏折叠
    const collapsibles = document.querySelectorAll('.collapsible');
    collapsibles.forEach(item => {
        item.addEventListener('click', function (e) {
            e.preventDefault();
            const targetId = this.getAttribute('data-target');
            const target = document.getElementById(targetId);
            if (target.classList.contains('expanded')) {
                target.classList.remove('expanded');
                this.classList.remove('expanded');
            } else {
                target.classList.add('expanded');
                this.classList.add('expanded');
            }
        });
    });

    // 重置表单函数
    function resetForm() {
        document.getElementById('packageForm').reset();
        document.getElementById('imagePreview').innerHTML = '';
        selectedFiles = [];
        updateFileInput();
    }

    // 头像上传功能
    const avatarInput = document.getElementById('avatarInput');
    const avatarPreview = document.getElementById('avatarPreview');
    const uploadBtn = document.getElementById('uploadAvatarBtn');
    const avatarUploadStatus = document.getElementById('avatarUploadStatus');
    const avatarUploadProgress = document.getElementById('avatarUploadProgress');

    // 点击头像预览
    avatarInput.addEventListener('change', function(e) {
        const file = e.target.files[0];
        if (file) {
            if (file.size > 2 * 1024 * 1024) {
                avatarUploadStatus.textContent = '图片大小不能超过2MB';
                avatarUploadStatus.className = 'upload-status error';
                return;
            }

            if (!file.type.startsWith('image/')) {
                avatarUploadStatus.textContent = '请选择图片文件';
                avatarUploadStatus.className = 'upload-status error';
                return;
            }

            const reader = new FileReader();
            reader.onload = function(e) {
                avatarPreview.src = e.target.result;
                avatarUploadStatus.textContent = '图片已选择，点击上传按钮进行上传';
                avatarUploadStatus.className = 'upload-status info';
            };
            reader.readAsDataURL(file);
        }
    });

    // 上传头像
    uploadBtn.addEventListener('click', function() {
        const file = avatarInput.files[0];
        if (!file) {
            avatarUploadStatus.textContent = '请先选择图片';
            avatarUploadStatus.className = 'upload-status error';
            return;
        }

        const formData = new FormData();
        formData.append('avatar', file);

        avatarUploadProgress.classList.remove('d-none');
        avatarUploadStatus.textContent = '上传中...';
        avatarUploadStatus.className = 'upload-status info';

        const xhr = new XMLHttpRequest();

        // 上传进度
        xhr.upload.addEventListener('progress', function(e) {
            if (e.lengthComputable) {
                const percentComplete = (e.loaded / e.total) * 100;
                avatarUploadProgress.querySelector('.progress-bar').style.width = percentComplete + '%';
            }
        });

        // 上传完成
        xhr.addEventListener('load', function() {
            if (xhr.status === 200) {
                const response = JSON.parse(xhr.responseText);
                if (response.success) {
                    avatarUploadStatus.textContent = response.message;
                    avatarUploadStatus.className = 'upload-status success';

                    // 更新页面上的头像
                    document.getElementById('userAvatar').src = response.avatarUrl;

                    // 3秒后关闭模态框
                    setTimeout(function() {
                        const modal = bootstrap.Modal.getInstance(document.getElementById('avatarUploadModal'));
                        modal.hide();
                    }, 2000);
                } else {
                    avatarUploadStatus.textContent = response.message;
                    avatarUploadStatus.className = 'upload-status error';
                }
            } else {
                avatarUploadStatus.textContent = '上传失败，请重试';
                avatarUploadStatus.className = 'upload-status error';
            }

            avatarUploadProgress.classList.add('d-none');
        });

        // 上传错误
        xhr.addEventListener('error', function() {
            avatarUploadStatus.textContent = '上传出错，请重试';
            avatarUploadStatus.className = 'upload-status error';
            avatarUploadProgress.classList.add('d-none');
        });

        xhr.open('POST', '${pageContext.request.contextPath}/merchant/uploadAvatar');
        xhr.send(formData);
    });
</script>
</body>
</html>