<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>店铺设置</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- 在现有的script标签之前添加 -->
    <script src="https://webapi.amap.com/maps?v=2.0&key=8bb817f193230a91c146fa19e5bc0faa"></script>
    <script src="https://webapi.amap.com/ui/1.1/main.js"></script>
    <style>
        :root {
            --primary-color: #FF6B6B;
            --secondary-color: #4ECDC4;
            --accent-color: #FFE66D;
            --dark-color: #292F36;
            --light-color: #F7FFF7;
            --gray: #6c757d;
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
            border-left-color: #4CD97B;
        }

        .nav-link.disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .nav-link.disabled:hover {
            background-color: transparent;
            color: rgba(255, 255, 255, 0.85);
            border-left-color: transparent;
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
            background: linear-gradient(135deg, var(--primary-color), #ff8e8e);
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

        /* 状态提示区域 */
        .status-container {
            margin-bottom: 30px;
        }

        .status-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: var(--card-shadow);
            text-align: center;
            border-left: 5px solid;
        }

        .status-pending {
            border-left-color: #ffc107;
        }

        .status-rejected {
            border-left-color: #dc3545;
        }

        .status-card h2 {
            color: var(--dark-color);
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .status-card p {
            margin-bottom: 10px;
            color: var(--gray);
        }

        .status-card ul {
            text-align: left;
            max-width: 500px;
            margin: 15px auto;
        }

        .status-card li {
            margin-bottom: 8px;
        }

        /* 设置卡片样式 */
        .setting-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: var(--card-shadow);
            margin-bottom: 30px;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .setting-card:hover {
            transform: translateY(-3px);
            box-shadow: var(--card-shadow-hover);
        }

        .setting-card h2 {
            margin-bottom: 25px;
            font-weight: 600;
            color: var(--dark-color);
            display: flex;
            align-items: center;
            gap: 10px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--border);
        }

        .setting-card h3 {
            font-size: 1.2rem;
            font-weight: 600;
            margin-bottom: 20px;
            color: var(--dark-color);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .form-label {
            font-weight: 500;
            margin-bottom: 8px;
            display: block;
        }

        .form-control, .form-select {
            margin-bottom: 20px;
            border-radius: 8px;
            padding: 10px 15px;
            border: 1px solid var(--border);
            transition: all 0.3s;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(255, 107, 107, 0.25);
        }

        .license-preview {
            max-width: 200px;
            margin-top: 10px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            transition: transform 0.3s;
            cursor: pointer;
        }

        .license-preview:hover {
            transform: scale(1.05);
        }

        .btn-primary {
            background: var(--primary-color);
            border: none;
            padding: 10px 24px;
            border-radius: 6px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .btn-primary:hover {
            background: #e55a5a;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .btn-outline-primary {
            border: 1px solid var(--primary-color);
            color: var(--primary-color);
            padding: 10px 24px;
            border-radius: 6px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .btn-outline-primary:hover {
            background: var(--primary-color);
            color: white;
        }

        /* 表单布局优化 */
        .form-row {
            display: flex;
            flex-wrap: wrap;
            margin: 0 -10px;
        }

        .form-group {
            flex: 1 0 300px;
            padding: 0 10px;
            margin-bottom: 20px;
        }

        .form-section {
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--border);
        }

        .form-section:last-child {
            border-bottom: none;
        }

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

        /* 营业执照预览样式 */
        .license-upload-container {
            margin-top: 15px;
        }

        .new-license-preview {
            max-width: 300px;
            margin-top: 10px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            transition: transform 0.3s;
            cursor: pointer;
            display: none;
        }

        .new-license-preview:hover {
            transform: scale(1.05);
        }

        /* 图片模态框样式 */
        .image-modal {
            display: none;
            position: fixed;
            z-index: 2000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.9);
            overflow: auto;
        }

        .modal-image {
            display: block;
            margin: auto;
            max-width: 90%;
            max-height: 90%;
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            border-radius: 8px;
        }

        .close-modal {
            position: absolute;
            top: 20px;
            right: 35px;
            color: #fff;
            font-size: 40px;
            font-weight: bold;
            cursor: pointer;
            z-index: 2001;
        }

        .close-modal:hover {
            color: var(--primary-color);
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
                border-bottom-color: #4CD97B;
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
            .form-group {
                flex: 1 0 100%;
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
        /* 地址选择器样式 */
        .address-group {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        .address-group .form-select {
            flex: 1;
            margin-bottom: 0;
        }

        /* 营业时间样式 */
        .business-hours-container {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .day-range-selector {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .time-range-selector {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .business-hours-container span {
            color: var(--gray);
            font-size: 13px;
            flex-shrink: 0;
        }

        /* 响应式调整 */
        @media (max-width: 768px) {
            .address-group {
                flex-direction: column;
            }

            .day-range-selector,
            .time-range-selector {
                flex-direction: column;
                gap: 5px;
            }

            .day-range-selector span,
            .time-range-selector span {
                margin: 5px 0;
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
                <a href="${pageContext.request.contextPath}/merchant/toMerchantMain" class="nav-link ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}">
                    <i class="fas fa-home"></i>
                    <span>商户中心</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="#" class="nav-link collapsible ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}" data-target="package-submenu">
                    <i class="fas fa-edit"></i>
                    <span>套餐管理</span>
                    <i class="fas fa-chevron-down ms-auto toggle-icon"></i>
                </a>
                <ul id="package-submenu" class="submenu">
                    <li><a class="submenu-link ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}" href="${pageContext.request.contextPath}/merchant/toAddPackeage"><i class="fas fa-plus-circle me-2"></i> 套餐创建</a></li>
                    <li><a class="submenu-link ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}" href="${pageContext.request.contextPath}/merchant/toUpdatePackage"><i class="fas fa-edit me-2"></i> 套餐上下架与编辑</a></li>
                </ul>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/appointment/showMerchantAappointment" class="nav-link ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}">
                    <i class="fas fa-calendar-check"></i>
                    <span>预约管理</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="#" class="nav-link collapsible ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}" data-target="photo-submenu">
                    <i class="fas fa-cloud-upload-alt"></i>
                    <span>选片与后期</span>
                    <i class="fas fa-chevron-down ms-auto toggle-icon"></i>
                </a>
                <ul id="photo-submenu" class="submenu">
                    <li><a class="submenu-link ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}" href="${pageContext.request.contextPath}/photos/toUploadOriginalPhotos"><i class="fas fa-cloud-upload-alt me-2"></i> 原片上传</a></li>
                    <li><a class="submenu-link ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}" href="${pageContext.request.contextPath}/photos/download"><i class="fas fa-check-double me-2"></i> 选片处理</a></li>
                    <li><a class="submenu-link ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}" href="${pageContext.request.contextPath}/messages/chatList"><i class="fas fa-comments me-2"></i> 后期需求</a></li>
                    <li><a class="submenu-link ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}" href="${pageContext.request.contextPath}/photos/toMerchantFinalPhotos"><i class="fas fa-file-export me-2"></i> 成片交付</a></li>
                </ul>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/merchant/toMerchantCreditManagement" class="nav-link ${sessionScope.m.status_zjp eq '待处理' ? 'disabled' : ''}">
                    <i class="fas fa-coins"></i>
                    <span>积分管理</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/merchant/toMerchantSetting" class="nav-link active">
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

    <!-- 主内容 -->
    <div class="main-content">
        <div class="topbar">
            <div class="page-title">
                <h1>店铺设置</h1>
                <p>管理您的店铺信息和资料</p>
            </div>
            <div class="user-info">
                <div class="user-details">
                    <span class="user-name">${sessionScope.m.merchantName_zjp}</span>
                    <span class="user-role">商户账号</span>
                </div>
                <div class="credit-badge">积分: ${m.credit_zjp}</div>
                <img src="${empty sessionScope.m.avatarUrl_zjp ? '/img/photo119.jpg' : sessionScope.m.avatarUrl_zjp}"
                     alt="商家头像"
                     class="user-avatar"
                     id="userAvatar"
                     data-bs-toggle="modal"
                     data-bs-target="#avatarUploadModal">
            </div>
        </div>

        <div class="content-area">
            <!-- 状态提示区域 -->
            <div class="status-container">
                <c:choose>
                    <c:when test="${sessionScope.m.status_zjp eq '待处理'}">
                        <div class="status-card status-pending">
                            <h2><i class="fas fa-hourglass-half"></i>您的账号正在审核中</h2>
                            <p>我们正在审核您的商户资料，请耐心等待。审核通过后您将可以使用全部功能。</p>
                            <p>通常审核需要1-3个工作日，如有任何问题请联系客服。</p>
                        </div>
                    </c:when>
                    <c:when test="${sessionScope.m.status_zjp eq '未通过'}">
                        <div class="status-card status-rejected">
                            <h2><i class="fas fa-exclamation-circle"></i>您的账号审核未通过</h2>
                            <p>很抱歉，您的商户资料未通过审核。原因可能是：</p>
                            <ul>
                                <li>营业执照不清晰或已过期</li>
                                <li>资料填写不完整或有误</li>
                                <li>店铺信息不符合平台要求</li>
                                <li>其他原因</li>
                            </ul>
                            <p>请修改资料后重新提交审核，如有疑问请联系客服。</p>
                        </div>
                    </c:when>
                </c:choose>
            </div>

            <c:if test="${sessionScope.m.status_zjp ne '待处理'}">
                <div class="setting-card">
                    <h2><i class="fas fa-store me-2"></i>店铺信息</h2>
                    <form id="merchantForm" action="${pageContext.request.contextPath}/merchant/updateMerchant" method="post" enctype="multipart/form-data">
                        <input type="hidden" name="merchantId_zjp" value="${m.merchantId_zjp}">

                        <div class="form-section">
                            <h3><i class="fas fa-user me-2"></i>基本信息</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label">商家姓名</label>
                                    <input type="text" class="form-control" name="merchantName_zjp" value="${m.merchantName_zjp}" required>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">手机号</label>
                                    <input type="text" class="form-control" name="phone_zjp" value="${m.phone_zjp}">
                                </div>
                                <div class="form-group">
                                    <label class="form-label">性别</label>
                                    <select class="form-select" name="gender_zjp">
                                        <option value="男" ${m.gender_zjp == '男' ? 'selected' : ''}>男</option>
                                        <option value="女" ${m.gender_zjp == '女' ? 'selected' : ''}>女</option>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="form-section">
                            <h3><i class="fas fa-building me-2"></i>店铺信息</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label">店铺名称</label>
                                    <input type="text" class="form-control" name="shopName_zjp" value="${m.shopName_zjp}" required>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">营业时间</label>
                                    <div class="business-hours-container">
                                        <div class="day-range-selector mb-2">
                                            <select class="form-select" id="startDay" name="startDay">
                                                <option value="1">星期一</option>
                                                <option value="2">星期二</option>
                                                <option value="3">星期三</option>
                                                <option value="4">星期四</option>
                                                <option value="5">星期五</option>
                                                <option value="6">星期六</option>
                                                <option value="7">星期日</option>
                                            </select>
                                            <span class="mx-2">至</span>
                                            <select class="form-select" id="endDay" name="endDay">
                                                <option value="1">星期一</option>
                                                <option value="2">星期二</option>
                                                <option value="3">星期三</option>
                                                <option value="4">星期四</option>
                                                <option value="5">星期五</option>
                                                <option value="6">星期六</option>
                                                <option value="7">星期日</option>
                                            </select>
                                        </div>
                                        <div class="time-range-selector">
                                            <input type="time" class="form-control" id="openTime" name="openTime" value="08:00">
                                            <span class="mx-2">至</span>
                                            <input type="time" class="form-control" id="closeTime" name="closeTime" value="22:00">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="form-section">
                            <h3><i class="fas fa-map-marker-alt me-2"></i>店铺地址</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label">所在地区</label>
                                    <div class="address-group">
                                        <select class="form-select" id="province" name="province_zjp" onchange="getCity()" required>
                                            <option value="">请选择省份</option>
                                        </select>
                                        <select class="form-select" id="city" name="city_zjp" onchange="getDistrict()" disabled required>
                                            <option value="">请选择城市</option>
                                        </select>
                                        <select class="form-select" id="district" name="district_zjp" disabled required>
                                            <option value="">请选择区县</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">详细地址</label>
                                    <input type="text" class="form-control" id="address_zjp" name="address_zjp" value="${m.address_zjp}" required>
                                </div>
                            </div>
                        </div>

                        <div class="form-section">
                            <h3><i class="fas fa-file-alt me-2"></i>店铺简介</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label">店铺简介</label>
                                    <textarea class="form-control" name="description_zjp" rows="4" placeholder="请简要描述您的店铺特色、服务理念等">${m.description_zjp}</textarea>
                                </div>
                            </div>
                        </div>

                        <div class="form-section">
                            <h3><i class="fas fa-file-contract me-2"></i>营业执照</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label">当前营业执照</label>
                                    <c:if test="${not empty m.businessLicense_zjp}">
                                        <div>
                                            <a href="javascript:void(0);" onclick="openImageModal('${pageContext.request.contextPath}/${m.businessLicense_zjp}')">
                                                <img src="${pageContext.request.contextPath}/${m.businessLicense_zjp}" class="license-preview" alt="营业执照">
                                            </a>
                                        </div>
                                    </c:if>
                                    <c:if test="${empty m.businessLicense_zjp}">
                                        <p class="text-muted">暂无营业执照</p>
                                    </c:if>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">重新上传营业执照（可选）</label>
                                    <input type="file" class="form-control" id="licenseInput" name="businessLicense" accept="image/*,.pdf">
                                    <div class="license-upload-container">
                                        <img id="newLicensePreview" class="new-license-preview" alt="新营业执照预览">
                                    </div>
                                    <small class="text-muted">支持 JPG、PNG、PDF 格式，文件大小不超过 5MB</small>
                                </div>
                            </div>
                        </div>

                        <div class="d-flex justify-content-end gap-3 mt-4">
                            <button type="button" class="btn btn-outline-primary" id="changePasswordBtn">修改密码</button>
                            <button type="button" class="btn btn-outline-primary">取消</button>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save me-2"></i>保存设置
                            </button>
                        </div>
                    </form>
                </div>
            </c:if>
        </div>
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

<!-- 修改密码模态框 -->
<div class="modal fade" id="changePasswordModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">修改密码</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="passwordForm">
                    <div class="mb-3">
                        <label for="currentPassword" class="form-label">当前密码</label>
                        <input type="password" class="form-control" id="currentPassword" name="currentPassword" required>
                    </div>
                    <div class="mb-3">
                        <label for="newPassword" class="form-label">新密码</label>
                        <input type="password" class="form-control" id="newPassword" name="newPassword" required>
                    </div>
                    <div class="mb-3">
                        <label for="confirmPassword" class="form-label">确认新密码</label>
                        <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
                    </div>
                    <div class="alert alert-danger d-none" id="passwordError"></div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary" id="submitPasswordBtn">确认修改</button>
            </div>
        </div>
    </div>
</div>

<!-- 消息提示模态框 -->
<div class="modal fade" id="messageModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="messageModalTitle">提示</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body" id="messageModalBody">
                <!-- 消息内容将在这里显示 -->
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-primary" data-bs-dismiss="modal">确定</button>
            </div>
        </div>
    </div>
</div>

<!-- 图片查看模态框 -->
<div id="imageModal" class="image-modal">
    <span class="close-modal" onclick="closeImageModal()">&times;</span>
    <img class="modal-image" id="modalImage">
</div>

<!-- 营业执照修改确认模态框 -->
<div class="modal fade" id="licenseConfirmModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title text-warning">
                    <i class="fas fa-exclamation-triangle me-2"></i>重要提示
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p class="mb-3">修改营业执照后，您的店铺将进入审核状态，需等待管理员审核通过后才能继续营业。</p>
                <p class="text-muted small">审核期间您的店铺将暂时对客户不可见，审核通常需要1-3个工作日。</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消修改</button>
                <button type="button" class="btn btn-warning" id="confirmLicenseChange">
                    <i class="fas fa-check me-2"></i>确认修改
                </button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        // 初始化省份数据
        loadProvinceData();

        // 初始化营业时间
        initBusinessHours();

        // 营业执照上传预览
        const licenseInput = document.getElementById('licenseInput');
        const newLicensePreview = document.getElementById('newLicensePreview');

        licenseInput.addEventListener('change', function(e) {
            const file = e.target.files[0];
            if (file) {
                if (file.size > 5 * 1024 * 1024) {
                    alert('文件大小不能超过5MB');
                    return;
                }

                if (!file.type.match('image.*') && file.type !== 'application/pdf') {
                    alert('请选择图片或PDF文件');
                    return;
                }

                if (file.type.match('image.*')) {
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        newLicensePreview.src = e.target.result;
                        newLicensePreview.style.display = 'block';
                        newLicensePreview.onclick = function() {
                            openImageModal(e.target.result);
                        };
                    };
                    reader.readAsDataURL(file);
                } else {
                    // 对于PDF文件，显示PDF图标
                    newLicensePreview.src = 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCA1MTIgNTEyIj48cGF0aCBmaWxsPSIjZmY2YjZiIiBkPSJNNDE2IDIyNGMwLTE3LjctMTQuMy0zMi0zMi0zMkgxMjhjLTE3LjcgMC0zMiAxNC4zLTMyIDMydjIyNGMwIDE3LjcgMTQuMyAzMiAzMiAzMmgxOTJjNTMuMSAwIDk2LTQyLjkgOTYtOTZzLTQyLjktOTYtOTYtOTZ6TTM4NCAyODhoLTgwdi02NGg4MGM4LjggMCAxNiA3LjIgMTYgMTZzLTcuMiAxNi0xNiAxNnptLTgwIDY0aDgwYzguOCAwIDE2IDcuMiAxNiAxNnMtNy4yIDE2LTE2IDE2aC04MHYtMzJ6TTEyOCA2NGgyNTZjMTcuNyAwIDMyIDE0LjMgMzIgMzJ2MzJIMTI4VjY0eiIvPjwvc3ZnPg==';
                    newLicensePreview.style.display = 'block';
                    newLicensePreview.onclick = function() {
                        alert('PDF文件预览功能需要浏览器支持');
                    };
                }
            }
        });

        // 折叠菜单逻辑
        const collapsibleLinks = document.querySelectorAll('.collapsible');
        collapsibleLinks.forEach(link => {
            link.addEventListener('click', function (e) {
                // 如果链接被禁用，阻止默认行为
                if (this.classList.contains('disabled')) {
                    e.preventDefault();
                    return;
                }

                e.preventDefault();
                const targetId = this.getAttribute('data-target');
                const submenu = document.getElementById(targetId);
                const isExpanded = this.classList.contains('expanded');

                collapsibleLinks.forEach(other => {
                    if (other !== this) {
                        other.classList.remove('expanded');
                        const otherSub = document.getElementById(other.getAttribute('data-target'));
                        if (otherSub) otherSub.classList.remove('expanded');
                    }
                });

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

        // 修改密码按钮点击事件
        document.getElementById('changePasswordBtn').addEventListener('click', function() {
            // 重置表单
            document.getElementById('passwordForm').reset();
            document.getElementById('passwordError').classList.add('d-none');

            // 显示模态框
            const modal = new bootstrap.Modal(document.getElementById('changePasswordModal'));
            modal.show();
        });

        // 提交密码修改
        document.getElementById('submitPasswordBtn').addEventListener('click', function() {
            const currentPassword = document.getElementById('currentPassword').value;
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const errorDiv = document.getElementById('passwordError');

            // 验证输入
            if (!currentPassword || !newPassword || !confirmPassword) {
                errorDiv.textContent = '请填写所有字段';
                errorDiv.classList.remove('d-none');
                return;
            }

            if (newPassword !== confirmPassword) {
                errorDiv.textContent = '新密码和确认密码不一致';
                errorDiv.classList.remove('d-none');
                return;
            }

            if (newPassword.length < 6) {
                errorDiv.textContent = '新密码长度至少为6位';
                errorDiv.classList.remove('d-none');
                return;
            }

            // 发送请求
            const formData = new FormData();
            formData.append('currentPassword', currentPassword);
            formData.append('newPassword', newPassword);

            fetch('${pageContext.request.contextPath}/merchant/changePassword', {
                method: 'POST',
                body: formData
            })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        // 显示成功消息
                        document.getElementById('messageModalTitle').textContent = '修改成功';
                        document.getElementById('messageModalBody').innerHTML = `
                    <div class="text-center">
                        <i class="fas fa-check-circle text-success mb-3" style="font-size: 3rem;"></i>
                        <p class="mb-2">${data.message}</p>
                        <p class="text-muted small">为了您的账户安全，请重新登录</p>
                    </div>
                `;

                        const messageModal = new bootstrap.Modal(document.getElementById('messageModal'));
                        messageModal.show();

                        // 关闭密码修改模态框
                        const passwordModal = bootstrap.Modal.getInstance(document.getElementById('changePasswordModal'));
                        passwordModal.hide();

                        // 修改确定按钮的点击事件 - 新增这部分
                        const confirmBtn = document.querySelector('#messageModal .btn-primary');
                        const originalOnClick = confirmBtn.onclick;
                        confirmBtn.onclick = function() {
                            // 跳转到登录页面
                            window.location.href = '${pageContext.request.contextPath}/merchant/logout';
                        };

                    } else {
                        // 显示错误消息
                        errorDiv.textContent = data.message;
                        errorDiv.classList.remove('d-none');
                    }
                })
                .catch(error => {
                    errorDiv.textContent = '网络错误，请重试';
                    errorDiv.classList.remove('d-none');
                });
        });

        // 禁用被禁用的链接的点击事件
        document.querySelectorAll('.nav-link.disabled, .submenu-link.disabled').forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                return false;
            });
        });
    });

    // 加载省份数据
    function loadProvinceData() {
        // 使用高德地图的行政区划查询API
        fetch("https://restapi.amap.com/v3/config/district?key=8bb817f193230a91c146fa19e5bc0faa&keywords=中国&subdistrict=1")
            .then(response => response.json())
            .then(data => {
                if(data.status === "1" && data.districts && data.districts.length > 0) {
                    const provinces = data.districts[0].districts;
                    const provinceSelect = document.getElementById('province');
                    provinceSelect.innerHTML = '<option value="">请选择省份</option>';

                    provinces.forEach(function(province) {
                        const option = document.createElement('option');
                        option.value = province.name;
                        option.textContent = province.name;
                        provinceSelect.appendChild(option);
                    });

                    // 如果已有省份数据，设置选中状态
                    const existingProvince = "${m.province_zjp}";
                    if (existingProvince) {
                        provinceSelect.value = existingProvince;
                        getCity();
                    }
                }
            })
            .catch(error => console.error('Error loading province data:', error));
    }

    // 根据省份获取城市数据
    function getCity() {
        const provinceName = document.getElementById('province').value;
        const citySelect = document.getElementById('city');
        const districtSelect = document.getElementById('district');

        if (!provinceName) {
            citySelect.innerHTML = '<option value="">请选择城市</option>';
            citySelect.disabled = true;
            districtSelect.innerHTML = '<option value="">请选择区县</option>';
            districtSelect.disabled = true;
            return;
        }

        // 使用高德地图的行政区划查询API
        fetch("https://restapi.amap.com/v3/config/district?key=8bb817f193230a91c146fa19e5bc0faa&keywords=" +
            encodeURIComponent(provinceName) + "&subdistrict=1")
            .then(response => response.json())
            .then(data => {
                if(data.status === "1" && data.districts && data.districts.length > 0) {
                    const cities = data.districts[0].districts;
                    citySelect.innerHTML = '<option value="">请选择城市</option>';
                    citySelect.disabled = false;

                    if(cities && cities.length > 0) {
                        cities.forEach(function(city) {
                            const option = document.createElement('option');
                            option.value = city.name;
                            option.textContent = city.name;
                            citySelect.appendChild(option);
                        });
                    }

                    // 重置区县选择
                    districtSelect.innerHTML = '<option value="">请选择区县</option>';
                    districtSelect.disabled = true;

                    // 如果已有城市数据，设置选中状态
                    const existingCity = "${m.city_zjp}";
                    if (existingCity) {
                        citySelect.value = existingCity;
                        getDistrict();
                    }
                }
            })
            .catch(error => console.error('Error loading city data:', error));
    }

    // 根据城市获取区县数据
    function getDistrict() {
        const cityName = document.getElementById('city').value;
        const districtSelect = document.getElementById('district');

        if (!cityName) {
            districtSelect.innerHTML = '<option value="">请选择区县</option>';
            districtSelect.disabled = true;
            return;
        }

        // 使用高德地图的行政区划查询API
        fetch("https://restapi.amap.com/v3/config/district?key=8bb817f193230a91c146fa19e5bc0faa&keywords=" +
            encodeURIComponent(cityName) + "&subdistrict=1")
            .then(response => response.json())
            .then(data => {
                if(data.status === "1" && data.districts && data.districts.length > 0) {
                    const districts = data.districts[0].districts;
                    districtSelect.innerHTML = '<option value="">请选择区县</option>';
                    districtSelect.disabled = false;

                    if(districts && districts.length > 0) {
                        districts.forEach(function(district) {
                            const option = document.createElement('option');
                            option.value = district.name;
                            option.textContent = district.name;
                            districtSelect.appendChild(option);
                        });
                    } else {
                        // 有些城市没有区县，直接使用城市名
                        const option = document.createElement('option');
                        option.value = cityName;
                        option.textContent = cityName;
                        districtSelect.appendChild(option);
                    }

                    // 如果已有区县数据，设置选中状态
                    const existingDistrict = "${m.district_zjp}";
                    if (existingDistrict) {
                        districtSelect.value = existingDistrict;
                    }
                }
            })
            .catch(error => console.error('Error loading district data:', error));
    }
    // 初始化营业时间
    function initBusinessHours() {
        const businessHours = "${m.businessHours_zjp}";
        console.log("数据库营业时间:", businessHours);

        if (businessHours && businessHours.trim() !== '') {
            try {
                // 解析格式："星期四至星期六 09:00-23:00"
                const [daysPart, timePart] = businessHours.split(' ');

                if (daysPart && timePart) {
                    // 解析星期部分
                    const dayMapping = {
                        "星期一": "1", "星期二": "2", "星期三": "3",
                        "星期四": "4", "星期五": "5", "星期六": "6", "星期日": "7"
                    };

                    // 提取开始和结束星期
                    const dayMatch = daysPart.match(/(星期[一二三四五六日])至(星期[一二三四五六日])/);
                    if (dayMatch) {
                        const startDay = dayMapping[dayMatch[1]];
                        const endDay = dayMapping[dayMatch[2]];

                        console.log("解析出的星期:", dayMatch[1], "->", startDay, dayMatch[2], "->", endDay);

                        if (startDay && endDay) {
                            document.getElementById('startDay').value = startDay;
                            document.getElementById('endDay').value = endDay;
                        }
                    }

                    // 解析时间部分
                    const [startTime, endTime] = timePart.split('-');
                    if (startTime && endTime) {
                        console.log("解析出的时间:", startTime, endTime);
                        document.getElementById('openTime').value = startTime;
                        document.getElementById('closeTime').value = endTime;
                    }
                }
            } catch (e) {
                console.error('解析营业时间出错:', e);
                console.log('使用默认营业时间');
            }
        }
    }

    // 表单提交前处理营业时间和营业执照修改确认
    document.getElementById('merchantForm').addEventListener('submit', function(e) {
        // 组装营业时间字符串
        const startDay = document.getElementById('startDay').options[document.getElementById('startDay').selectedIndex].text;
        const endDay = document.getElementById('endDay').options[document.getElementById('endDay').selectedIndex].text;
        const openTime = document.getElementById('openTime').value;
        const closeTime = document.getElementById('closeTime').value;

        const businessHours = `${startDay}至${endDay} ${openTime}-${closeTime}`;

        // 创建隐藏字段或更新现有字段
        let businessHoursField = document.querySelector('input[name="businessHours_zjp"]');
        if (!businessHoursField) {
            businessHoursField = document.createElement('input');
            businessHoursField.type = 'hidden';
            businessHoursField.name = 'businessHours_zjp';
            this.appendChild(businessHoursField);
        }
        businessHoursField.value = businessHours;

        // 检查营业执照是否被修改
        const licenseInput = document.getElementById('licenseInput');
        if (licenseInput.files.length > 0) {
            // 阻止表单默认提交
            e.preventDefault();

            // 显示确认模态框
            const confirmModal = new bootstrap.Modal(document.getElementById('licenseConfirmModal'));
            confirmModal.show();

            // 设置确认按钮事件
            document.getElementById('confirmLicenseChange').onclick = function() {
                // 用户确认修改，提交表单
                document.getElementById('merchantForm').submit();
            };
        }
        // 如果没有修改营业执照，表单会正常提交
    });

    // 监听模态框隐藏事件，清理文件输入（如果用户取消）
    document.getElementById('licenseConfirmModal').addEventListener('hidden.bs.modal', function() {
        const licenseInput = document.getElementById('licenseInput');
        if (licenseInput.files.length > 0) {
            // 用户取消了修改，清除文件输入
            licenseInput.value = '';
            document.getElementById('newLicensePreview').style.display = 'none';
        }
    });

    // 图片查看功能
    function openImageModal(src) {
        const modal = document.getElementById('imageModal');
        const modalImg = document.getElementById('modalImage');
        modal.style.display = 'block';
        modalImg.src = src;
    }

    function closeImageModal() {
        document.getElementById('imageModal').style.display = 'none';
    }

    // 点击模态框外部关闭
    window.onclick = function(event) {
        const modal = document.getElementById('imageModal');
        if (event.target === modal) {
            closeImageModal();
        }
    }
</script>
</body>
</html>