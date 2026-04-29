<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>成片交付</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* 保留所有原有CSS样式 */
        :root {
            --primary-color: #FF6B6B;
            --secondary-color: #4ECDC4;
            --accent-color: #FFE66D;
            --dark-color: #292F36;
            --light-color: #F7FFF7;

            /* 保留部分原有变量，但映射到新色系 */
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

        /* 成片提交管理页面样式 */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding: 20px;
            background: linear-gradient(120deg, var(--primary), var(--secondary));
            border-radius: 12px;
            color: white;
            box-shadow: var(--card-shadow);
        }

        .header h1 {
            font-size: 28px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .header h1 i {
            font-size: 32px;
        }

        .merchant-info {
            background: rgba(255, 255, 255, 0.2);
            padding: 12px 20px;
            border-radius: 8px;
            font-weight: 500;
            backdrop-filter: blur(10px);
        }

        .tabs {
            display: flex;
            margin: 30px 0;
            background: white;
            border-radius: 12px;
            padding: 5px;
            box-shadow: var(--card-shadow);
        }

        .tab {
            flex: 1;
            padding: 15px;
            text-align: center;
            cursor: pointer;
            font-weight: 600;
            color: var(--gray);
            transition: all 0.3s ease;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .tab.active {
            color: var(--primary);
            background: rgba(67, 97, 238, 0.1);
        }

        .tab:hover:not(.active) {
            background: rgba(67, 97, 238, 0.05);
        }

        /* 搜索栏样式 */
        .filter-bar {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
            align-items: center;
            flex-wrap: wrap;
        }

        .search-box {
            position: relative;
            flex: 1;
            min-width: 300px;
        }

        .search-box .fas {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
            z-index: 10;
        }

        #searchInput {
            width: 100%;
            padding: 12px 20px 12px 45px;
            border: 2px solid var(--gray-light);
            border-radius: 10px;
            font-size: 14px;
            transition: all 0.3s ease;
            background-color: white;
        }

        #searchInput:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.1);
            outline: none;
        }

        .appointment-list {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(500px, 1fr));
            gap: 20px;
        }

        .appointment-item {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: var(--card-shadow);
            transition: all 0.3s ease;
            border-left: 5px solid var(--primary);
        }

        .appointment-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(67, 97, 238, 0.2);
        }

        .appointment-info h3 {
            color: var(--primary);
            margin-bottom: 12px;
            font-size: 18px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .appointment-info p {
            margin: 8px 0;
            color: var(--dark);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .appointment-info i {
            color: var(--primary);
            width: 20px;
        }

        .appointment-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid rgba(0,0,0,0.1);
        }

        .status {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-pending {
            background-color: #ffeaa7;
            color: #d35400;
        }

        .status-completed {
            background-color: #a8e6cf;
            color: #27ae60;
        }

        .action-btn {
            padding: 10px 18px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .upload-btn {
            background: linear-gradient(45deg, var(--primary), var(--secondary));
            color: white;
        }

        .upload-btn:hover {
            background: linear-gradient(45deg, var(--secondary), var(--primary));
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.4);
        }

        .view-btn {
            background: linear-gradient(45deg, var(--success), #2a9d8f);
            color: white;
        }

        .view-btn:hover {
            background: linear-gradient(45deg, #2a9d8f, var(--success));
            box-shadow: 0 5px 15px rgba(76, 201, 240, 0.4);
        }

        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
            z-index: 1060;
            justify-content: center;
            align-items: center;
            backdrop-filter: blur(5px);
        }

        .modal-content {
            background-color: #fff;
            padding: 30px;
            border-radius: 16px;
            width: 500px;
            max-width: 90%;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            animation: modalFadeIn 0.3s ease;
        }

        @keyframes modalFadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }

        .modal-header h2 {
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .close-btn {
            font-size: 24px;
            cursor: pointer;
            color: var(--gray);
            transition: all 0.3s ease;
        }

        .close-btn:hover {
            color: var(--warning);
            transform: rotate(90deg);
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: var(--dark);
        }

        .form-group input[type="file"] {
            width: 100%;
            padding: 12px;
            border: 2px dashed #ccc;
            border-radius: 8px;
            background-color: #f9f9f9;
            transition: all 0.3s ease;
        }

        .form-group input[type="file"]:hover {
            border-color: var(--primary);
            background-color: #f0f7ff;
        }

        .submit-btn {
            background: linear-gradient(45deg, var(--primary), var(--secondary));
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            width: 100%;
            font-weight: bold;
            font-size: 16px;
            transition: all 0.3s ease;
        }

        .submit-btn:hover {
            background: linear-gradient(45deg, var(--secondary), var(--primary));
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.4);
        }

        .no-data {
            text-align: center;
            padding: 50px 20px;
            color: var(--gray);
            grid-column: 1 / -1;
            background: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
        }

        .no-data i {
            font-size: 60px;
            margin-bottom: 20px;
            color: #dce1e8;
        }

        .no-data h3 {
            font-size: 22px;
            margin-bottom: 10px;
            color: var(--dark);
        }

        /* 居中通知样式 */
        .center-notification {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            padding: 20px 30px;
            border-radius: 12px;
            color: white;
            font-weight: 600;
            z-index: 2000;
            display: flex;
            align-items: center;
            gap: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            opacity: 0;
            transition: opacity 0.5s ease;
            max-width: 80%;
            text-align: center;
        }

        .center-notification.show {
            opacity: 1;
        }

        .center-notification.success {
            background: linear-gradient(45deg, #2ecc71, #27ae60);
        }

        .center-notification.error {
            background: linear-gradient(45deg, #e74c3c, #c0392b);
        }

        .file-requirements {
            background-color: #f8f9fa;
            border-left: 4px solid var(--primary);
            padding: 10px 15px;
            margin: 15px 0;
            border-radius: 4px;
            font-size: 14px;
        }

        .file-requirements h4 {
            margin-bottom: 8px;
            color: var(--primary);
        }

        .file-requirements ul {
            padding-left: 20px;
            margin: 0;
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

        /* 搜索结果计数样式 */
        .results-count {
            font-size: 14px;
            color: var(--gray);
            font-weight: 500;
            white-space: nowrap;
            background: white;
            padding: 8px 15px;
            border-radius: 8px;
            box-shadow: var(--card-shadow);
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .appointment-list {
                grid-template-columns: 1fr;
            }

            .header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }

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

            /* 搜索栏响应式 */
            .filter-bar {
                flex-direction: column;
                align-items: stretch;
            }

            .search-box {
                min-width: 100%;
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
                        <a class="submenu-link" href="${pageContext.request.contextPath}/messages/chatList">
                            <i class="fas fa-comments me-2"></i> 后期需求
                        </a>
                    </li>
                    <li>
                        <a class="submenu-link active" href="${pageContext.request.contextPath}/photos/toMerchantFinalPhotos">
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
                <h1>成片提交管理</h1>
                <p>上传和管理客户成片</p>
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
            <div class="tabs">
                <div class="tab active" data-status="pending">
                    <i class="fas fa-clock"></i> 待完成
                </div>
                <div class="tab" data-status="completed">
                    <i class="fas fa-check-circle"></i> 已完成
                </div>
            </div>

            <!-- 搜索和过滤栏 -->
            <div class="filter-bar">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" class="form-control" placeholder="搜索预约ID、客户姓名、手机号或地址..." id="searchInput">
                </div>
            </div>

            <div class="appointment-list" id="appointmentList">
                <!-- 待完成预约列表 -->
                <c:set var="hasPending" value="false" />
                <c:forEach items="${appointments}" var="appointment">
                    <c:if test="${appointment.status_zjp == '待完成'}">
                        <c:set var="hasPending" value="true" />
                        <div class="appointment-item" data-status="pending">
                            <div class="appointment-info">
                                <h3><i class="fas fa-calendar-check"></i> 预约ID: ${appointment.appointmentId_zjp}</h3>
                                <p><i class="fas fa-user"></i> 客户:
                                    <c:forEach items="${u}" var="user">
                                        <c:if test="${user.userId_zjp == appointment.userId_zjp}">
                                            ${user.userName_zjp} (${user.phone_zjp})
                                        </c:if>
                                    </c:forEach>
                                </p>
                                <p><i class="fas fa-box-open"></i> 套餐:
                                    <c:forEach items="${packages}" var="pkg">
                                        <c:if test="${pkg.packageId_zjp == appointment.packageId_zjp}">
                                            ${pkg.packageName_zjp}
                                        </c:if>
                                    </c:forEach>
                                </p>
                                <p><i class="fas fa-clock"></i> 预约时间: ${appointment.appointmentTime_zjp}</p>
                                <p><i class="fas fa-map-marker-alt"></i> 地址: ${appointment.address_zjp}</p>
                                <!-- 添加实际应付金额显示 -->
                                <p>
                                    <i class="fas fa-money-bill-wave"></i> 实际应付金额:
                                    <c:forEach items="${packages}" var="pkg">
                                        <c:if test="${pkg.packageId_zjp == appointment.packageId_zjp}">
                                            <c:forEach items="${selectPhotos}" var="selection">
                                                <c:if test="${selection.appointmentId_zjp == appointment.appointmentId_zjp}">
                                                    ￥${pkg.price_zjp + selection.extraFee_zjp}
                                                    <small style="color: var(--gray); font-size: 0.8rem;">
                                                        (套餐: ￥${pkg.price_zjp} + 额外费用: ￥${selection.extraFee_zjp})
                                                    </small>
                                                </c:if>
                                            </c:forEach>
                                        </c:if>
                                    </c:forEach>
                                </p>
                            </div>
                            <div class="appointment-actions">
                                <span class="status status-pending">${appointment.status_zjp}</span>
                                <button class="action-btn upload-btn"
                                        onclick="openUploadModal(${appointment.appointmentId_zjp}, ${appointment.userId_zjp})">
                                    <i class="fas fa-upload"></i> 上传成片
                                </button>
                            </div>
                        </div>
                    </c:if>
                </c:forEach>

                <c:if test="${not hasPending}">
                    <div class="no-data" data-status="pending">
                        <i class="fas fa-clock"></i>
                        <h3>当前没有待处理的预约</h3>
                        <p>所有预约已完成或暂无新预约</p>
                    </div>
                </c:if>

                <!-- 已完成预约列表 -->
                <c:set var="hasCompleted" value="false" />
                <c:forEach items="${appointments}" var="appointment">
                    <c:if test="${appointment.status_zjp == '已完成'}">
                        <c:set var="hasCompleted" value="true" />
                        <div class="appointment-item" data-status="completed" style="display: none;">
                            <div class="appointment-info">
                                <h3><i class="fas fa-calendar-check"></i> 预约ID: ${appointment.appointmentId_zjp}</h3>
                                <p><i class="fas fa-user"></i> 客户:
                                    <c:forEach items="${u}" var="user">
                                        <c:if test="${user.userId_zjp == appointment.userId_zjp}">
                                            ${user.userName_zjp} (${user.phone_zjp})
                                        </c:if>
                                    </c:forEach>
                                </p>
                                <p><i class="fas fa-box-open"></i> 套餐:
                                    <c:forEach items="${packages}" var="pkg">
                                        <c:if test="${pkg.packageId_zjp == appointment.packageId_zjp}">
                                            ${pkg.packageName_zjp}
                                        </c:if>
                                    </c:forEach>
                                </p>
                                <p><i class="fas fa-clock"></i> 预约时间: ${appointment.appointmentTime_zjp}</p>
                                <p><i class="fas fa-map-marker-alt"></i> 地址: ${appointment.address_zjp}</p>
                                <!-- 添加实际应付金额显示 -->
                                <p>
                                    <i class="fas fa-money-bill-wave"></i> 实际应付金额:
                                    <c:forEach items="${packages}" var="pkg">
                                        <c:if test="${pkg.packageId_zjp == appointment.packageId_zjp}">
                                            <c:forEach items="${selectPhotos}" var="selection">
                                                <c:if test="${selection.appointmentId_zjp == appointment.appointmentId_zjp}">
                                                    ￥${pkg.price_zjp + selection.extraFee_zjp}
                                                    <small style="color: var(--gray); font-size: 0.8rem;">
                                                        (套餐: ￥${pkg.price_zjp} + 额外费用: ￥${selection.extraFee_zjp})
                                                    </small>
                                                </c:if>
                                            </c:forEach>
                                        </c:if>
                                    </c:forEach>
                                </p>
                            </div>
                            <div class="appointment-actions">
                                <span class="status status-completed">${appointment.status_zjp}</span>

                                <!-- 成片下载按钮 -->
                                <c:set var="finalPhoto" value="${finalPhotosMap[appointment.appointmentId_zjp]}" />
                                <c:if test="${not empty finalPhoto}">
                                    <a href="${pageContext.request.contextPath}/photos/downloadFinalPhoto?fileUrl=${finalPhoto.fileUrl_zjp}&id=${finalPhoto.finalPhotoId_zjp}"
                                       class="action-btn view-btn" target="_blank">
                                        <i class="fas fa-download"></i> 下载成片
                                    </a>
                                </c:if>
                                <c:if test="${empty finalPhoto}">
                    <span class="action-btn view-btn" style="background: #ccc; cursor: not-allowed;">
                        <i class="fas fa-exclamation-circle"></i> 无成片
                    </span>
                                </c:if>
                            </div>
                        </div>
                    </c:if>
                </c:forEach>

                <c:if test="${not hasCompleted}">
                    <div class="no-data" data-status="completed" style="display: none;">
                        <i class="fas fa-check-circle"></i>
                        <h3>当前没有已完成的预约</h3>
                        <p>尚未完成任何预约</p>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</div>
</div>

<!-- 上传成片模态框 -->
<div class="modal" id="uploadModal">
    <div class="modal-content">
        <div class="modal-header">
            <h2><i class="fas fa-cloud-upload-alt"></i> 上传成片</h2>
            <span class="close-btn" onclick="closeModal('uploadModal')">&times;</span>
        </div>
        <form id="uploadForm" action="${pageContext.request.contextPath}/photos/uploadFinalPhotos"
              method="post" enctype="multipart/form-data">
            <input type="hidden" name="appointmentId" id="appointmentId">
            <input type="hidden" name="userId" id="userId">
            <input type="hidden" name="merchantId" value="${m.merchantId_zjp}">

            <div class="form-group">
                <label for="finalPhotos"><i class="fas fa-images"></i> 选择成片文件</label>
                <input type="file" id="finalPhotos" name="finalPhotos" multiple required
                       accept="image/*,.zip,.rar,.7z">
                <small style="color: var(--gray); display: block; margin-top: 5px;">
                    支持多选，可一次上传多个文件（支持图片和压缩文件：ZIP, RAR, 7Z）
                </small>
            </div>

            <div class="file-requirements">
                <h4><i class="fas fa-info-circle"></i> 文件要求</h4>
                <ul>
                    <li>支持的图片格式: JPG, PNG, GIF, BMP</li>
                    <li>支持的压缩格式: ZIP, RAR, 7Z</li>
                    <li>单个文件大小不超过 50MB</li>
                    <li>压缩包内文件总数不超过 100 个</li>
                </ul>
            </div>

            <button type="submit" class="submit-btn">
                <i class="fas fa-paper-plane"></i> 提交成片
            </button>
        </form>
    </div>
</div>

<!-- 居中通知区域 -->
<div id="centerNotification" class="center-notification">
    <i class="fas fa-check-circle"></i>
    <span id="center-notification-message"></span>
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
    // 页面加载时初始化显示
    document.addEventListener('DOMContentLoaded', function() {
        // 检查URL参数，显示通知 - 修复了变量名错误
        const urlParams = new URLSearchParams(window.location.search);
        const uploadResult = urlParams.get('upload');

        if (uploadResult === 'success') {
            showCenterNotification('成片上传成功！状态已更新为"已完成"', true);
        } else if (uploadResult === 'error') {
            showCenterNotification('上传失败，请重试', false);
        }

        // 初始化侧边栏子菜单 - 修复了展开逻辑
        const collapsibleLinks = document.querySelectorAll('.collapsible');
        collapsibleLinks.forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                e.stopPropagation(); // 阻止事件冒泡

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

        // 搜索功能
        const searchInput = document.getElementById('searchInput');
        const appointmentItems = document.querySelectorAll('.appointment-item');
        const noDataSections = document.querySelectorAll('.no-data');

        if (searchInput) {
            searchInput.addEventListener('input', function() {
                const searchTerm = this.value.toLowerCase().trim();
                let hasVisibleItems = false;

                // 获取当前激活的标签页
                const activeTab = document.querySelector('.tab.active');
                const activeStatus = activeTab ? activeTab.getAttribute('data-status') : 'pending';

                appointmentItems.forEach(item => {
                    // 只处理当前标签页状态的预约项
                    if (item.getAttribute('data-status') === activeStatus) {
                        const appointmentId = item.querySelector('h3')?.textContent.toLowerCase() || '';
                        const customerInfo = Array.from(item.querySelectorAll('p')).map(p => p.textContent.toLowerCase()).join(' ');

                        const matchesSearch = searchTerm === '' ||
                            appointmentId.includes(searchTerm) ||
                            customerInfo.includes(searchTerm);

                        item.style.display = matchesSearch ? 'block' : 'none';

                        if (matchesSearch) {
                            hasVisibleItems = true;
                        }
                    }
                });

                // 处理无数据提示的显示
                noDataSections.forEach(section => {
                    if (section.getAttribute('data-status') === activeStatus) {
                        // 如果有搜索词但没有匹配项，显示无结果提示
                        if (searchTerm !== '' && !hasVisibleItems) {
                            section.style.display = 'block';
                            section.innerHTML = `
                                <i class="fas fa-search"></i>
                                <h3>未找到匹配的预约</h3>
                                <p>请尝试其他搜索关键词</p>
                            `;
                        } else if (searchTerm === '') {
                            // 如果搜索词为空，恢复原始状态
                            section.style.display = hasVisibleItems ? 'none' : 'block';
                            const originalContent = activeStatus === 'pending' ?
                                '<i class="fas fa-clock"></i><h3>当前没有待处理的预约</h3><p>所有预约已完成或暂无新预约</p>' :
                                '<i class="fas fa-check-circle"></i><h3>当前没有已完成的预约</h3><p>尚未完成任何预约</p>';
                            section.innerHTML = originalContent;
                        } else {
                            section.style.display = 'none';
                        }
                    }
                });

                updateResultsCount();
            });
        }

        function updateResultsCount() {
            const activeTab = document.querySelector('.tab.active');
            const activeStatus = activeTab ? activeTab.getAttribute('data-status') : 'pending';
            const visibleItems = document.querySelectorAll(`.appointment-item[data-status="${activeStatus}"]:not([style*="display: none"])`).length;

            // 如果有搜索结果，显示计数
            const searchTerm = searchInput ? searchInput.value.trim() : '';
            if (searchTerm !== '') {
                let resultsCount = document.querySelector('.results-count');
                if (!resultsCount) {
                    resultsCount = document.createElement('div');
                    resultsCount.className = 'results-count';
                    const filterBar = document.querySelector('.filter-bar');
                    if (filterBar) filterBar.appendChild(resultsCount);
                }
                resultsCount.innerHTML = `找到 <span style="color: var(--primary-color); font-weight: bold;">${visibleItems}</span> 个预约`;
            } else {
                // 清空搜索时移除计数
                const resultsCount = document.querySelector('.results-count');
                if (resultsCount) resultsCount.remove();
            }
        }
    });

    // 切换标签页
    document.querySelectorAll('.tab').forEach(tab => {
        tab.addEventListener('click', function() {
            // 更新标签状态
            document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
            this.classList.add('active');

            const status = this.getAttribute('data-status');

            // 显示/隐藏对应的预约项
            document.querySelectorAll('.appointment-item').forEach(item => {
                if (item.getAttribute('data-status') === status) {
                    item.style.display = 'block';
                } else {
                    item.style.display = 'none';
                }
            });

            // 显示/隐藏对应的无数据提示
            document.querySelectorAll('.no-data').forEach(item => {
                if (item.getAttribute('data-status') === status) {
                    item.style.display = 'block';
                } else {
                    item.style.display = 'none';
                }
            });

            // 更新搜索结果计数
            const searchInput = document.getElementById('searchInput');
            if (searchInput && searchInput.value.trim() !== '') {
                // 触发搜索输入事件以重新筛选当前标签页的内容
                searchInput.dispatchEvent(new Event('input'));
            }
        });
    });

    // 打开上传模态框
    function openUploadModal(appointmentId, userId) {
        document.getElementById('appointmentId').value = appointmentId;
        document.getElementById('userId').value = userId;
        document.getElementById('uploadModal').style.display = 'flex';
        // 重置表单
        document.getElementById('uploadForm').reset();
    }

    // 关闭模态框
    function closeModal(modalId) {
        document.getElementById(modalId).style.display = 'none';
    }


    // 显示居中通知
    function showCenterNotification(message, isSuccess = true) {
        const notification = document.getElementById('centerNotification');
        notification.className = isSuccess ?
            'center-notification success' : 'center-notification error';

        document.getElementById('center-notification-message').textContent = message;
        notification.classList.add('show');

        // 3秒后隐藏通知
        setTimeout(() => {
            notification.classList.remove('show');
        }, 3000);
    }

    // 点击模态框外部关闭
    window.onclick = function(event) {
        if (event.target.classList.contains('modal')) {
            event.target.style.display = 'none';
        }
    };

    // 表单提交处理
    document.getElementById('uploadForm').addEventListener('submit', function(e) {
        e.preventDefault();

        // 文件验证
        const fileInput = document.getElementById('finalPhotos');
        const files = fileInput.files;
        let isValid = true;
        let errorMessage = '';

        if (files.length === 0) {
            isValid = false;
            errorMessage = '请选择要上传的文件';
        }

        // 检查文件大小和类型
        for (let i = 0; i < files.length; i++) {
            const file = files[i];
            const maxSize = 50 * 1024 * 1024; // 50MB

            if (file.size > maxSize) {
                isValid = false;
                errorMessage = `文件 "${file.name}" 超过50MB大小限制`;
                break;
            }

            // 检查文件类型
            const fileExtension = file.name.split('.').pop().toLowerCase();
            const allowedExtensions = ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'zip', 'rar', '7z'];

            if (!allowedExtensions.includes(fileExtension)) {
                isValid = false;
                errorMessage = `不支持的文件类型: ${fileExtension}`;
                break;
            }
        }

        if (!isValid) {
            showCenterNotification(errorMessage, false);
            return;
        }

        const formData = new FormData(this);
        const submitBtn = this.querySelector('.submit-btn');
        const originalBtnText = submitBtn.innerHTML;

        // 显示加载状态
        submitBtn.disabled = true;
        submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> 上传中...';

        fetch(this.action, {
            method: 'POST',
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    showCenterNotification('成片上传成功！页面即将刷新...', true);
                    closeModal('uploadModal');

                    // 2秒后刷新页面
                    setTimeout(() => {
                        window.location.reload();
                    }, 2000);
                } else {
                    showCenterNotification('上传失败：' + data.message, false);
                    submitBtn.disabled = false;
                    submitBtn.innerHTML = originalBtnText;
                }
            })
            .catch(error => {
                console.error('Error:', error);
                showCenterNotification('上传失败，请检查网络或文件', false);
                submitBtn.disabled = false;
                submitBtn.innerHTML = originalBtnText;
            });
    });
</script>
</body>
</html>