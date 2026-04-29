<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html>
<head>
    <title>商户中心</title>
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
            flex-direction: column; /* 使 topbar 和 content-area 垂直排列 */
            overflow: hidden; /* 内部滚动由 content-area 控制 */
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

        /* 状态卡片 */
        .status-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: var(--card-shadow);
            border-left: 4px solid;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .status-card:hover {
            transform: translateY(-3px);
            box-shadow: var(--card-shadow-hover);
        }

        .status-pending {
            border-left-color: var(--accent-color);
        }

        .status-rejected {
            border-left-color: var(--primary-color);
        }

        .status-card h2 {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 1.4rem;
            margin-bottom: 15px;
        }

        .status-card p,
        .status-card ul li {
            color: var(--gray);
        }

        /* 搜索和过滤栏 */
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
            box-shadow: 0 0 0 0.2rem rgba(255, 107, 107, 0.25);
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
            font-size: 0.9rem;
            cursor: pointer;
            transition: all 0.3s;
        }

        .filter-btn:hover {
            background: var(--gray-light);
        }

        .filter-btn.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        .results-count {
            color: var(--gray);
            font-size: 0.9rem;
            white-space: nowrap;
        }

        /* 功能卡片 */
        .section-title {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 20px;
            color: var(--dark-color);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-title::after {
            content: '';
            flex: 1;
            height: 1px;
            background: var(--border);
            margin-left: 15px;
        }

        .function-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }

        .function-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: var(--card-shadow);
            transition: all 0.3s;
            border-top: 3px solid;
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .function-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--card-shadow-hover);
        }

        /* 为不同功能卡片分配新色系 */
        .function-card:nth-child(1) { border-top-color: var(--primary-color); }
        .function-card:nth-child(1) .function-icon { background: var(--primary-color); }

        .function-card:nth-child(2) { border-top-color: var(--secondary-color); }
        .function-card:nth-child(2) .function-icon { background: var(--secondary-color); }

        .function-card:nth-child(3) { border-top-color: var(--accent-color); }
        .function-card:nth-child(3) .function-icon { background: var(--accent-color); color: var(--dark-color); }

        .function-card-header {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }

        .function-icon {
            width: 50px;
            height: 50px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            font-size: 1.5rem;
            color: white;
        }

        .function-card h3 {
            font-size: 1.2rem;
            font-weight: 600;
            margin: 0;
        }

        .function-list {
            list-style: none;
            padding: 0;
            margin: 0;
            flex-grow: 1;
        }

        .function-list li {
            margin-bottom: 12px;
            padding-bottom: 12px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }

        .function-list li:last-child {
            margin-bottom: 0;
            padding-bottom: 0;
            border-bottom: none;
        }

        .function-link {
            display: flex;
            align-items: center;
            color: var(--dark-color);
            text-decoration: none;
            transition: all 0.2s;
            font-weight: 500;
        }

        .function-link:hover {
            color: var(--primary-color);
            transform: translateX(5px);
        }

        .function-link i {
            margin-right: 10px;
            color: var(--primary-color);
            width: 20px;
            text-align: center;
        }

        .link-description {
            display: block;
            font-size: 0.85rem;
            color: var(--gray);
            margin-top: 3px;
            margin-left: 30px;
        }

        /* 套餐展示样式 */
        .packages-section {
            margin-top: 30px;
        }

        .packages-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }

        .package-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            transition: all 0.3s;
            cursor: pointer;
        }

        .package-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--card-shadow-hover);
        }

        .package-img-container {
            height: 200px;
            overflow: hidden;
        }

        .package-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }

        .package-card:hover .package-img {
            transform: scale(1.05);
        }

        .package-info {
            padding: 20px;
        }

        .package-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 10px;
        }

        .package-name {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--dark-color);
            margin-bottom: 5px;
        }

        .package-price {
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--primary-color);
        }

        .package-details {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 15px;
        }

        .package-tag {
            background: var(--gray-light);
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            color: var(--gray);
        }

        .package-description {
            color: var(--gray);
            font-size: 0.9rem;
            line-height: 1.5;
            margin-bottom: 15px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .package-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid var(--border);
            padding-top: 15px;
        }

        .package-status {
            font-size: 0.85rem;
            padding: 4px 10px;
            border-radius: 4px;
            font-weight: 500;
        }

        .status-available {
            background: rgba(76, 217, 123, 0.2);
            color: var(--success);
        }

        .status-unavailable {
            background: rgba(255, 107, 107, 0.2);
            color: var(--primary-color);
        }

        .package-link {
            color: var(--primary-color);
            font-size: 0.9rem;
            font-weight: 500;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 5px;
            transition: all 0.2s;
        }

        .package-link:hover {
            color: var(--primary-light);
            gap: 8px;
        }

        /* 其他样式（modal、响应式等）保持不变，仅微调颜色 */
        .modal-content {
            border-radius: 12px;
            border: none;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
        }

        .modal-header {
            border-bottom: 1px solid var(--border);
            padding: 20px 25px;
        }

        .modal-body {
            padding: 25px;
        }

        .modal-footer {
            border-top: 1px solid var(--border);
            padding: 15px 25px;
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

        /* 响应式 & 动画保持不变 */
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
            .function-grid {
                grid-template-columns: 1fr;
            }
            .packages-grid {
                grid-template-columns: 1fr;
            }
            .section-title::after {
                display: none;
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

            /* 移动端搜索栏样式 */
            .filter-bar {
                flex-direction: column;
                align-items: stretch;
            }
            .search-box {
                min-width: 100%;
            }
            .filter-options {
                justify-content: center;
            }
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .function-card {
            animation: fadeIn 0.5s ease-out forwards;
            opacity: 0;
        }

        .package-card {
            animation: fadeIn 0.5s ease-out forwards;
            opacity: 0;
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

        /* 商家信息模态框样式 */
        .merchant-info-modal .modal-dialog {
            max-width: 800px;
        }

        .merchant-form-section {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: var(--card-shadow);
        }

        .section-header {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid var(--border);
        }

        .section-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: var(--primary-color);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            color: white;
            font-size: 1.2rem;
        }

        .section-title {
            font-size: 1.3rem;
            font-weight: 600;
            color: var(--dark-color);
            margin: 0;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            font-weight: 500;
            color: var(--dark-color);
            margin-bottom: 8px;
        }

        .form-control, .form-select {
            border-radius: 8px;
            border: 1px solid var(--border);
            padding: 10px 15px;
            transition: all 0.3s;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(255, 107, 107, 0.25);
        }

        .license-upload-area {
            border: 2px dashed var(--border);
            border-radius: 8px;
            padding: 30px;
            text-align: center;
            transition: all 0.3s;
            cursor: pointer;
        }
        .license-preview {
            max-width: 100%;
            max-height: 200px;
            border-radius: 8px;
            box-shadow: var(--card-shadow);
            margin-top: 15px;
            display: none;
        }

        .license-preview.show {
            display: block;
        }

        .business-hours-container {
            background: var(--gray-light);
            border-radius: 8px;
            padding: 20px;
        }

        .hours-input-group {
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .hours-input-group .form-control,
        .hours-input-group .form-select {
            flex: 1;
            min-width: 120px;
        }

        .hours-separator {
            color: var(--gray);
            font-weight: 500;
        }

        .btn-primary-custom {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            border: none;
            border-radius: 8px;
            padding: 12px 30px;
            font-weight: 500;
            color: white;
            transition: all 0.3s;
        }

        .btn-primary-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.4);
        }

        .btn-outline-custom {
            border: 1px solid var(--border);
            border-radius: 8px;
            padding: 12px 30px;
            font-weight: 500;
            color: var(--dark-color);
            transition: all 0.3s;
        }

        .btn-outline-custom:hover {
            border-color: var(--primary-color);
            color: var(--primary-color);
        }

        .status-rejected .action-btn {
            background: var(--primary-color);
            color: white;
            border: none;
            border-radius: 8px;
            padding: 12px 30px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
            margin-top: 15px;
        }

        .status-rejected .action-btn:hover {
            background: var(--primary-light);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.4);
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
                <a href="${pageContext.request.contextPath}/merchant/toMerchantMain" class="nav-link active" data-section="dashboard">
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
                <a href="${pageContext.request.contextPath}/merchant/logout" class="nav-link logout-link">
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
                <h1>商户中心</h1>
                <p>管理您的业务和客户预约</p>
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
                            <p>很抱歉，您的商户资料未通过审核。原因是：${sessionScope.m.reason_zjp}</p>
                            <p>请修改资料后重新提交审核</p>
                            <button class="action-btn" data-bs-toggle="modal" data-bs-target="#merchantInfoModal">
                                <i class="fas fa-edit me-2"></i>修改资料
                            </button>
                        </div>
                    </c:when>
                </c:choose>
            </div>

            <c:if test="${sessionScope.m.status_zjp eq '审核通过'}">
                <!-- 搜索和过滤栏 -->
                <div class="filter-bar">
                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <input type="text" class="form-control" placeholder="搜索套餐名称..." id="searchInput">
                    </div>

                    <div class="filter-options">
                        <button class="filter-btn active" data-filter="all">全部</button>
                        <button class="filter-btn" data-filter="mine">我的套餐</button> <!-- 新增按钮 -->
                        <c:forEach items="${styles}" var="style">
                            <button class="filter-btn" data-filter="${style.styleId_zjp}">${style.styleName_zjp}</button>
                        </c:forEach>
                    </div>

                    <div class="results-count">
                        共 <span id="totalCount">${fn:length(packages)}</span> 个套餐
                    </div>
                </div>

                <!-- 套餐展示区域 -->
                <div class="packages-section">
                    <h2 class="section-title">
                        <i class="fas fa-box-open"></i>套餐展示
                    </h2>

                    <c:choose>
                        <c:when test="${empty sessionScope.packages}">
                            <div class="status-card">
                                <h2><i class="fas fa-box-open"></i>暂无套餐</h2>
                                <p>您还没有创建任何套餐，请点击下方按钮创建您的第一个套餐。</p>
                                <a href="${pageContext.request.contextPath}/merchant/toAddPackeage" class="btn btn-primary mt-3">
                                    <i class="fas fa-plus-circle me-2"></i>创建套餐
                                </a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="packages-grid">
                                <c:forEach var="pkg" items="${sessionScope.packages}" varStatus="status">
                                    <c:set var="firstImage" value="${fn:split(pkg.sampleImages_zjp, ',')[0]}" />
                                    <div class="package-card"
                                         style="animation-delay: ${status.index * 0.1}s"
                                         data-package-name="${fn:toLowerCase(pkg.packageName_zjp)}"
                                         data-style-id="${pkg.styleId_zjp}"
                                         data-merchant-id="${pkg.merchantId_zjp}">
                                        <div class="package-img-container">
                                            <c:choose>
                                                <c:when test="${not empty firstImage}">
                                                    <img src="/${firstImage}" class="package-img" alt="${pkg.packageName_zjp}">
                                                </c:when>
                                                <c:otherwise>
                                                    <img src="/img/default-package.jpg" class="package-img" alt="默认套餐图片">
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="package-info">
                                            <div class="package-header">
                                                <div>
                                                    <h3 class="package-name">${pkg.packageName_zjp}</h3>
                                                    <div class="package-details">
                                                        <span class="package-tag">
                                                            <i class="fas fa-clock me-1"></i>${pkg.shootingDuration_zjp}分钟
                                                        </span>
                                                        <span class="package-tag">
                                                            <i class="fas fa-user me-1"></i>${pkg.personCount_zjp}人
                                                        </span>
                                                        <span class="package-tag">
                                                            <i class="fas fa-map-marker-alt me-1"></i>${pkg.scene_zjp}
                                                        </span>
                                                    </div>
                                                </div>
                                                <div class="package-price">¥${pkg.price_zjp}</div>
                                            </div>
                                            <p class="package-description">
                                                    ${pkg.containsContent_zjp}
                                            </p>
                                            <div class="package-footer">
                                                <span class="package-status ${pkg.status_zjp eq '上架' ? 'status-available' : 'status-unavailable'}">
                                                        ${pkg.status_zjp}
                                                </span>
                                                <a href="${pageContext.request.contextPath}/package/toMerchantMainDetail?packageId=${pkg.packageId_zjp}" class="package-link" onclick="event.stopPropagation()">
                                                    查看详情 <i class="fas fa-arrow-right"></i>
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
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

<!-- 商家信息修改模态框 -->
<div class="modal fade merchant-info-modal" id="merchantInfoModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">修改商户资料</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="merchantInfoForm" enctype="multipart/form-data">
                    <!-- 基本信息部分 -->
                    <div class="merchant-form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-user"></i>
                            </div>
                            <h3 class="section-title">基本信息</h3>
                        </div>
                        <div class="form-grid">
                            <div class="form-group">
                                <label class="form-label">商户名称</label>
                                <input type="text" class="form-control" name="merchantName_zjp"
                                       value="${sessionScope.m.merchantName_zjp}" required>
                            </div>
                            <div class="form-group">
                                <label class="form-label">联系电话</label>
                                <input type="tel" class="form-control" name="phone_zjp"
                                       value="${sessionScope.m.phone_zjp}" required>
                            </div>
                            <div class="form-group">
                                <label class="form-label">店铺名称</label>
                                <input type="text" class="form-control" name="shopName_zjp"
                                       value="${sessionScope.m.shopName_zjp}" required>
                            </div>
                            <div class="form-group">
                                <label class="form-label">性别</label>
                                <select class="form-select" name="gender_zjp">
                                    <option value="男" ${sessionScope.m.gender_zjp eq '男' ? 'selected' : ''}>男</option>
                                    <option value="女" ${sessionScope.m.gender_zjp eq '女' ? 'selected' : ''}>女</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <!-- 店铺地址部分 -->
                    <div class="merchant-form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-map-marker-alt"></i>
                            </div>
                            <h3 class="section-title">店铺地址</h3>
                        </div>
                        <div class="form-grid">
                            <div class="form-group">
                                <label class="form-label">省份</label>
                                <select class="form-select" id="province" name="province_zjp" onchange="getCity()">
                                    <option value="">请选择省份</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label class="form-label">城市</label>
                                <select class="form-select" id="city" name="city_zjp" onchange="getDistrict()" disabled>
                                    <option value="">请选择城市</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label class="form-label">区县</label>
                                <select class="form-select" id="district" name="district_zjp" disabled>
                                    <option value="">请选择区县</option>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="form-label">详细地址</label>
                            <input type="text" class="form-control" name="address_zjp"
                                   value="${sessionScope.m.address_zjp}" placeholder="请输入详细地址" required>
                        </div>
                    </div>

                    <!-- 营业时间部分 -->
                    <div class="merchant-form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-clock"></i>
                            </div>
                            <h3 class="section-title">营业时间</h3>
                        </div>
                        <div class="business-hours-container">
                            <div class="hours-input-group">
                                <select class="form-select" id="startDay" name="startDay">
                                    <option value="1">星期一</option>
                                    <option value="2">星期二</option>
                                    <option value="3">星期三</option>
                                    <option value="4">星期四</option>
                                    <option value="5">星期五</option>
                                    <option value="6">星期六</option>
                                    <option value="7">星期日</option>
                                </select>
                                <span class="hours-separator">至</span>
                                <select class="form-select" id="endDay" name="endDay">
                                    <option value="1">星期一</option>
                                    <option value="2">星期二</option>
                                    <option value="3">星期三</option>
                                    <option value="4">星期四</option>
                                    <option value="5">星期五</option>
                                    <option value="6">星期六</option>
                                    <option value="7">星期日</option>
                                </select>
                                <input type="time" class="form-control" id="openTime" name="openTime">
                                <span class="hours-separator">至</span>
                                <input type="time" class="form-control" id="closeTime" name="closeTime">
                            </div>
                        </div>
                    </div>

                    <!-- 店铺描述部分 -->
                    <div class="merchant-form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-file-alt"></i>
                            </div>
                            <h3 class="section-title">店铺描述</h3>
                        </div>
                        <div class="form-group">
                            <label class="form-label">店铺描述</label>
                            <textarea class="form-control" name="description_zjp" rows="4" placeholder="请描述您的店铺特色、服务理念等">${sessionScope.m.description_zjp}</textarea>
                        </div>
                    </div>

                    <!-- 营业执照部分 -->
                    <div class="merchant-form-section">
                        <div class="section-header">
                            <div class="section-icon">
                                <i class="fas fa-file-contract"></i>
                            </div>
                            <h3 class="section-title">营业执照</h3>
                        </div>

                        <!-- 原营业执照（只读显示） -->
                        <c:if test="${not empty sessionScope.m.businessLicense_zjp}">
                            <img src="${pageContext.request.contextPath}/${sessionScope.m.businessLicense_zjp}"
                                 class="license-preview show" id="licensePreview" alt="营业执照">
                        </c:if>

                        <!-- 新上传的营业执照预览（初始隐藏） -->
                        <img class="license-preview" id="licenseNewPreview" alt="新营业执照预览" style="display: none;">

                        <!-- 重新上传按钮 -->
                        <div class="mt-3">
                            <button type="button" class="btn btn-outline-custom" id="reuploadLicenseBtn">
                                <i class="fas fa-redo me-1"></i>重新上传营业执照
                            </button>
                            <input type="file" id="businessLicense" name="businessLicense"
                                   accept=".jpg,.jpeg,.png,.pdf" style="display: none;">
                        </div>

                        <!-- 可选：上传状态提示（如需要可保留，否则删除） -->
                        <div class="upload-status" id="licenseUploadStatus" style="margin-top: 8px;"></div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-custom" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary-custom" id="submitMerchantInfo">提交审核</button>
            </div>
        </div>
    </div>
</div>

<!-- 引入高德地图API -->
<script src="https://webapi.amap.com/maps?v=2.0&key=8bb817f193230a91c146fa19e5bc0faa"></script>
<script src="https://webapi.amap.com/ui/1.1/main.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        const status = '${sessionScope.m.status_zjp}';
        // 如果商户状态是"待处理"或"未通过"，则禁用所有侧边栏导航链接（除了"商户中心"和退出登录）
        if (status === '待处理' || status === '未通过') {
            const navLinks = document.querySelectorAll('.sidebar .nav-link');
            navLinks.forEach(link => {
                // 跳过退出登录链接
                if (link.classList.contains('logout-link')) {
                    return;
                }

                if (link.classList.contains('active')) {
                    link.setAttribute('href', 'javascript:void(0);');
                    link.style.pointerEvents = 'none';
                    link.style.opacity = '0.6';
                } else {
                    link.setAttribute('href', 'javascript:void(0);');
                    link.style.pointerEvents = 'none';
                    link.style.opacity = '0.5';
                    const lockIcon = document.createElement('i');
                    lockIcon.className = 'fas fa-lock ms-2';
                    lockIcon.style.fontSize = '0.8em';
                    lockIcon.style.color = 'rgba(255,255,255,0.7)';
                    link.appendChild(lockIcon);
                }
            });
        }

        // 功能区域切换
        const navLinks = document.querySelectorAll('.nav-link[data-section]:not(.dropdown-toggle)');
        const functionSections = document.querySelectorAll('.function-section');

        navLinks.forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();

                navLinks.forEach(navLink => navLink.classList.remove('active'));
                functionSections.forEach(section => section.classList.remove('active'));

                this.classList.add('active');
                const targetSection = this.getAttribute('data-section');
                document.getElementById(targetSection).classList.add('active');
            });
        });

        // 折叠菜单逻辑
        const collapsibleLinks = document.querySelectorAll('.collapsible');
        collapsibleLinks.forEach(link => {
            link.addEventListener('click', function(e) {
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

        if (avatarInput && uploadBtn) {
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

                xhr.upload.addEventListener('progress', function(e) {
                    if (e.lengthComputable) {
                        const percentComplete = (e.loaded / e.total) * 100;
                        uploadProgress.querySelector('.progress-bar').style.width = percentComplete + '%';
                    }
                });

                xhr.addEventListener('load', function() {
                    if (xhr.status === 200) {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            uploadStatus.textContent = response.message;
                            uploadStatus.className = 'upload-status success';

                            document.getElementById('userAvatar').src = response.avatarUrl;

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

                xhr.addEventListener('error', function() {
                    uploadStatus.textContent = '上传出错，请重试';
                    uploadStatus.className = 'upload-status error';
                    uploadProgress.classList.add('d-none');
                });

                xhr.open('POST', '${pageContext.request.contextPath}/merchant/uploadAvatar');
                xhr.send(formData);
            });
        }

        // 套餐搜索和过滤功能 - 只在审核通过且有套餐时初始化
        if (status === '审核通过' && ${not empty sessionScope.packages}) {
            const searchInput = document.getElementById('searchInput');
            const filterButtons = document.querySelectorAll('.filter-btn');
            const packageCards = document.querySelectorAll('.package-card');

            // 只有在元素都存在的情况下才初始化搜索功能
            if (searchInput && filterButtons.length > 0 && packageCards.length > 0) {
                updateVisibleCount();

                searchInput.addEventListener('input', function() {
                    const searchTerm = this.value.toLowerCase();
                    packageCards.forEach(card => {
                        const packageName = card.querySelector('.package-name')?.textContent.toLowerCase() || '';
                        const matchesSearch = packageName.includes(searchTerm);
                        const currentFilter = document.querySelector('.filter-btn.active')?.dataset.filter;
                        const styleMatch = currentFilter === 'all' || card.dataset.styleId === currentFilter;
                        card.style.display = (matchesSearch && styleMatch) ? '' : 'none';
                    });
                    updateVisibleCount();
                });

                filterButtons.forEach(button => {
                    button.addEventListener('click', function() {
                        const filter = this.dataset.filter;
                        filterButtons.forEach(btn => btn.classList.remove('active'));
                        this.classList.add('active');

                        const currentMerchantId = '${sessionScope.m.merchantId_zjp}';

                        packageCards.forEach(card => {
                            let show = false;

                            if (filter === 'all') {
                                show = true;
                            } else if (filter === 'mine') {
                                const pkgMerchantId = card.dataset.merchantId;
                                show = (pkgMerchantId == currentMerchantId);
                            } else {
                                show = (card.dataset.styleId === filter);
                            }

                            card.style.display = show ? '' : 'none';
                        });

                        const searchTerm = searchInput.value.toLowerCase();
                        if (searchTerm) {
                            packageCards.forEach(card => {
                                if (card.style.display !== 'none') {
                                    const packageName = card.querySelector('.package-name')?.textContent.toLowerCase() || '';
                                    const matchesSearch = packageName.includes(searchTerm);
                                    card.style.display = matchesSearch ? '' : 'none';
                                }
                            });
                        }

                        updateVisibleCount();
                    });
                });
            }
        }

        function updateVisibleCount() {
            const totalCountElement = document.getElementById('totalCount');
            if (!totalCountElement) return; // 如果元素不存在，直接返回

            const visibleItems = document.querySelectorAll('.package-card:not([style*="display: none"])').length;
            totalCountElement.textContent = visibleItems;
        }
        // ========== 新增：商家信息模态框功能 ==========
        const merchantInfoModal = document.getElementById('merchantInfoModal');
        if (merchantInfoModal) {
            // 初始化省份数据
            loadProvinceData();

            // 初始化营业时间
            initBusinessHours();

            // 营业执照上传功能
            initLicenseUpload();

            // 提交表单
            document.getElementById('submitMerchantInfo').addEventListener('click', submitMerchantInfo);
        }
    });

    // ========== 新增函数：初始化营业时间 ==========
    function initBusinessHours() {
        const businessHours = "${sessionScope.m.businessHours_zjp}";
        console.log("数据库营业时间:", businessHours);

        if (businessHours && businessHours.trim() !== '') {
            try {
                const [daysPart, timePart] = businessHours.split(' ');
                if (daysPart && timePart) {
                    const dayMapping = {
                        "星期一": "1", "星期二": "2", "星期三": "3",
                        "星期四": "4", "星期五": "5", "星期六": "6", "星期日": "7"
                    };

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

                    const [startTime, endTime] = timePart.split('-');
                    if (startTime && endTime) {
                        console.log("解析出的时间:", startTime, endTime);
                        document.getElementById('openTime').value = startTime;
                        document.getElementById('closeTime').value = endTime;
                    }
                }
            } catch (e) {
                console.error('解析营业时间出错:', e);
            }
        }
    }

    // ========== 新增函数：加载省份数据 ==========
    function loadProvinceData() {
        const existingProvince = "${sessionScope.m.province_zjp}";
        const existingCity = "${sessionScope.m.city_zjp}";
        const existingDistrict = "${sessionScope.m.district_zjp}";

        fetch("https://restapi.amap.com/v3/config/district?key=8bb817f193230a91c146fa19e5bc0faa&keywords=中国&subdistrict=1")
            .then(response => response.json())
            .then(data => {
                if (data.status === "1" && data.districts && data.districts.length > 0) {
                    const provinces = data.districts[0].districts;
                    const provinceSelect = document.getElementById('province');

                    provinces.forEach(function(province) {
                        const option = document.createElement('option');
                        option.value = province.name;
                        option.textContent = province.name;
                        provinceSelect.appendChild(option);
                    });

                    if (existingProvince) {
                        provinceSelect.value = existingProvince;
                        getCity();
                    }
                }
            })
            .catch(error => console.error('Error loading province data:', error));
    }

    // ========== 新增函数：根据省份获取城市 ==========
    function getCity() {
        const provinceName = document.getElementById('province').value;
        const citySelect = document.getElementById('city');
        const districtSelect = document.getElementById('district');
        const existingCity = "${sessionScope.m.city_zjp}";

        if (!provinceName) {
            citySelect.innerHTML = '<option value="">请选择城市</option>';
            citySelect.disabled = true;
            districtSelect.innerHTML = '<option value="">请选择区县</option>';
            districtSelect.disabled = true;
            return;
        }

        fetch("https://restapi.amap.com/v3/config/district?key=8bb817f193230a91c146fa19e5bc0faa&keywords=" +
            encodeURIComponent(provinceName) + "&subdistrict=1")
            .then(response => response.json())
            .then(data => {
                if (data.status === "1" && data.districts && data.districts.length > 0) {
                    const cities = data.districts[0].districts;
                    citySelect.innerHTML = '<option value="">请选择城市</option>';
                    citySelect.disabled = false;

                    if (cities && cities.length > 0) {
                        cities.forEach(function(city) {
                            const option = document.createElement('option');
                            option.value = city.name;
                            option.textContent = city.name;
                            citySelect.appendChild(option);
                        });
                    }

                    districtSelect.innerHTML = '<option value="">请选择区县</option>';
                    districtSelect.disabled = true;

                    if (existingCity) {
                        citySelect.value = existingCity;
                        getDistrict();
                    }
                }
            })
            .catch(error => console.error('Error loading city data:', error));
    }

    // ========== 新增函数：根据城市获取区县 ==========
    function getDistrict() {
        const cityName = document.getElementById('city').value;
        const districtSelect = document.getElementById('district');
        const existingDistrict = "${sessionScope.m.district_zjp}";

        if (!cityName) {
            districtSelect.innerHTML = '<option value="">请选择区县</option>';
            districtSelect.disabled = true;
            return;
        }

        fetch("https://restapi.amap.com/v3/config/district?key=8bb817f193230a91c146fa19e5bc0faa&keywords=" +
            encodeURIComponent(cityName) + "&subdistrict=1")
            .then(response => response.json())
            .then(data => {
                if (data.status === "1" && data.districts && data.districts.length > 0) {
                    const districts = data.districts[0].districts;
                    districtSelect.innerHTML = '<option value="">请选择区县</option>';
                    districtSelect.disabled = false;

                    if (districts && districts.length > 0) {
                        districts.forEach(function(district) {
                            const option = document.createElement('option');
                            option.value = district.name;
                            option.textContent = district.name;
                            districtSelect.appendChild(option);
                        });
                    } else {
                        const option = document.createElement('option');
                        option.value = cityName;
                        option.textContent = cityName;
                        districtSelect.appendChild(option);
                    }

                    if (existingDistrict) {
                        districtSelect.value = existingDistrict;
                    }
                }
            })
            .catch(error => console.error('Error loading district data:', error));
    }

    // ========== 新增函数：营业执照上传 ==========
    function initLicenseUpload() {
        const reuploadBtn = document.getElementById('reuploadLicenseBtn');
        const licenseInput = document.getElementById('businessLicense');
        const licenseNewPreview = document.getElementById('licenseNewPreview');
        const licenseUploadStatus = document.getElementById('licenseUploadStatus');

        // 点击"重新上传"按钮时触发文件选择
        reuploadBtn.addEventListener('click', function() {
            licenseInput.click();
        });

        licenseInput.addEventListener('change', function(e) {
            if (this.files.length > 0) {
                handleLicenseFile(this.files[0]);
            }
        });

        function handleLicenseFile(file) {
            if (file.size > 5 * 1024 * 1024) {
                licenseUploadStatus.textContent = '文件大小不能超过5MB';
                licenseUploadStatus.className = 'upload-status error';
                return;
            }

            if (!file.type.match('image.*') && file.type !== 'application/pdf') {
                licenseUploadStatus.textContent = '只支持 JPG、PNG、PDF 格式';
                licenseUploadStatus.className = 'upload-status error';
                return;
            }

            licenseUploadStatus.textContent = '文件已选择';
            licenseUploadStatus.className = 'upload-status success';

            if (file.type.match('image.*')) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    licenseNewPreview.src = e.target.result;
                    licenseNewPreview.style.display = 'inline-block'; // 并排显示
                };
                reader.readAsDataURL(file);
            } else {
                // 非图片文件（如 PDF）不显示预览
                licenseNewPreview.style.display = 'none';
                licenseUploadStatus.textContent += '（PDF 文件，无预览）';
            }
        }
    }

    // ========== 新增函数：提交商家信息 ==========
    function submitMerchantInfo() {
        const form = document.getElementById('merchantInfoForm');
        const formData = new FormData(form);

        const startDayText = document.getElementById('startDay').options[document.getElementById('startDay').selectedIndex].text;
        const endDayText = document.getElementById('endDay').options[document.getElementById('endDay').selectedIndex].text;
        const openTime = document.getElementById('openTime').value;
        const closeTime = document.getElementById('closeTime').value;

        formData.append('businessHours_zjp', `${startDayText}至${endDayText} ${openTime}-${closeTime}`);

        const submitBtn = document.getElementById('submitMerchantInfo');
        const originalText = submitBtn.innerHTML;
        submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>提交中...';
        submitBtn.disabled = true;

        fetch('${pageContext.request.contextPath}/merchant/updateMerchantInfo', {
            method: 'POST',
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    alert('资料提交成功，请等待审核');
                    location.reload();
                } else {
                    alert('提交失败: ' + data.message);
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('提交失败，请重试');
            })
            .finally(() => {
                submitBtn.innerHTML = originalText;
                submitBtn.disabled = false;
            });
    }
</script>
</body>
</html>