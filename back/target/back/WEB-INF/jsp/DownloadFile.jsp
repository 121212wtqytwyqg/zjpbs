<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>选片处理</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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

        /* 搜索和过滤栏样式 */
        .filter-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            margin-bottom: 2rem;
            padding: 20px;
            background: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            border: 1px solid var(--border);
        }

        .search-box {
            position: relative;
            flex: 1;
            max-width: 400px;
        }

        .search-box i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
            z-index: 1;
        }

        .search-box .form-control {
            padding-left: 45px;
            border-radius: 10px;
            border: 1px solid var(--border);
            height: 45px;
            font-size: 0.9rem;
            transition: all 0.3s ease;
        }

        .search-box .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.1);
        }

        .filter-options {
            display: flex;
            gap: 12px;
            align-items: center;
        }

        .filter-btn {
            padding: 10px 20px;
            border: 2px solid var(--border);
            border-radius: 25px;
            background: white;
            color: var(--dark-color);
            font-size: 0.9rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            white-space: nowrap;
        }

        .filter-btn:hover {
            border-color: var(--primary-color);
            color: var(--primary-color);
            transform: translateY(-2px);
        }

        .filter-btn.active {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            color: white;
            border-color: var(--primary-color);
            box-shadow: 0 4px 12px rgba(255, 107, 107, 0.3);
        }

        .results-count {
            color: var(--gray);
            font-size: 0.9rem;
            font-weight: 500;
            white-space: nowrap;
            padding: 8px 16px;
            background: var(--gray-light);
            border-radius: 20px;
        }

        /* 照片下载管理页面特定样式 */
        .photo-gallery {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 1.5rem;
            padding: 1.5rem 0;
        }

        .appointment-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: flex;
            flex-direction: column;
        }

        .appointment-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--card-shadow-hover);
        }

        .card-header {
            padding: 1rem;
            background: linear-gradient(to right, #f8f9fa, #e9ecef);
            border-bottom: 1px solid rgba(0,0,0,0.1);
        }

        .user-avatar-small {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            margin-right: 10px;
            border: 2px solid var(--secondary-color);
        }

        .status-container {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 12px;
        }

        .status-badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
            color: white;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .status-completed {
            background-color: #34C759;
        }
        .status-confirmed {
            background-color: #007AFF;
        }
        .status-pending {
            background-color: #FF9500;
        }
        .status-cancelled {
            background-color: #FF3B30;
        }

        .card-body {
            padding: 1rem;
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .photo-thumbnail {
            width: 100%;
            height: 120px;
            object-fit: cover;
            border-radius: 6px;
            margin-bottom: 8px;
            transition: transform 0.3s ease;
            cursor: pointer;
        }

        .photo-thumbnail:hover {
            transform: scale(1.03);
        }

        .photo-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
            gap: 8px;
            margin: 12px 0;
        }

        .content-box {
            background-color: var(--light);
            border-left: 4px solid var(--secondary-color);
            padding: 0.8rem;
            border-radius: 0 8px 8px 0;
            margin: 0.8rem 0;
            font-size: 0.9rem;
        }

        .action-btn {
            width: 100%;
            margin-top: 12px;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.2s ease;
            background: linear-gradient(to right, var(--primary-color), var(--primary-light));
            color: white;
            border: none;
            padding: 0.6rem;
        }

        .action-btn:hover {
            background: linear-gradient(to right, #e04c4c, var(--primary-color));
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            color: white;
        }

        .no-selection {
            text-align: center;
            padding: 2rem;
            color: #8E8E93;
            background-color: #f8f9fa;
            border-radius: 8px;
            margin: 1rem 0;
        }

        .empty-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: #D1D1D6;
        }

        .info-label {
            font-weight: 600;
            color: #555;
            font-size: 0.9rem;
        }

        .photo-meta {
            font-size: 0.85rem;
            color: #6c757d;
            margin-bottom: 0.5rem;
        }

        .section-title {
            position: relative;
            padding-left: 1rem;
            margin-bottom: 1.5rem;
            font-weight: 700;
            color: var(--primary-color);
        }

        .section-title:before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            height: 24px;
            width: 5px;
            background-color: var(--accent-color);
            border-radius: 10px;
        }

        .toast-container {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 1100;
        }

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
            .filter-bar {
                flex-direction: column;
                align-items: stretch;
                gap: 15px;
            }
            .search-box {
                max-width: 100%;
            }
            .filter-options {
                justify-content: center;
                flex-wrap: wrap;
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
            .photo-gallery {
                grid-template-columns: 1fr;
            }
            .section-title::after {
                display: none;
            }
            .filter-bar {
                padding: 15px;
            }
            .filter-btn {
                padding: 8px 16px;
                font-size: 0.85rem;
            }
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .appointment-card {
            animation: fadeIn 0.5s ease-out forwards;
            opacity: 0;
        }

        /* 头像上传模态框样式 - 新增 */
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
                        <a class="submenu-link active" href="${pageContext.request.contextPath}/photos/download">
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
                <h1>选片处理</h1>
                <p>管理您的客户照片和选片内容</p>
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
            <h3 class="section-title">客户预约与选片信息</h3>

            <!-- 搜索和过滤栏 -->
            <div class="filter-bar">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" class="form-control" placeholder="搜索客户姓名或电话..." id="searchInput">
                </div>

                <div class="filter-options">
                    <button class="filter-btn active" data-filter="待完成">待完成</button>
                    <button class="filter-btn" data-filter="已完成">已完成</button>
                    <button class="filter-btn" data-filter="all">全部</button>
                </div>

                <div class="results-count">
                    共 <span id="totalCount">${fn:length(appointments)}</span> 个预约
                </div>
            </div>

            <c:if test="${empty appointments}">
                <div class="alert alert-info text-center">
                    <i class="fas fa-info-circle me-2"></i>当前没有客户的预约信息
                </div>
            </c:if>

            <c:if test="${not empty appointments}">
                <div class="photo-gallery">
                    <c:forEach items="${appointments}" var="appointment" varStatus="status">
                        <div class="appointment-card" style="animation-delay: ${status.index * 0.1}s">
                            <div class="card-header">
                                <div class="d-flex align-items-center">
                                    <c:forEach items="${u}" var="user">
                                        <c:if test="${user.userId_zjp eq appointment.userId_zjp}">
                                            <img src="${empty user.avatarUrl_zjp ?'/img/photo53.jpg':user.avatarUrl_zjp}" alt="用户头像" class="user-avatar-small">
                                            <div>
                                                <h6 class="mb-0">${user.userName_zjp}</h6>
                                                <small class="text-muted">${user.phone_zjp}</small>
                                            </div>
                                        </c:if>
                                    </c:forEach>
                                </div>
                            </div>

                            <div class="card-body">
                                <div class="status-container">
                                    <span class="status-badge
                                        <c:choose>
                                            <c:when test="${appointment.status_zjp eq '已完成'}">status-completed</c:when>
                                            <c:when test="${appointment.status_zjp eq '已确认'}">status-confirmed</c:when>
                                            <c:when test="${appointment.status_zjp eq '待完成'}">status-pending</c:when>
                                            <c:when test="${appointment.status_zjp eq '已取消'}">status-cancelled</c:when>
                                            <c:otherwise>status-pending</c:otherwise>
                                        </c:choose>">
                                            ${appointment.status_zjp}
                                    </span>
                                </div>

                                <div class="photo-meta">
                                    <span class="info-label">预约ID：</span>
                                    <span>${appointment.appointmentId_zjp}</span>
                                    <span class="info-label">预约时间：</span>
                                    <span>${appointment.appointmentTime_zjp}</span>
                                </div>

                                <c:forEach items="${packageList}" var="pkg">
                                    <c:if test="${pkg.packageId_zjp == appointment.packageId_zjp}">
                                        <div class="package-info mt-3 p-2 bg-light rounded">
                                            <h6 class="mb-1"><i class="fas fa-box me-2"></i>套餐：<strong>${pkg.packageName_zjp}</strong></h6>
                                            <c:if test="${not empty pkg.containsContent_zjp}">
                                                <p class="mt-2 mb-0"><small><strong>包含内容：</strong>${pkg.containsContent_zjp}</small></p>
                                            </c:if>
                                        </div>
                                    </c:if>
                                </c:forEach>

                                <c:set var="selection" value="${selectionResults[appointment.appointmentId_zjp]}" />

                                <c:choose>
                                    <c:when test="${not empty selection}">
                                        <c:if test="${not empty selection.content_zjp}">
                                            <div class="content-box">
                                                <p class="mb-0"><strong>客户备注:</strong> ${selection.content_zjp}</p>
                                            </div>
                                        </c:if>

                                        <form action="${pageContext.request.contextPath}/photos/downloadSelection" method="post">
                                            <input type="hidden" name="appointmentId" value="${appointment.appointmentId_zjp}">
                                            <input type="hidden" name="userId" value="${appointment.userId_zjp}">
                                            <button type="submit" class="action-btn">
                                                <i class="fas fa-download me-2"></i>下载选片内容
                                            </button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="no-selection">
                                            <div class="empty-icon">
                                                <i class="fas fa-clipboard-list"></i>
                                            </div>
                                            <h6 class="mb-2">尚未选片</h6>
                                            <p class="text-muted mb-0">该客户尚未进行选片</p>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:if>
        </div>
    </div>
</div>

<!-- 头像上传模态框 - 已修改 -->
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

        // 头像上传功能 - 已修改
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
        const filterButtons = document.querySelectorAll('.filter-btn');
        const appointmentCards = document.querySelectorAll('.appointment-card');

        // 默认显示待完成状态
        function setDefaultFilter() {
            appointmentCards.forEach(card => {
                const statusElement = card.querySelector('.status-badge');
                const status = statusElement ? statusElement.textContent.trim() : '';
                card.style.display = status === '待完成' ? '' : 'none';
            });
            updateVisibleCount();
        }

        // 初始化时设置默认筛选
        setDefaultFilter();

        function updateVisibleCount() {
            const visibleItems = document.querySelectorAll('.appointment-card:not([style*="display: none"])').length;
            document.getElementById('totalCount').textContent = visibleItems;
        }

        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();
            const currentFilter = document.querySelector('.filter-btn.active')?.dataset.filter;

            appointmentCards.forEach(card => {
                const userName = card.querySelector('h6')?.textContent.toLowerCase() || '';
                const userPhone = card.querySelector('small')?.textContent.toLowerCase() || '';
                const statusElement = card.querySelector('.status-badge');
                const status = statusElement ? statusElement.textContent.trim() : '';

                const matchesSearch = userName.includes(searchTerm) || userPhone.includes(searchTerm);
                const matchesFilter = currentFilter === 'all' || status === currentFilter;

                card.style.display = (matchesSearch && matchesFilter) ? '' : 'none';
            });
            updateVisibleCount();
        });

        filterButtons.forEach(button => {
            button.addEventListener('click', function() {
                const filter = this.dataset.filter;
                filterButtons.forEach(btn => btn.classList.remove('active'));
                this.classList.add('active');

                appointmentCards.forEach(card => {
                    const statusElement = card.querySelector('.status-badge');
                    const status = statusElement ? statusElement.textContent.trim() : '';

                    if (filter === 'all') {
                        card.style.display = '';
                    } else {
                        card.style.display = status === filter ? '' : 'none';
                    }
                });

                const searchTerm = searchInput.value.toLowerCase();
                if (searchTerm) {
                    appointmentCards.forEach(card => {
                        if (card.style.display !== 'none') {
                            const userName = card.querySelector('h6')?.textContent.toLowerCase() || '';
                            const userPhone = card.querySelector('small')?.textContent.toLowerCase() || '';
                            const matchesSearch = userName.includes(searchTerm) || userPhone.includes(searchTerm);
                            card.style.display = matchesSearch ? '' : 'none';
                        }
                    });
                }

                updateVisibleCount();
            });
        });
    });
</script>
</body>
</html>