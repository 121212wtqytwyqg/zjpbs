<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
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
            font-family: 'Inter', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: var(--light-color);
            color: var(--dark-color);
            line-height: 1.6;
            min-height: 100vh;
        }

        .dashboard-container {
            display: flex;
            height: 100vh; /* 固定高度 */
            overflow: hidden; /* 禁止整体滚动 */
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
            border-left-color: var(--accent-color);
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
            flex-direction: column; /* 使 topbar 和 content-area 垂直排列 */
            overflow: hidden; /* 内容滚动由 content-area 控制 */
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
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color));
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        .content-area {
            flex: 1; /* 占据剩余空间 */
            overflow-y: auto; /* 允许垂直滚动 */
            padding: 30px;
            -webkit-overflow-scrolling: touch; /* 优化移动端滚动 */
            scroll-behavior: smooth;
        }

        /* 搜索和过滤栏样式 */
        .filter-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding: 15px 20px;
            background: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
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
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
        }

        .search-box input {
            padding-left: 45px;
            border-radius: 8px;
            border: 1px solid var(--border);
            height: 45px;
            transition: all 0.3s;
        }

        .search-box input:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.1);
        }

        .filter-options {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 8px 16px;
            border: 1px solid var(--border);
            background: white;
            border-radius: 20px;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 14px;
            font-weight: 500;
        }

        .filter-btn:hover {
            border-color: var(--primary-color);
            color: var(--primary-color);
        }

        .filter-btn.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        .results-count {
            color: var(--gray);
            font-size: 14px;
            font-weight: 500;
        }

        /* 套餐卡片样式 */
        .package-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: var(--card-shadow);
            border-left: 4px solid var(--primary-color);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .package-card:hover {
            transform: translateY(-3px);
            box-shadow: var(--card-shadow-hover);
        }

        .package-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--border);
        }

        .package-name-input {
            font-size: 1.4rem;
            font-weight: 600;
            border: 1px solid var(--border);
            padding: 8px 12px;
            border-radius: 8px;
            width: 60%;
            transition: all 0.3s;
        }

        .package-name-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.1);
        }

        .package-price {
            font-size: 1.5rem;
            color: var(--primary-color);
            font-weight: bold;
            display: flex;
            align-items: center;
        }

        .price-input {
            width: 8ch; /* 大约能显示 8 个数字字符，如 99999.99 */
            border: 1px solid var(--border);
            padding: 8px;
            border-radius: 6px;
            text-align: center;
            font-weight: bold;
            color: var(--primary-color);
            transition: all 0.3s;
            font-family: inherit;
        }

        .price-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.1);
        }

        .package-details {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 15px;
            margin-bottom: 20px;
        }

        .detail-item {
            margin: 8px 0;
            display: flex;
            align-items: center;
        }

        .detail-label {
            font-weight: 600;
            color: var(--gray);
            display: inline-block;
            width: 120px;
            flex-shrink: 0;
        }

        .duration-input, .person-count-input, .photo-count-input {
            width: 70px;
            border: 1px solid var(--border);
            padding: 8px;
            border-radius: 6px;
            text-align: center;
            transition: all 0.3s;
        }

        .duration-input:focus, .person-count-input:focus, .photo-count-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.1);
        }

        .scene-input {
            width: 150px;
            border: 1px solid var(--border);
            padding: 8px;
            border-radius: 6px;
            transition: all 0.3s;
        }

        .scene-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.1);
        }

        .style-select {
            border: 1px solid var(--border);
            padding: 8px;
            border-radius: 6px;
            background-color: white;
            transition: all 0.3s;
            width: 180px;
        }

        .style-select:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.1);
        }

        .content-textarea {
            width: 100%;
            height: 100px;
            border: 1px solid var(--border);
            padding: 12px;
            border-radius: 8px;
            vertical-align: top;
            resize: vertical;
            transition: all 0.3s;
            font-family: inherit;
        }

        .content-textarea:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.1);
        }

        /* 图片展示区域 */
        .image-gallery {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-top: 20px;
        }

        .image-container {
            position: relative;
            display: inline-block;
            margin-right: 15px;
            margin-bottom: 15px;
        }

        .image-item {
            width: 180px;
            height: 180px;
            object-fit: cover;
            border-radius: 8px;
            cursor: pointer;
            transition: transform 0.3s;
            border: 1px solid var(--border);
        }

        .image-item:hover {
            transform: scale(1.05);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .image-actions {
            position: absolute;
            top: 8px;
            right: 8px;
            display: flex;
            gap: 5px;
        }

        .image-action-btn {
            width: 28px;
            height: 28px;
            background-color: rgba(0,0,0,0.7);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            font-size: 12px;
            transition: all 0.3s;
        }

        .image-action-btn:hover {
            background-color: rgba(0,0,0,0.9);
            transform: scale(1.1);
        }

        .add-image-btn {
            width: 180px;
            height: 180px;
            border: 2px dashed var(--border);
            border-radius: 8px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s;
            background-color: var(--gray-light);
        }

        .add-image-btn:hover {
            border-color: var(--primary-color);
            background-color: rgba(255, 107, 107, 0.05);
        }

        .add-image-icon {
            font-size: 24px;
            color: var(--gray);
            margin-bottom: 8px;
        }

        .hidden-file-input {
            display: none;
        }

        /* 套餐操作区域 */
        .package-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid var(--border);
        }

        .status-toggle {
            display: flex;
            align-items: center;
        }

        .status-label {
            margin-right: 10px;
            font-weight: 600;
        }

        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-edit {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color));
            color: white;
        }

        .btn-edit:hover {
            background: linear-gradient(135deg, #ff5252, #ff5252);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(255, 107, 107, 0.3);
        }

        .btn-status {
            background: linear-gradient(135deg, var(--secondary-color), var(--secondary-color));
            color: white;
            margin-left: 10px;
        }

        .btn-status:hover {
            background: linear-gradient(135deg, #3dbdb4, #3dbdb4);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(78, 205, 196, 0.3);
        }

        .btn-status.off {
            background: linear-gradient(135deg, var(--gray), var(--gray));
        }

        .btn-status.off:hover {
            background: linear-gradient(135deg, #5a6268, #5a6268);
            box-shadow: 0 4px 8px rgba(108, 117, 125, 0.3);
        }

        .no-packages {
            text-align: center;
            padding: 50px;
            color: var(--gray);
            font-size: 18px;
            background-color: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
        }

        .status-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            margin-left: 10px;
        }

        .status-on {
            background-color: rgba(46, 204, 113, 0.2);
            color: #27ae60;
        }

        .status-off {
            background-color: rgba(231, 76, 60, 0.2);
            color: #c0392b;
        }

        /* 复选框样式 */
        .give-original-checkbox {
            margin-left: 10px;
            width: 18px;
            height: 18px;
            vertical-align: middle;
            accent-color: var(--primary-color);
        }

        .give-original-label {
            vertical-align: middle;
            margin-left: 5px;
            font-weight: 500;
        }

        /* 超额费用样式 */
        .extra-fee-container {
            margin-top: 15px;
            padding: 15px;
            background-color: var(--gray-light);
            border-radius: 8px;
            border: 1px solid var(--border);
        }

        .extra-fee-input {
            width: 100px;
            border: 1px solid var(--border);
            padding: 8px;
            border-radius: 6px;
            text-align: center;
            transition: all 0.3s;
        }

        .extra-fee-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(255, 107, 107, 0.1);
        }

        .extra-fee-label {
            font-weight: 600;
            color: var(--dark-color);
        }

        .extra-fee-note {
            font-size: 12px;
            color: var(--gray);
            margin-top: 8px;
            font-style: italic;
        }

        /* 返回按钮 */
        .btn-return {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 20px;
            background: var(--gray-light);
            color: var(--dark-color);
            text-decoration: none;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s;
            margin-bottom: 20px;
        }

        .btn-return:hover {
            background: var(--border);
            transform: translateY(-2px);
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
                border-bottom-color: var(--accent-color);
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
            .package-details {
                grid-template-columns: 1fr;
            }
            .package-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            .package-name-input {
                width: 100%;
            }
            .package-actions {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }
            .filter-bar {
                flex-direction: column;
                align-items: flex-start;
            }
            .search-box {
                width: 100%;
            }
            .filter-options {
                width: 100%;
                justify-content: flex-start;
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
                <a href="#" class="nav-link collapsible active" data-target="package-submenu">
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
                        <a class="submenu-link active" href="${pageContext.request.contextPath}/merchant/toUpdatePackage">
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
                <h1>套餐管理</h1>
                <p>管理您的摄影套餐</p>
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
            <!-- 搜索和过滤栏 -->
            <div class="filter-bar">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" class="form-control" placeholder="搜索套餐名称..." id="searchInput">
                </div>

                <div class="filter-options">
                    <button class="filter-btn active" data-filter="all">全部</button>
                    <c:forEach items="${styleList}" var="style">
                        <button class="filter-btn" data-filter="${style.styleId_zjp}">${style.styleName_zjp}</button>
                    </c:forEach>
                </div>

                <div class="results-count">
                    共 <span id="totalCount">${fn:length(packageList)}</span> 个套餐
                </div>
            </div>

            <c:choose>
                <c:when test="${not empty packageList}">
                    <c:forEach items="${packageList}" var="pkg">
                        <div class="package-card" data-style-id="${pkg.styleId_zjp}">
                            <form id="packageForm_${pkg.packageId_zjp}" action="${pageContext.request.contextPath}/package/updatePackage" method="post"
                                  enctype="multipart/form-data"  onsubmit="return prepareFormSubmission(this)">
                                <input type="hidden" name="packageId" value="${pkg.packageId_zjp}">
                                <input type="hidden" id="deletedImages_${pkg.packageId_zjp}" name="deletedImages" value="">

                                <div class="package-header">
                                    <div>
                                        <input type="text" class="package-name-input" name="packageName"
                                               value="${pkg.packageName_zjp}" required>
                                        <span class="status-badge ${pkg.status_zjp == '上架' ? 'status-on' : 'status-off'}">
                                                ${pkg.status_zjp}
                                        </span>
                                    </div>
                                    <div class="package-price">
                                        ¥<input type="number" class="price-input" name="price"
                                                value="${pkg.price_zjp}" min="0" step="0.01" required>
                                    </div>
                                </div>

                                <div class="package-details">
                                    <div class="detail-item">
                                        <span class="detail-label">拍摄时长:</span>
                                        <input type="number" class="duration-input" name="shootingDuration"
                                               value="${pkg.shootingDuration_zjp}" min="0" required> 分钟
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">风格:</span>
                                        <select name="styleId" class="style-select" required>
                                            <c:forEach items="${styleList}" var="style">
                                                <option value="${style.styleId_zjp}"
                                                    ${style.styleId_zjp == pkg.styleId_zjp ? 'selected' : ''}>
                                                        ${style.styleName_zjp}
                                                </option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">场景:</span>
                                        <select name="scene" class="scene-select" required>
                                            <option value="">--请选择场景--</option>
                                            <option value="室内" ${pkg.scene_zjp == '室内' ? 'selected' : ''}>室内</option>
                                            <option value="室外" ${pkg.scene_zjp == '室外' ? 'selected' : ''}>室外</option>
                                            <option value="室内加室外" ${pkg.scene_zjp == '室内加室外' ? 'selected' : ''}>室内加室外</option>
                                        </select>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">适用人数:</span>
                                        <input type="number" class="person-count-input" name="personCount"
                                               value="${pkg.personCount_zjp}" min="1" required> 人
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">原片数量:</span>
                                        <input type="number" class="photo-count-input" name="originalcount"
                                               value="${pkg.originalcount_zjp}" min="0" required> 张
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">精修数量:</span>
                                        <input type="number" class="photo-count-input" name="retouched"
                                               value="${pkg.retouched_zjp}" min="0" required> 张
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">创建时间:</span>
                                            ${pkg.createdTime_zjp}
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">扣押积分:</span>
                                        ¥<input type="number" class="price-input" name="depositAmount"
                                                value="${pkg.depositAmount_zjp}" min="0" step="0.01" required>
                                    </div>
                                </div>

                                <!-- 新增超额费用设置 -->
                                <div class="extra-fee-container">
                                    <!-- 超额原始照片费用 -->
                                    <div class="detail-item">
                                        <span class="extra-fee-label">超额底片费用:</span>
                                        ¥<input type="number" class="extra-fee-input" name="extraOriginal_zjp"
                                                value="${pkg.extraOriginal_zjp != null ? pkg.extraOriginal_zjp : 0}" min="0" step="0.01"> /张
                                    </div>

                                    <!-- 新增：超额精修照片费用 -->
                                    <div class="detail-item">
                                        <span class="extra-fee-label">超额精修照片费用:</span>
                                        ¥<input type="number" class="extra-fee-input" name="extraRetouched_zjp"
                                                value="${pkg.extraRetouched_zjp != null ? pkg.extraRetouched_zjp : 0}" min="0" step="0.01"> /张
                                    </div>

                                    <!-- 说明文字 -->
                                    <div class="extra-fee-note">
                                        当客户选择的照片数量超过套餐包含数量时，每张额外原片或精修照片的费用。
                                    </div>
                                </div>

                                <div class="detail-item">
                                    <span class="detail-label">包含内容:</span>
                                    <textarea name="containsContent" class="content-textarea"
                                              required>${pkg.containsContent_zjp}</textarea>
                                </div>

                                <div style="margin-top: 15px;">
                                    <span class="detail-label">样片展示:</span>
                                    <input type="hidden" id="originalImagePaths_${pkg.packageId_zjp}" name="originalImagePaths" value="">
                                    <div class="image-gallery">
                                        <c:if test="${not empty pkg.sampleImages_zjp}">
                                            <c:forEach items="${fn:split(pkg.sampleImages_zjp, ',')}" var="image">
                                                <div class="image-container">
                                                    <img src="/${image}" alt="样片图片" class="image-item"
                                                         onclick="window.open('/${image}', '_blank')"
                                                         title="点击查看大图">
                                                    <div class="image-actions">
                                                        <div class="image-action-btn" title="删除图片"
                                                             onclick="deleteImage('${pkg.packageId_zjp}', '${image}', this)">
                                                            <i class="fas fa-times"></i>
                                                        </div>
                                                        <div class="image-action-btn" title="替换图片"
                                                             onclick="replaceImage('${pkg.packageId_zjp}', '${image}', this)">
                                                            <i class="fas fa-exchange-alt"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </c:if>
                                        <div class="add-image-btn" onclick="document.getElementById('newImages_${pkg.packageId_zjp}').click()">
                                            <div class="add-image-icon">
                                                <i class="fas fa-plus"></i>
                                            </div>
                                            <div>添加图片</div>
                                            <input type="file" id="newImages_${pkg.packageId_zjp}" name="newImages"
                                                   class="hidden-file-input" multiple
                                                   onchange="previewNewImages('${pkg.packageId_zjp}', this)">
                                        </div>
                                    </div>
                                </div>

                                <div class="package-actions">
                                    <div class="status-toggle">
                                        <span class="status-label">状态:</span>
                                        <button type="button" class="btn btn-status ${pkg.status_zjp == '上架' ? '' : 'off'}"
                                                onclick="updateStatus(${pkg.packageId_zjp}, '${pkg.status_zjp == '上架' ? '下架' : '上架'}')">
                                            <i class="fas ${pkg.status_zjp == '上架' ? 'fa-toggle-on' : 'fa-toggle-off'}"></i>
                                                ${pkg.status_zjp == '上架' ? '下架' : '上架'}
                                        </button>
                                    </div>

                                    <button type="submit" class="btn btn-edit">
                                        <i class="fas fa-save"></i> 保存修改
                                    </button>
                                </div>
                            </form>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="no-packages">
                        <i class="fas fa-box-open" style="font-size: 48px; margin-bottom: 20px; color: var(--gray);"></i>
                        <h3>您还没有创建任何套餐</h3>
                        <p>请先添加套餐以开始管理</p>
                        <a href="${pageContext.request.contextPath}/merchant/toAddPackeage" class="btn btn-edit" style="margin-top: 20px;">
                            <i class="fas fa-plus"></i> 创建新套餐
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
        const packageCards = document.querySelectorAll('.package-card');

        // 初始化计数
        updateVisibleCount();

        // 搜索功能
        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();

            packageCards.forEach(card => {
                const packageName = card.querySelector('.package-name-input')?.value.toLowerCase() || '';

                const matchesSearch = packageName.includes(searchTerm);

                // 如果当前项已经通过风格过滤隐藏，不要显示它
                const currentFilter = document.querySelector('.filter-btn.active')?.dataset.filter;
                const styleMatch = currentFilter === 'all' || card.dataset.styleId === currentFilter;

                card.style.display = (matchesSearch && styleMatch) ? '' : 'none';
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
                packageCards.forEach(card => {
                    if (filter === 'all') {
                        card.style.display = '';
                    } else {
                        const styleId = card.dataset.styleId;
                        card.style.display = styleId === filter ? '' : 'none';
                    }
                });

                // 如果搜索框有内容，需要同时应用搜索过滤
                const searchTerm = searchInput.value.toLowerCase();
                if (searchTerm) {
                    packageCards.forEach(card => {
                        if (card.style.display !== 'none') {
                            const packageName = card.querySelector('.package-name-input')?.value.toLowerCase() || '';
                            const matchesSearch = packageName.includes(searchTerm);
                            card.style.display = matchesSearch ? '' : 'none';
                        }
                    });
                }

                updateVisibleCount();
            });
        });

        function updateVisibleCount() {
            const visibleItems = document.querySelectorAll('.package-card:not([style*="display: none"])').length;
            document.getElementById('totalCount').textContent = visibleItems;
        }
    });

    // 套餐管理相关功能
    document.querySelectorAll('.give-original-checkbox').forEach(checkbox => {
        checkbox.addEventListener('change', function() {
            const label = this.nextElementSibling;
            label.textContent = this.checked ? '是' : '否';
        });
    });

    function updateStatus(packageId, newStatus) {
        // 构造表单数据
        const formData = new FormData();
        formData.append('packageId', packageId);
        formData.append('status', newStatus);

        // 发送请求
        fetch('${pageContext.request.contextPath}/package/updateStatus', {
            method: 'POST',
            body: formData
        })
            .then(response => {
                if(response.ok) {
                    return response.text();
                }
                throw new Error('网络响应不正常');
            })
            .then(data => {
                console.log(data);
                if(data === "UpadatePackage") {
                    // 成功提示
                    Swal.fire({
                        title: '成功',
                        text: '状态已更新',
                        icon: 'success',
                        confirmButtonColor: '#FF6B6B'
                    }).then(() => {
                        window.location.reload();
                    });
                } else {
                    Swal.fire({
                        title: '错误',
                        text: '状态更新失败',
                        icon: 'error',
                        confirmButtonColor: '#FF6B6B'
                    });
                }
            })
            .catch(error => {
                console.error('Error:', error);
                Swal.fire({
                    title: '错误',
                    text: '操作失败: ' + error.message,
                    icon: 'error',
                    confirmButtonColor: '#FF6B6B'
                });
            });
    }

    // 删除图片
    function deleteImage(packageId, imagePath, btn) {
        Swal.fire({
            title: '确定删除这张图片吗?',
            text: "删除后将无法恢复!",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#FF6B6B',
            cancelButtonColor: '#6c757d',
            confirmButtonText: '确定删除',
            cancelButtonText: '取消'
        }).then((result) => {
            if (result.isConfirmed) {
                // 添加到删除图片列表
                const deletedInput = document.getElementById('deletedImages_' + packageId);
                if (deletedInput.value) {
                    deletedInput.value += ',' + imagePath;
                } else {
                    deletedInput.value = imagePath;
                }

                // 从DOM中移除图片
                btn.closest('.image-container').remove();

                Swal.fire({
                    title: '已删除!',
                    text: '图片已从套餐中移除。',
                    icon: 'success',
                    confirmButtonColor: '#FF6B6B'
                });
            }
        });
    }

    // 替换图片
    function replaceImage(packageId, oldImagePath, btn) {
        const fileInput = document.createElement('input');
        fileInput.type = 'file';
        fileInput.accept = 'image/*';
        fileInput.style.display = 'none';

        fileInput.onchange = function(e) {
            const file = e.target.files[0];
            if (!file) return;

            // 验证文件类型和大小
            if (!file.type.match('image.*')) {
                Swal.fire({
                    title: '错误',
                    text: '请选择有效的图片文件',
                    icon: 'error',
                    confirmButtonColor: '#FF6B6B'
                });
                return;
            }

            if (file.size > 10 * 1024 * 1024) {
                Swal.fire({
                    title: '错误',
                    text: '图片大小不能超过10MB',
                    icon: 'error',
                    confirmButtonColor: '#FF6B6B'
                });
                return;
            }

            // 预览新图片
            const reader = new FileReader();
            reader.onload = function(event) {
                const img = btn.closest('.image-container').querySelector('img');
                img.src = event.target.result;

                // 设置原图路径到隐藏字段
                const originalPathsInput = document.getElementById('originalImagePaths_' + packageId);
                if (originalPathsInput.value) {
                    originalPathsInput.value += ',' + oldImagePath;
                } else {
                    originalPathsInput.value = oldImagePath;
                }

                // 创建新的文件输入用于替换的图片
                const form = btn.closest('form');
                const newFileInput = document.createElement('input');
                newFileInput.type = 'file';
                newFileInput.name = 'replacementImages';
                newFileInput.style.display = 'none';

                // 使用DataTransfer设置文件
                const dataTransfer = new DataTransfer();
                dataTransfer.items.add(file);
                newFileInput.files = dataTransfer.files;

                form.appendChild(newFileInput);

                Swal.fire({
                    title: '成功',
                    text: '图片已替换，请记得保存修改',
                    icon: 'success',
                    confirmButtonColor: '#FF6B6B'
                });
            };
            reader.readAsDataURL(file);
        };

        document.body.appendChild(fileInput);
        fileInput.click();
        document.body.removeChild(fileInput);
    }

    // 确保表单正确提交文件
    document.querySelectorAll('form[id^="packageForm_"]').forEach(form => {
        form.addEventListener('submit', function(e) {
            // 确保表单有正确的enctype
            if (!this.enctype) {
                this.enctype = 'multipart/form-data';
            }

            // 收集所有替换图片的原路径
            const originalPaths = [];
            document.querySelectorAll('#originalImagePaths_' + this.id.split('_')[1]).forEach(input => {
                if (input.value) {
                    originalPaths.push(input.value);
                }
            });

            // 更新隐藏字段值
            const originalPathsInput = document.getElementById('originalImagePaths_' + this.id.split('_')[1]);
            if (originalPathsInput) {
                originalPathsInput.value = originalPaths.join(',');
            }
        });
    });

    // 预览新添加的图片
    function previewNewImages(packageId, input) {
        const files = input.files;
        if (!files || files.length === 0) return;

        const gallery = input.closest('.image-gallery');
        const addBtn = gallery.querySelector('.add-image-btn');
        const form = input.closest('form');

        for (let i = 0; i < files.length; i++) {
            const file = files[i];

            if (!file.type.match('image.*')) continue;
            if (file.size > 10 * 1024 * 1024) continue;

            const reader = new FileReader();
            reader.onload = function(event) {
                const container = document.createElement('div');
                container.className = 'image-container';

                const img = document.createElement('img');
                img.src = event.target.result;
                img.className = 'image-item';
                img.onclick = function() {
                    window.open(event.target.result, '_blank');
                };

                const actions = document.createElement('div');
                actions.className = 'image-actions';

                const deleteBtn = document.createElement('div');
                deleteBtn.className = 'image-action-btn';
                deleteBtn.title = '删除图片';
                deleteBtn.innerHTML = '<i class="fas fa-times"></i>';
                deleteBtn.onclick = function() {
                    container.remove();
                };

                actions.appendChild(deleteBtn);
                container.appendChild(img);
                container.appendChild(actions);

                gallery.insertBefore(container, addBtn);

                // 创建隐藏的文件输入框，确保文件能提交到后端
                const hiddenFileInput = document.createElement('input');
                hiddenFileInput.type = 'file';
                hiddenFileInput.name = 'newImages';
                hiddenFileInput.style.display = 'none';

                // 使用DataTransfer设置文件
                const dataTransfer = new DataTransfer();
                dataTransfer.items.add(file);
                hiddenFileInput.files = dataTransfer.files;

                form.appendChild(hiddenFileInput);
            };
            reader.readAsDataURL(file);
        }

        // 重置文件输入，允许重复选择相同文件
        input.value = '';
    }

    // 准备表单提交
    function prepareFormSubmission(form) {
        // // 确保所有动态添加的文件输入都被包含
        // const dynamicInputs = form.querySelectorAll('input[type="file"][style*="none"]');
        // dynamicInputs.forEach(input => {
        //     input.name = 'newImages';
        // });

        // 使用FormData收集表单数据
        const formData = new FormData(form);

        // 显示加载中的提示
        Swal.fire({
            title: '正在保存...',
            html: '请稍等，套餐信息正在保存中',
            allowOutsideClick: false,
            didOpen: () => {
                Swal.showLoading();
            }
        });

        // 使用fetch API提交表单
        fetch(form.action, {
            method: 'POST',
            body: formData
        })
            .then(response => {
                if (response.ok) {
                    return response.text();
                }
                throw new Error('网络响应不正常');
            })
            .then(data => {
                // 保存成功提示
                Swal.fire({
                    title: '保存成功!',
                    text: '套餐信息已更新',
                    icon: 'success',
                    confirmButtonColor: '#FF6B6B'
                }).then((result) => {
                    if (result.isConfirmed) {
                        window.location.reload();
                    }
                });
            })
            .catch(error => {
                console.error('Error:', error);
                Swal.fire({
                    title: '保存失败',
                    text: error.message,
                    icon: 'error',
                    confirmButtonColor: '#FF6B6B'
                });
            });

        return false;
    }
</script>
</body>
</html>