<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html>
<head>
    <title>原片上传</title>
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
            height: 100vh;
            overflow: hidden;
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
            overflow: hidden;
        }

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

        .content-area {
            flex: 1;
            overflow-y: auto;
            padding: 30px;
            -webkit-overflow-scrolling: touch;
        }

        /* 原片上传页面样式 */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            padding: 30px;
        }

        h1 {
            color: var(--primary-color);
            text-align: center;
            margin-bottom: 30px;
            font-size: 2.5em;
        }

        .appointment-card {
            background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
        }

        .appointment-card:hover {
            transform: translateY(-5px);
        }

        .appointment-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            border-bottom: 2px dashed #fff;
            padding-bottom: 10px;
        }

        .appointment-id {
            font-weight: bold;
            font-size: 1.2em;
            color: #fff;
        }

        .appointment-time {
            color: #fff;
            font-size: 1.1em;
        }

        .appointment-details {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
            color: #fff;
        }

        .detail-item strong {
            display: block;
            margin-bottom: 5px;
            color: #fff;
        }

        .upload-section {
            margin-top: 20px;
            padding: 15px;
            background-color: rgba(255, 255, 255, 0.3);
            border-radius: 5px;
        }

        .upload-btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }

        .upload-btn:hover {
            background-color: #45a049;
        }

        .view-btn {
            background-color: #2196F3;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
            min-width: 140px;
            text-align: center;
        }

        .view-btn:hover {
            background-color: #0b7dda;
        }

        .file-input {
            margin: 10px 0;
        }

        .photo-preview {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 15px;
        }

        .photo-thumbnail {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 5px;
            border: 2px solid #fff;
            cursor: pointer;
            transition: transform 0.2s;
        }

        .photo-thumbnail:hover {
            transform: scale(1.05);
        }

        .no-appointments {
            text-align: center;
            padding: 50px;
            color: #666;
            font-size: 1.2em;
        }

        .status-badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-weight: bold;
            background-color: #ffcc00;
            color: #333;
        }

        .photo-count {
            color: #fff;
            font-weight: bold;
            margin-top: 10px;
        }

        .photo-actions {
            display: flex;
            align-items: center;
            margin-top: 10px;
            gap: 15px;
            flex-wrap: wrap;
        }

        .message {
            padding: 10px;
            margin: 10px 0;
            border-radius: 4px;
            text-align: center;
        }

        .success {
            background-color: #dff0d8;
            color: #3c763d;
        }

        .error {
            background-color: #f2dede;
            color: #a94442;
        }

        /* 统一按钮样式 */
        .custom-file-upload {
            display: inline-block;
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
            min-width: 140px;
            text-align: center;
            text-decoration: none;
        }

        .custom-file-upload:hover {
            background-color: #45a049;
        }

        /* 照片查看模态框样式 */
        .modal {
            display: none;
            position: fixed;
            z-index: 1060;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.9);
        }

        .modal-content {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            height: 100%;
            padding: 40px 20px;
            overflow-y: auto;
        }

        .modal-image {
            max-width: 90%;
            max-height: 50vh;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.5);
            margin-bottom: 20px;
        }

        .close-btn {
            position: absolute;
            top: 20px;
            right: 30px;
            color: white;
            font-size: 40px;
            font-weight: bold;
            cursor: pointer;
            z-index: 1060;
            text-shadow: 0 2px 5px rgba(0, 0, 0, 0.5);
        }

        .close-btn:hover {
            color: #ccc;
        }

        .photo-gallery {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
            justify-items: center;
            width: 100%;
            max-width: 1000px;
            margin-top: 20px;
        }

        .gallery-thumbnail {
            width: 140px;
            height: 140px;
            object-fit: cover;
            border-radius: 8px;
            border: 3px solid transparent;
            cursor: pointer;
            transition: all 0.2s;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);
        }

        .gallery-thumbnail:hover {
            border-color: #2196F3;
            transform: scale(1.05);
            box-shadow: 0 4px 10px rgba(33, 150, 243, 0.4);
        }

        .photo-counter {
            color: white;
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 15px;
            text-align: center;
        }

        /* 成功弹窗样式 */
        .success-popup {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background-color: #4CAF50;
            color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            z-index: 1060;
            text-align: center;
            width: 400px;
            max-width: 90%;
        }

        .success-popup h3 {
            margin-top: 0;
            font-size: 24px;
        }

        .success-popup p {
            margin-bottom: 20px;
            font-size: 16px;
        }

        .success-popup button {
            background-color: white;
            color: #4CAF50;
            border: none;
            padding: 8px 16px;
            margin-top: 10px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }

        .success-popup button:hover {
            background-color: #f1f1f1;
        }

        .uploaded-photos {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            justify-content: center;
            margin-top: 10px;
        }

        .uploaded-photo {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        .upload-instructions {
            color: #fff;
            margin-bottom: 10px;
            font-size: 14px;
        }

        .no-photos-message {
            color: #fff;
            font-weight: bold;
            margin: 10px 0;
        }

        /* 折叠菜单样式 */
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

        .upload-status {
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
            min-height: 20px;
        }

        .upload-status.success {
            color: #28a745;
        }

        .upload-status.error {
            color: #dc3545;
        }

        .upload-status.info {
            color: #17a2b8;
        }

        .avatar-upload-info {
            font-size: 12px;
            color: var(--gray);
            text-align: center;
            margin-top: 10px;
            max-width: 250px;
        }

        /* 搜索和过滤栏样式 */
        .filter-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding: 15px 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            flex-wrap: wrap;
            gap: 15px;
        }

        .search-box {
            position: relative;
            flex: 1;
            min-width: 250px;
        }

        .search-box i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
        }

        .search-box .form-control {
            padding-left: 40px;
            border-radius: 20px;
            border: 1px solid var(--border);
        }

        .filter-options {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 8px 16px;
            border: none;
            border-radius: 20px;
            background-color: var(--gray-light);
            color: var(--gray);
            cursor: pointer;
            transition: all 0.3s;
            font-size: 14px;
        }

        .filter-btn.active {
            background-color: var(--primary-color);
            color: white;
        }

        .filter-btn:hover:not(.active) {
            background-color: var(--border);
        }

        .results-count {
            color: var(--gray);
            font-size: 14px;
        }

        /* 照片预览删除样式 */
        .photo-preview-item {
            position: relative;
            display: inline-block;
            margin: 5px;
        }

        .photo-preview-item img {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 5px;
            border: 2px solid #fff;
            cursor: pointer;
            transition: transform 0.2s;
        }

        .photo-preview-item img:hover {
            transform: scale(1.05);
        }

        .delete-btn {
            position: absolute;
            top: -8px;
            right: -8px;
            width: 24px;
            height: 24px;
            background-color: #ff4757;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            font-size: 12px;
            border: 2px solid white;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
            transition: all 0.2s;
        }

        .delete-btn:hover {
            background-color: #ff2e43;
            transform: scale(1.1);
        }

        /* 响应式设计 */
        @media (max-width: 992px) {
            .dashboard-container {
                flex-direction: column;
            }
            .sidebar {
                width: 100%;
                height: auto;
            }
            .sidebar-nav {
                display: flex;
                overflow-x: auto;
                padding: 10px 0;
            }
            .nav-item {
                flex-shrink: 0;
                margin-bottom: 0;
            }
            .nav-link {
                border-left: none;
                border-bottom: 3px solid transparent;
                padding: 10px 15px;
            }
            .nav-link:hover, .nav-link.active {
                border-left-color: transparent;
                border-bottom-color: var(--success);
            }
        }

        @media (max-width: 768px) {
            .topbar {
                padding: 15px 20px;
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            .user-info {
                width: 100%;
                justify-content: space-between;
            }
            .content-area {
                padding: 20px;
            }
            .appointment-details {
                grid-template-columns: 1fr;
            }
            .section-title::after {
                display: none;
            }
            .filter-bar {
                flex-direction: column;
                align-items: stretch;
            }
            .filter-options {
                justify-content: center;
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
                <a href="${pageContext.request.contextPath}/merchant/toMerchantMain" class="nav-link" data-section="dashboard">
                    <i class="fas fa-home"></i>
                    <span>商户中心</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="#" class="nav-link collapsible" data-target="package-submenu">
                    <i class="fas fa-edit"></i>
                    <span>套餐管理</span>
                    <i class="fas fa-chevron-down ms-auto toggle-icon"></i>
                </a>
                <ul id="package-submenu" class="submenu">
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
                        <a class="submenu-link active" href="${pageContext.request.contextPath}/messages/chatList">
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
                <h1>原片上传</h1>
                <p>为预约订单上传拍摄原片</p>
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
                     data-bs-target="#profileModal">
            </div>
        </div>

        <!-- 内容区域 -->
        <div class="content-area">
            <div class="container">
                <!-- 搜索和过滤栏 -->
                <div class="filter-bar">
                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <input type="text" class="form-control" placeholder="搜索订单编号、用户姓名或套餐..." id="searchInput">
                    </div>

                    <div class="filter-options">
                        <button class="filter-btn active" data-filter="all">全部</button>
                        <button class="filter-btn" data-filter="待完成">待完成</button>
                        <button class="filter-btn" data-filter="已完成">已完成</button>
                        <button class="filter-btn" data-filter="待选片">待选片</button>
                        <button class="filter-btn" data-filter="已选片">已选片</button>
                    </div>

                    <div class="results-count">
                        共 <span id="totalCount">${fn:length(appointments)}</span> 个预约
                    </div>
                </div>

                <c:if test="${not empty errorMessage}">
                    <div class="message error">${errorMessage}</div>
                </c:if>

                <c:choose>
                    <c:when test="${not empty appointments}">
                        <c:forEach items="${appointments}" var="appointment">
                            <div class="appointment-card" id="appointment-${appointment.appointmentId_zjp}"
                                 data-appointment-id="${appointment.appointmentId_zjp}"
                                 data-appointment-status="${appointment.status_zjp}"
                                 data-photo-status="<c:forEach items="${originalPhotos}" var="photo"><c:if test="${photo.appointmentId_zjp == appointment.appointmentId_zjp}">${photo.status_zjp}</c:if></c:forEach>"
                                 data-user-name="<c:forEach items="${users}" var="user"><c:if test="${user.userId_zjp == appointment.userId_zjp}">${user.userName_zjp}</c:if></c:forEach>"
                                 data-package-name="<c:forEach items="${packages}" var="pkg"><c:if test="${pkg.packageId_zjp == appointment.packageId_zjp}">${pkg.packageName_zjp}</c:if></c:forEach>">
                                <div class="appointment-header">
                                    <div class="appointment-id">订单编号: ${appointment.appointmentId_zjp}</div>
                                    <div class="appointment-time">预约时间: ${appointment.appointmentTime_zjp}</div>
                                    <div class="status-badge">
                                        <c:set var="photoStatus" value="未上传"/>
                                        <c:forEach items="${originalPhotos}" var="photo">
                                            <c:if test="${photo.appointmentId_zjp == appointment.appointmentId_zjp}">
                                                <c:set var="photoStatus" value="${photo.status_zjp}"/>
                                            </c:if>
                                        </c:forEach>
                                            ${photoStatus}
                                    </div>
                                </div>

                                <div class="appointment-details">
                                    <div class="detail-item">
                                        <strong>用户信息</strong>
                                        <c:forEach items="${users}" var="user">
                                            <c:if test="${user.userId_zjp == appointment.userId_zjp}">
                                                ${user.userName_zjp} (${user.phone_zjp})
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                    <div class="detail-item">
                                        <strong>套餐信息</strong>
                                        <c:forEach items="${packages}" var="pkg">
                                            <c:if test="${pkg.packageId_zjp == appointment.packageId_zjp}">
                                                ${pkg.packageName_zjp}
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                    <div class="detail-item">
                                        <strong>拍摄信息</strong>
                                            ${appointment.scene_zjp} - ${appointment.address_zjp}
                                    </div>
                                    <div class="detail-item">
                                        <strong>特殊需求</strong>
                                            ${empty appointment.specialRequests_zjp ? '无' : appointment.specialRequests_zjp}
                                    </div>
                                    <div class="detail-item">
                                        <strong>支付状态</strong>
                                            ${appointment.paymentStatus_zjp} (扣押积分: ¥${appointment.depositAmount_zjp})
                                    </div>
                                    <div class="detail-item">
                                        <strong>总金额</strong>
                                        ¥${appointment.totalAmount_zjp}
                                    </div>
                                </div>

                                <div class="upload-section">
                                    <c:set var="hasPhotos" value="false" />
                                    <c:set var="appointmentPhotos" value="" />
                                    <c:set var="photoCount" value="0" />

                                    <!-- 查找当前预约的照片 -->
                                    <c:forEach items="${originalPhotos}" var="photo">
                                        <c:if test="${photo.appointmentId_zjp == appointment.appointmentId_zjp}">
                                            <c:set var="hasPhotos" value="true" />
                                            <c:set var="appointmentPhotos" value="${photo.fileUrl_zjp}" />
                                            <c:set var="photoCount" value="${fn:length(fn:split(photo.fileUrl_zjp, ','))}" />
                                        </c:if>
                                    </c:forEach>

                                    <c:choose>
                                        <c:when test="${hasPhotos}">
                                            <div class="photo-actions">
                                                <!-- 查看照片按钮 -->
                                                <button onclick="viewPhotos(${appointment.appointmentId_zjp}, '${appointmentPhotos}')" class="view-btn">
                                                    查看已上传照片 (${photoCount}张)
                                                </button>

                                                <!-- 判断是否为"已选片"，如果是，则不显示"继续上传" -->
                                                <c:set var="canUpload" value="true" />
                                                <c:forEach items="${originalPhotos}" var="photo">
                                                    <c:if test="${photo.appointmentId_zjp == appointment.appointmentId_zjp}">
                                                        <c:if test="${photo.status_zjp == '已选片'}">
                                                            <c:set var="canUpload" value="false" />
                                                        </c:if>
                                                    </c:if>
                                                </c:forEach>

                                                <c:if test="${canUpload}">
                                                    <form id="continue-upload-form-${appointment.appointmentId_zjp}"
                                                          action="continueUploadOriginalPhotos"
                                                          method="post"
                                                          enctype="multipart/form-data"
                                                          onsubmit="return validateFileCount(this, ${appointment.appointmentId_zjp})">
                                                        <input type="hidden" name="appointmentId" value="${appointment.appointmentId_zjp}">
                                                        <input type="hidden" name="merchantId" value="${appointment.merchantId_zjp}">
                                                        <input type="hidden" name="userId" value="${appointment.userId_zjp}">
                                                        <input type="hidden" name="existingPhotos" value="${appointmentPhotos}">

                                                        <label for="continue-photos-${appointment.appointmentId_zjp}" class="custom-file-upload">
                                                            继续上传
                                                        </label>
                                                        <input type="file" id="continue-photos-${appointment.appointmentId_zjp}"
                                                               name="photos" multiple accept="image/*" class="file-input"
                                                               style="display: none;"
                                                               onchange="handleFileSelect(this, ${appointment.appointmentId_zjp}, 'continue')">

                                                        <button type="submit" class="upload-btn" style="display: none;"
                                                                id="continue-submit-${appointment.appointmentId_zjp}">上传</button>
                                                        <span id="continue-file-count-${appointment.appointmentId_zjp}"
                                                              style="color:#fff; margin-left:10px;"></span>
                                                    </form>
                                                </c:if>

                                                <!-- 可选：提示用户"已选片，不可再上传" -->
                                                <c:if test="${not canUpload}">
                            <span class="upload-disabled-msg" style="color: #ccc; font-size: 14px; margin-left: 10px;">
                                已选片，不可继续上传
                            </span>
                                                </c:if>
                                            </div>

                                            <div class="photo-preview" id="continue-preview-${appointment.appointmentId_zjp}"></div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="no-photos-message">尚未上传任何原片，请上传拍摄原片</div>
                                            <div class="upload-instructions">请选择要上传的照片（支持多选，JPG/PNG格式）</div>

                                            <form id="upload-form-${appointment.appointmentId_zjp}"
                                                  action="continueUploadOriginalPhotos"
                                                  method="post"
                                                  enctype="multipart/form-data"
                                                  onsubmit="return validateFileCount(this, ${appointment.appointmentId_zjp})">
                                                <input type="hidden" name="appointmentId" value="${appointment.appointmentId_zjp}">
                                                <input type="hidden" name="merchantId" value="${appointment.merchantId_zjp}">
                                                <input type="hidden" name="existingPhotos" value="${appointmentPhotos}">
                                                <input type="hidden" name="userId" value="${appointment.userId_zjp}">
                                                <label for="photos-${appointment.appointmentId_zjp}" class="custom-file-upload">
                                                    选择照片
                                                </label>
                                                <input type="file" id="photos-${appointment.appointmentId_zjp}"
                                                       name="photos" multiple accept="image/*" class="file-input"
                                                       style="display: none;"
                                                       onchange="handleFileSelect(this, ${appointment.appointmentId_zjp})">

                                                <button type="submit" class="upload-btn" style="display: none;"
                                                        id="submit-${appointment.appointmentId_zjp}">上传照片</button>
                                                <span id="file-count-${appointment.appointmentId_zjp}"
                                                      style="color:#fff; margin-left:10px;"></span>
                                            </form>

                                            <div class="photo-preview" id="preview-${appointment.appointmentId_zjp}"></div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="no-appointments">
                            <p>当前没有待完成的预约订单</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<!-- 照片查看模态框 -->
<div id="photo-modal" class="modal">
    <span class="close-btn" onclick="closeModal()">&times;</span>
    <div class="modal-content">
        <img id="modal-image" class="modal-image" src="" alt="照片预览">
        <div class="photo-counter" id="photo-counter"></div>
        <div class="photo-gallery" id="photo-gallery"></div>
    </div>
</div>

<!-- 成功上传弹窗 -->
<div id="success-popup" class="success-popup">
    <h3>上传成功!</h3>
    <p id="success-message"></p>
    <div class="uploaded-photos" id="uploaded-photos-container"></div>
    <button onclick="closeSuccessPopup()">确定</button>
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

                    <div class="progress d-none" id="uploadProgress" style="height: 10px; margin-top: 15px; width: 100%;">
                        <div class="progress-bar" role="progressbar" style="width: 0%; background-color: var(--primary-color);"></div>
                    </div>

                    <div class="upload-status" id="uploadStatus"></div>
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
    document.addEventListener('DOMContentLoaded', function() {
        // 折叠菜单逻辑
        const collapsibleLinks = document.querySelectorAll('.collapsible');
        collapsibleLinks.forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                const targetId = this.getAttribute('data-target');
                const submenu = document.getElementById(targetId);
                const isExpanded = this.classList.contains('expanded');

                // 收起所有其他菜单
                collapsibleLinks.forEach(other => {
                    if (other !== this) {
                        other.classList.remove('expanded');
                        const otherSub = document.getElementById(other.getAttribute('data-target'));
                        if (otherSub) otherSub.classList.remove('expanded');
                    }
                });

                // 切换当前菜单
                if (isExpanded) {
                    this.classList.remove('expanded');
                    submenu.classList.remove('expanded');
                } else {
                    this.classList.add('expanded');
                    submenu.classList.add('expanded');
                }
            });
        });

        // 头像上传功能
        const avatarInput = document.getElementById('avatarInput');
        const avatarPreview = document.getElementById('avatarPreview');
        const uploadBtn = document.getElementById('uploadAvatarBtn');
        const uploadStatus = document.getElementById('uploadStatus');
        const uploadProgress = document.getElementById('uploadProgress');

        // 点击头像预览
        avatarInput.addEventListener('change', function(e) {
            const file = e.target.files[0];
            if (file) {
                if (file.size > 2 * 1024 * 1024) {
                    uploadStatus.textContent = '图片大小不能超过2MB';
                    uploadStatus.className = 'upload-status error';
                    return;
                }

                if (!file.type.startsWith('image/')) {
                    uploadStatus.textContent = '请选择图片文件';
                    uploadStatus.className = 'upload-status error';
                    return;
                }

                const reader = new FileReader();
                reader.onload = function(e) {
                    avatarPreview.src = e.target.result;
                    uploadStatus.textContent = '图片已选择，点击上传按钮进行上传';
                    uploadStatus.className = 'upload-status info';
                };
                reader.readAsDataURL(file);
            }
        });

        // 上传头像
        uploadBtn.addEventListener('click', function() {
            const file = avatarInput.files[0];
            if (!file) {
                uploadStatus.textContent = '请先选择图片';
                uploadStatus.className = 'upload-status error';
                return;
            }

            const formData = new FormData();
            formData.append('avatar', file);

            uploadProgress.classList.remove('d-none');
            uploadStatus.textContent = '上传中...';
            uploadStatus.className = 'upload-status info';

            const xhr = new XMLHttpRequest();

            // 上传进度
            xhr.upload.addEventListener('progress', function(e) {
                if (e.lengthComputable) {
                    const percentComplete = (e.loaded / e.total) * 100;
                    uploadProgress.querySelector('.progress-bar').style.width = percentComplete + '%';
                }
            });

            // 上传完成
            xhr.addEventListener('load', function() {
                if (xhr.status === 200) {
                    const response = JSON.parse(xhr.responseText);
                    if (response.success) {
                        uploadStatus.textContent = response.message;
                        uploadStatus.className = 'upload-status success';

                        // 更新页面上的头像
                        document.getElementById('userAvatar').src = response.avatarUrl;

                        // 3秒后关闭模态框
                        setTimeout(function() {
                            const modal = bootstrap.Modal.getInstance(document.getElementById('avatarUploadModal'));
                            modal.hide();
                        }, 2000);
                    } else {
                        uploadStatus.textContent = response.message;
                        uploadStatus.className = 'upload-status error';
                    }
                } else {
                    uploadStatus.textContent = '上传失败，请重试';
                    uploadStatus.className = 'upload-status error';
                }

                uploadProgress.classList.add('d-none');
            });

            // 上传错误
            xhr.addEventListener('error', function() {
                uploadStatus.textContent = '上传出错，请重试';
                uploadStatus.className = 'upload-status error';
                uploadProgress.classList.add('d-none');
            });

            xhr.open('POST', '${pageContext.request.contextPath}/merchant/uploadAvatar');
            xhr.send(formData);
        });

        // 搜索和过滤功能
        const searchInput = document.getElementById('searchInput');
        const filterButtons = document.querySelectorAll('.filter-btn');
        const appointmentCards = document.querySelectorAll('.appointment-card');

        // 初始化计数
        updateVisibleCount();

        // 搜索功能
        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();

            appointmentCards.forEach(card => {
                const appointmentId = card.dataset.appointmentId.toLowerCase();
                const userName = card.dataset.userName.toLowerCase();
                const packageName = card.dataset.packageName.toLowerCase();

                const matchesSearch = appointmentId.includes(searchTerm) ||
                    userName.includes(searchTerm) ||
                    packageName.includes(searchTerm);

                // 如果当前项已经通过状态过滤隐藏，不要显示它
                const currentFilter = document.querySelector('.filter-btn.active')?.dataset.filter;
                const statusMatch = currentFilter === 'all' ||
                    card.dataset.appointmentStatus === currentFilter ||
                    card.dataset.photoStatus === currentFilter;

                card.style.display = (matchesSearch && statusMatch) ? '' : 'none';
            });

            updateVisibleCount();
        });

        // 过滤按钮功能
        filterButtons.forEach(button => {
            button.addEventListener('click', function() {
                const filter = this.dataset.filter;

                // 更新按钮激活状态
                filterButtons.forEach(btn => btn.classList.remove('active'));
                this.classList.add('active');

                // 应用过滤
                appointmentCards.forEach(card => {
                    if (filter === 'all') {
                        card.style.display = '';
                    } else {
                        const appointmentStatus = card.dataset.appointmentStatus;
                        const photoStatus = card.dataset.photoStatus;

                        // 显示匹配预约状态或照片状态的卡片
                        card.style.display = (appointmentStatus === filter || photoStatus === filter) ? '' : 'none';
                    }
                });

                // 如果搜索框有内容，需要同时应用搜索过滤
                const searchTerm = searchInput.value.toLowerCase();
                if (searchTerm) {
                    appointmentCards.forEach(card => {
                        if (card.style.display !== 'none') {
                            const appointmentId = card.dataset.appointmentId.toLowerCase();
                            const userName = card.dataset.userName.toLowerCase();
                            const packageName = card.dataset.packageName.toLowerCase();

                            const matchesSearch = appointmentId.includes(searchTerm) ||
                                userName.includes(searchTerm) ||
                                packageName.includes(searchTerm);
                            card.style.display = matchesSearch ? '' : 'none';
                        }
                    });
                }

                updateVisibleCount();
            });
        });

        function updateVisibleCount() {
            const visibleItems = document.querySelectorAll('.appointment-card:not([style*="display: none"])').length;
            document.getElementById('totalCount').textContent = visibleItems;
        }
    });

    // 原片上传相关函数
    function handleFileSelect(input, appointmentId, type) {
        const prefix = type === 'continue' ? 'continue-' : '';
        updateFileCount(input, appointmentId, prefix);
        previewFiles(input, appointmentId, prefix);

        const submitBtn = document.getElementById(prefix + 'submit-' + appointmentId);
        if (input.files && input.files.length > 0) {
            submitBtn.style.display = 'inline-block';
        } else {
            submitBtn.style.display = 'none';
        }
    }

    function updateFileCount(input, appointmentId, prefix) {
        const countSpan = document.getElementById(prefix + 'file-count-' + appointmentId);
        if (input.files) {
            countSpan.textContent = '已选择 ' + input.files.length + ' 张照片';
        }
    }

    function previewFiles(input, appointmentId, prefix) {
        const previewContainer = document.getElementById(prefix + 'preview-' + appointmentId);
        previewContainer.innerHTML = '';

        if (input.files) {
            Array.from(input.files).forEach((file, index) => {
                if (file.type.match('image.*')) {
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        const previewItem = document.createElement('div');
                        previewItem.className = 'photo-preview-item';

                        const img = document.createElement('img');
                        img.src = e.target.result;
                        img.className = 'photo-thumbnail';
                        img.onclick = function() {
                            viewSinglePhoto(e.target.result);
                        };

                        const deleteBtn = document.createElement('div');
                        deleteBtn.className = 'delete-btn';
                        deleteBtn.innerHTML = '<i class="fas fa-times"></i>';
                        deleteBtn.onclick = function() {
                            removeFileFromInput(input, index);
                            previewItem.remove();
                            updateFileCount(input, appointmentId, prefix);

                            const submitBtn = document.getElementById(prefix + 'submit-' + appointmentId);
                            if (input.files.length === 0) {
                                submitBtn.style.display = 'none';
                            }
                        };

                        previewItem.appendChild(img);
                        previewItem.appendChild(deleteBtn);
                        previewContainer.appendChild(previewItem);
                    };
                    reader.readAsDataURL(file);
                }
            });
        }
    }

    function removeFileFromInput(input, index) {
        const dt = new DataTransfer();
        const files = Array.from(input.files);

        files.forEach((file, i) => {
            if (i !== index) {
                dt.items.add(file);
            }
        });

        input.files = dt.files;
    }

    function viewSinglePhoto(src) {
        const modal = document.getElementById('photo-modal');
        const modalImage = document.getElementById('modal-image');
        const gallery = document.getElementById('photo-gallery');
        const counter = document.getElementById('photo-counter');

        modalImage.src = src;
        gallery.innerHTML = '';
        counter.textContent = '单张照片预览';

        modal.style.display = 'block';
    }

    // 查看已上传照片（改进布局）
    function viewPhotos(appointmentId, photoUrls) {
        const modal = document.getElementById('photo-modal');
        const gallery = document.getElementById('photo-gallery');
        const modalImage = document.getElementById('modal-image');
        const counter = document.getElementById('photo-counter');

        gallery.innerHTML = '';

        const photos = photoUrls.split(',');
        const photoCount = photos.length;

        // 显示照片总数
        counter.textContent = `共 ${photoCount} 张照片`;

        // 生成缩略图网格
        photos.forEach((photoUrl, index) => {
            const img = document.createElement('img');
            img.src = '/' + photoUrl.trim();
            img.className = 'gallery-thumbnail';
            img.alt = `照片 ${index + 1}`;
            img.onclick = function() {
                modalImage.src = this.src;
            };
            gallery.appendChild(img);
        });

        // 显示第一张
        modalImage.src = '/' + photos[0].trim();
        modal.style.display = 'block';
    }

    function closeModal() {
        document.getElementById('photo-modal').style.display = 'none';
    }

    window.onclick = function(event) {
        const modal = document.getElementById('photo-modal');
        if (event.target == modal) {
            modal.style.display = 'none';
        }
    }

    function showSuccessPopup(message, files) {
        const popup = document.getElementById('success-popup');
        const messageElement = document.getElementById('success-message');
        const photosContainer = document.getElementById('uploaded-photos-container');

        messageElement.textContent = message;
        photosContainer.innerHTML = '';

        if (files && files.length > 0) {
            Array.from(files).forEach(file => {
                if (file.type.match('image.*')) {
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        const img = document.createElement('img');
                        img.src = e.target.result;
                        img.className = 'uploaded-photo';
                        photosContainer.appendChild(img);
                    };
                    reader.readAsDataURL(file);
                }
            });
        }

        popup.style.display = 'block';
    }

    function closeSuccessPopup() {
        document.getElementById('success-popup').style.display = 'none';

        const forms = document.querySelectorAll('form[id^="upload-form-"], form[id^="continue-upload-form-"]');
        forms.forEach(form => {
            const fileInput = form.querySelector('input[type="file"]');
            if (fileInput) fileInput.value = '';

            const countSpan = form.querySelector('span[id$="file-count"]');
            if (countSpan) countSpan.textContent = '';

            const submitBtn = form.querySelector('button[type="submit"]');
            if (submitBtn) submitBtn.style.display = 'none';
        });

        const previewContainers = document.querySelectorAll('div[id^="preview-"], div[id^="continue-preview-"]');
        previewContainers.forEach(container => container.innerHTML = '');
    }

    function validateFileCount(form, appointmentId) {
        const fileInput = form.querySelector('input[type="file"]');
        if (!fileInput.files || fileInput.files.length === 0) {
            alert('请至少选择一张照片上传');
            return false;
        }

        const validTypes = ['image/jpeg', 'image/png', 'image/jpg'];
        for (let i = 0; i < fileInput.files.length; i++) {
            if (!validTypes.includes(fileInput.files[i].type)) {
                alert('只支持上传JPG/PNG格式的图片');
                return false;
            }
        }

        return true;
    }

    window.onload = function() {
        const successMessage = "${message}";
        if (successMessage && successMessage.trim() !== "") {
            const form = document.querySelector('form[action="uploadOriginalPhotos"], form[action="continueUploadOriginalPhotos"]');
            if (form) {
                const fileInput = form.querySelector('input[type="file"]');
                if (fileInput && fileInput.files && fileInput.files.length > 0) {
                    showSuccessPopup(successMessage, fileInput.files);
                } else {
                    showSuccessPopup(successMessage);
                }
            } else {
                showSuccessPopup(successMessage);
            }
        }
    }
</script>
</body>
</html>