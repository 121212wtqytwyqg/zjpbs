<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html>
<head>
    <title>预约管理</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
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
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color));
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
            background: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            padding: 20px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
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
            border-radius: 8px;
            border: 1px solid var(--border);
            height: 42px;
        }

        .filter-options {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        .date-filter-container {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        #dateFilter {
            border-radius: 20px;
            border: 1px solid var(--border);
            padding: 8px 12px;
            height: 42px;
            min-width: 140px;
            font-size: 0.9rem;
        }

        #dateFilter:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(255, 107, 107, 0.25);
        }

        #clearDateBtn {
            background: transparent;
            border: 1px solid var(--border);
            color: var(--gray);
            padding: 8px 12px;
            border-radius: 50%;
            width: 42px;
            height: 42px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        #clearDateBtn:hover {
            background-color: var(--gray-light);
            color: var(--primary-color);
        }

        .filter-btn {
            padding: 8px 16px;
            border: 1px solid var(--border);
            background: white;
            border-radius: 20px;
            font-size: 0.9rem;
            cursor: pointer;
            transition: all 0.3s ease;
            color: var(--gray);
        }

        .filter-btn:hover {
            border-color: var(--primary-color);
            color: var(--primary-color);
        }

        .filter-btn.active {
            background: var(--primary-color);
            border-color: var(--primary-color);
            color: white;
        }

        .results-count {
            color: var(--gray);
            font-size: 0.9rem;
            white-space: nowrap;
        }

        /* 预约卡片容器 */
        .appointments-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(450px, 1fr));
            gap: 20px;
        }

        /* 预约卡片样式 */
        .appointment-card {
            background: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            padding: 20px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border-left: 4px solid var(--primary-color);
            display: flex;
            flex-direction: column;
            height: fit-content;
        }

        .appointment-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--card-shadow-hover);
        }

        .appointment-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }

        .appointment-id {
            font-weight: 600;
            color: var(--dark-color);
            font-size: 0.9rem;
        }

        .appointment-status {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
        }

        .status-pending {
            background-color: #fff3cd;
            color: #856404;
        }

        .status-confirmed {
            background-color: #d4edda;
            color: #155724;
        }

        .status-completed {
            background-color: #d1ecf1;
            color: #0c5460;
        }

        .status-cancelled {
            background-color: #f8d7da;
            color: #721c24;
        }

        .status-waiting-arrival {
            background-color: #e7f3ff;
            color: #004085;
        }

        .status-not-arrived {
            background-color: #f8f9fa;
            color: #6c757d;
        }

        .status-arrived {
            background-color: #d1ecf1;
            color: #0c5460;
        }

        .status-waiting-complete {
            background-color: #fff3cd;
            color: #856404;
        }

        .appointment-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            margin-bottom: 15px;
        }

        .detail-item {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .detail-label {
            font-weight: 600;
            color: var(--dark-color);
            min-width: 70px;
            font-size: 0.85rem;
        }

        .detail-value {
            color: #666;
            font-size: 0.85rem;
            white-space: normal; /* 允许内容换行 */
            word-break: break-all;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }

        .user-avatar-small {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
        }

        .user-name {
            font-weight: 600;
            font-size: 0.9rem;
        }

        .user-phone {
            color: #666;
            font-size: 0.8rem;
        }

        .action-buttons {
            display: flex;
            justify-content: flex-end;
            gap: 8px;
            margin-top: 15px;
        }

        .btn {
            padding: 6px 12px;
            border-radius: 6px;
            border: none;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 0.8rem;
        }

        .btn-confirm {
            background-color: #28a745;
            color: white;
        }

        .btn-confirm:hover {
            background-color: #218838;
        }

        .btn-reject {
            background-color: #dc3545;
            color: white;
        }

        .btn-reject:hover {
            background-color: #c82333;
        }

        .btn-complete {
            background-color: #17a2b8;
            color: white;
        }

        .btn-complete:hover {
            background-color: #138496;
        }

        .special-requests {
            margin-top: 15px;
            padding: 10px;
            background-color: #f8f9fa;
            border-radius: 6px;
            font-size: 0.85rem;
        }

        .requests-title {
            font-weight: 600;
            margin-bottom: 5px;
            font-size: 0.85rem;
        }

        .no-appointments {
            text-align: center;
            padding: 50px;
            color: #666;
            background: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            grid-column: 1 / -1;
        }

        .status-group {
            display: flex;
            gap: 6px; /* 两个状态标签之间的间距 */
            align-items: center;
        }

        .status-paid {
            background-color: #d4edda;
            color: #155724;
        }

        .status-partial {
            background-color: #fff3cd;
            color: #856404;
        }

        .no-appointments i {
            font-size: 3rem;
            color: #ddd;
            margin-bottom: 20px;
        }

        .package-info {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-top: 15px;
        }

        .package-image {
            width: 70px;
            height: 70px;
            border-radius: 8px;
            object-fit: cover;
        }

        .package-details {
            flex: 1;
        }

        .package-name {
            font-weight: 600;
            margin-bottom: 5px;
            font-size: 0.9rem;
        }

        .package-price {
            color: var(--primary-color);
            font-weight: 600;
            font-size: 0.85rem;
        }

        .package-details div {
            font-size: 0.8rem;
            color: #666;
        }

        /* 模态框样式 */
        .modal-header {
            border-bottom: none;
            padding-bottom: 0;
        }

        .modal-title {
            font-weight: 600;
            color: var(--dark-color);
        }

        .modal-footer {
            border-top: none;
            padding-top: 0;
        }

        .cancel-reason-textarea {
            min-height: 120px;
            border-radius: 8px;
            border: 1px solid #dee2e6;
            padding: 12px;
        }

        .cancel-reason-textarea:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(106, 17, 203, 0.25);
        }

        .form-text {
            font-size: 0.85rem;
            color: #6c757d;
        }

        .btn-close {
            background-size: 0.8rem;
        }

        .toast-container {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 1100;
        }

        /* 扫码核销相关样式 */
        .scan-btn {
            background-color: var(--secondary-color);
            color: white;
        }

        .scan-btn:hover {
            background-color: #3bb5ad;
        }

        #scanArea {
            position: relative;
        }

        .scan-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            border: 2px solid #007bff;
            box-shadow: 0 0 0 100vmax rgba(0, 0, 0, 0.5);
            pointer-events: none;
        }

        .scan-frame {
            width: 250px;
            height: 250px;
            border: 2px solid #28a745;
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% {
                border-color: #28a745;
            }
            50% {
                border-color: #20c997;
            }
            100% {
                border-color: #28a745;
            }
        }

        .appointment-info-card {
            text-align: left;
        }

        .info-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 5px;
            padding: 3px 0;
            border-bottom: 1px dashed #dee2e6;
        }

        .info-label {
            font-weight: 600;
            color: var(--dark-color);
        }

        .info-value {
            color: #666;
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

        /* 响应式 */
        @media (max-width: 1200px) {
            .appointments-grid {
                grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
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

            .appointments-grid {
                grid-template-columns: 1fr;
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

            .filter-bar {
                flex-direction: column;
                align-items: stretch;
                gap: 15px;
            }

            .filter-options {
                justify-content: center;
            }

            .results-count {
                text-align: center;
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

            .date-filter-container {
                width: 100%;
                justify-content: center;
                margin-top: 10px;
            }

            #dateFilter {
                flex: 1;
                min-width: auto;
            }
        }

        @media (max-width: 576px) {
            .appointments-grid {
                grid-template-columns: 1fr;
            }

            .appointment-card {
                padding: 15px;
            }

            .appointment-details {
                grid-template-columns: 1fr;
            }
            .filter-options {
                flex-direction: column;
                align-items: stretch;
            }

            .date-filter-container {
                order: 999; /* 放在最后 */
            }
        }

        /* 添加在现有的CSS样式中 */
        .text-sm {
            font-size: 0.875rem;
        }

        .alert h6 {
            margin-bottom: 0.5rem;
            font-weight: 600;
        }

        .alert p {
            margin-bottom: 0.25rem;
        }
        /* 聊天对话框样式 - 商家视角 */
        .chat-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1050;
            display: none;
        }

        .chat-overlay.active {
            display: block;
        }

        .chat-modal {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 400px;
            height: 600px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            z-index: 1051;
            display: none;
            flex-direction: column;
        }

        .chat-modal.active {
            display: flex;
        }

        .chat-header {
            padding: 15px 20px;
            border-bottom: 1px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color));
            color: white;
            border-radius: 12px 12px 0 0;
        }

        .chat-header h5 {
            margin: 0;
            font-size: 1.1rem;
        }

        .close-chat {
            background: none;
            border: none;
            color: white;
            font-size: 1.2rem;
            cursor: pointer;
            padding: 5px;
        }

        .chat-messages {
            flex: 1;
            padding: 15px;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .message {
            max-width: 80%;
            margin-bottom: 15px;
            padding: 10px 15px;
            border-radius: 18px;
            position: relative;
            word-wrap: break-word;
        }

        .message-sent {
            background-color: #007bff;
            color: white;
            margin-left: auto;
            border-bottom-right-radius: 5px;
        }

        .message-received {
            background-color: #d9fdd3;
            color: #333;
            border: 1px solid #e0e0e0;
            margin-right: auto;
            border-bottom-left-radius: 5px;
        }

        .message-time {
            font-size: 0.7rem;
            opacity: 0.7;
            margin-top: 5px;
            text-align: right;
        }

        .message-received .message-time {
            text-align: left;
        }

        .chat-input {
            padding: 15px;
            border-top: 1px solid #eee;
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .chat-input input {
            flex: 1;
            padding: 10px 15px;
            border: 1px solid #ddd;
            border-radius: 20px;
            outline: none;
        }

        .chat-input input:focus {
            border-color: var(--primary-color);
        }

        .chat-input button {
            background: var(--primary-color);
            color: white;
            border: none;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .file-input-wrapper {
            position: relative;
        }

        .file-input-wrapper input[type="file"] {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            opacity: 0;
            cursor: pointer;
        }

        .chat-upload-status {
            padding: 0 15px;
            font-size: 0.8rem;
            min-height: 20px;
        }

        .chat-upload-status.success {
            color: #28a745;
        }

        .chat-upload-status.error {
            color: #dc3545;
        }

        /* 聊天按钮样式 */
        .btn-chat {
            background-color: var(--secondary-color);
            color: white;
        }

        .btn-chat:hover {
            background-color: #3bb5ad;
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
                <a href="${pageContext.request.contextPath}/merchant/toMerchantMain" class="nav-link"
                   data-section="dashboard">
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
                <a href="${pageContext.request.contextPath}/appointment/showMerchantAappointment"
                   class="nav-link active">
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
                <h1>预约管理</h1>
                <p>管理您的客户预约</p>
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
                    <input type="text" class="form-control" placeholder="搜索用户、套餐或预约编号..." id="searchInput">
                </div>

                <div class="filter-options">
                    <button class="filter-btn active" data-filter="all">全部</button>
                    <button class="filter-btn" data-filter="待确认">待确认</button>
                    <button class="filter-btn" data-filter="待到达">待到达</button>
                    <button class="filter-btn" data-filter="待完成">待完成</button>
                    <button class="filter-btn" data-filter="已完成">已完成</button>
                    <button class="filter-btn" data-filter="已取消">已取消</button>
                    <button class="filter-btn" data-filter="未到达">未到达</button>
                    <!-- 添加日期筛选输入框 -->
                    <div class="date-filter-container" style="display: flex; align-items: center; gap: 5px;">
                        <input type="date" id="dateFilter" class="form-control form-control-sm"
                               style="width: 150px; height: 42px; border-radius: 20px;">
                        <button class="filter-btn" id="clearDateBtn" style="padding: 8px 12px;">
                            <i class="fas fa-times"></i>
                        </button>
                    </div>
                </div>

                <div class="results-count">
                    共 <span id="totalCount">${fn:length(appointments)}</span> 个预约
                </div>
            </div>

            <!-- 预约卡片网格容器 -->
            <div class="appointments-grid">
                <c:choose>
                    <c:when test="${not empty appointments}">
                        <c:forEach items="${appointments}" var="appointment">
                            <div class="appointment-card"
                                 data-status="${appointment.status_zjp}"
                                 data-appointment-id="${appointment.appointmentId_zjp}"
                                 data-user-id="${appointment.userId_zjp}"
                                 data-package-id="${appointment.packageId_zjp}"
                                 data-merchant-id="${sessionScope.m.merchantId_zjp}"
                                 data-appointment-time="${appointment.appointmentTime_zjp}"
                                 data-user-name="${user.userName_zjp}"
                                 data-package-name="${pkg.packageName_zjp}">
                                <div class="appointment-header">
                                    <span class="appointment-id">预约编号: #${appointment.appointmentId_zjp}</span>
                                    <span class="appointment-status
            <c:choose>
                <c:when test="${appointment.status_zjp == '待确认'}">status-pending</c:when>
                <c:when test="${appointment.status_zjp == '已完成'}">status-completed</c:when>
                <c:when test="${appointment.status_zjp == '已取消'}">status-cancelled</c:when>
                <c:when test="${appointment.status_zjp == '待到达'}">status-waiting-arrival</c:when>
                <c:when test="${appointment.status_zjp == '未到达'}">status-not-arrived</c:when>
                <c:when test="${appointment.status_zjp == '待完成'}">status-waiting-complete</c:when>
            </c:choose>">
                                            ${appointment.status_zjp}
                                    </span>
                                    <span class="appointment-status
            <c:choose>
                <c:when test="${appointment.paymentStatus_zjp == '已支付'}">status-paid</c:when>
                <c:when test="${appointment.paymentStatus_zjp == '部分支付'}">status-partial</c:when>
            </c:choose>">
                                            ${appointment.paymentStatus_zjp}
                                    </span>
                                </div>

                                <div class="appointment-details">
                                    <div class="detail-item">
                                        <span class="detail-label">预约时间:</span>
                                        <span class="detail-value">
                                                ${appointment.appointmentTime_zjp}
                                        </span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">拍摄场景:</span>
                                        <span class="detail-value">${appointment.scene_zjp}</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">拍摄地址:</span>
                                        <span class="detail-value">${appointment.address_zjp}</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">定金:</span>
                                        <span class="detail-value">¥${appointment.depositAmount_zjp}</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">总金额:</span>
                                        <span class="detail-value">¥${appointment.totalAmount_zjp}</span>
                                    </div>
                                    <!-- 显示实际应付金额（含额外费用） -->
                                    <c:set var="currentSelection" value="${null}"/>
                                    <c:forEach items="${selectPhotos}" var="selection">
                                        <c:if test="${selection.appointmentId_zjp == appointment.appointmentId_zjp}">
                                            <c:set var="currentSelection" value="${selection}"/>
                                        </c:if>
                                    </c:forEach>

                                    <c:if test="${not empty currentSelection && currentSelection.extraFee_zjp > 0}">
                                        <div class="detail-item">
                                            <span class="detail-label">实际应付:</span>
                                            <span class="detail-value">
            ¥${appointment.totalAmount_zjp + currentSelection.extraFee_zjp}
            <small style="color: var(--gray); font-size: 0.8rem;">
                (套餐: ¥${appointment.totalAmount_zjp} + 额外费用: ¥${currentSelection.extraFee_zjp})
            </small>
        </span>
                                        </div>
                                    </c:if>
                                    <div class="detail-item">
                                        <span class="detail-label">支付状态:</span>
                                        <span class="detail-value payment-status
                                            <c:if test="${appointment.paymentStatus_zjp == '已支付'}">payment-paid</c:if>
                                            <c:if test="${appointment.paymentStatus_zjp == '部分支付'}">payment-partial</c:if>">
                                                ${appointment.paymentStatus_zjp}
                                        </span>
                                    </div>
                                </div>

                                <c:set var="pkg" value="${null}"/>
                                <c:forEach items="${packageList}" var="packageItem">
                                    <c:if test="${packageItem.packageId_zjp == appointment.packageId_zjp}">
                                        <c:set var="pkg" value="${packageItem}"/>
                                    </c:if>
                                </c:forEach>

                                <c:if test="${not empty pkg}">
                                    <div class="package-info">
                                        <c:set var="firstImage" value="${fn:split(pkg.sampleImages_zjp, ',')[0]}"/>
                                        <img src="/${firstImage}" class="package-image" alt="${pkg.packageName_zjp}">
                                        <div class="package-details">
                                            <div class="package-name">${pkg.packageName_zjp}</div>
                                            <div>拍摄时长: ${pkg.shootingDuration_zjp}分钟</div>
                                            <div>适用人数: ${pkg.personCount_zjp}人</div>
                                            <div class="package-price">套餐价格: ¥${pkg.price_zjp}</div>
                                        </div>
                                    </div>
                                </c:if>

                                <c:set var="user" value="${null}"/>
                                <c:forEach items="${userList}" var="u">
                                    <c:if test="${u.userId_zjp == appointment.userId_zjp}">
                                        <c:set var="user" value="${u}"/>
                                    </c:if>
                                </c:forEach>
                                <c:if test="${appointment.status_zjp == '已取消' and not empty appointment.reason_zjp}">
                                    <div class="special-requests">
                                        <div class="requests-title">取消原因</div>
                                        <div>${appointment.reason_zjp}</div>
                                    </div>
                                </c:if>
                                <div class="user-info">
                                    <img src="${not empty user.avatarUrl_zjp?user.avatarUrl_zjp:'/img/photo53.jpg'}"
                                         alt="用户头像" class="user-avatar-small">
                                    <div>
                                        <div class="user-name">${user.userName_zjp}</div>
                                        <div class="user-phone">${user.phone_zjp}</div>
                                    </div>
                                </div>

                                <c:if test="${not empty appointment.specialRequests_zjp}">
                                    <div class="special-requests">
                                        <div class="requests-title">特殊需求:</div>
                                        <div>${appointment.specialRequests_zjp}</div>
                                    </div>
                                </c:if>

                                <div class="action-buttons">
                                    <!-- 聊天按钮 -->
                                    <button class="btn btn-chat"
                                            onclick="openChat('${appointment.userId_zjp}', '${user.userName_zjp}', '${not empty user.avatarUrl_zjp?user.avatarUrl_zjp:'/img/photo53.jpg'}')">
                                        <i class="fas fa-comments"></i> 联系用户
                                    </button>

                                    <c:if test="${appointment.status_zjp != '已完成' && appointment.status_zjp != '已取消' && appointment.status_zjp != '未到达'}">
                                        <c:choose>
                                            <c:when test="${appointment.status_zjp == '待确认'}">
                                                <button class="btn btn-confirm"
                                                        data-action="confirm"
                                                        data-appointment-id="${appointment.appointmentId_zjp}">
                                                    <i class="fas fa-check"></i> 确认预约
                                                </button>
                                                <button class="btn btn-reject reject-btn"
                                                        data-appointment-id="${appointment.appointmentId_zjp}">
                                                    <i class="fas fa-times"></i> 拒绝预约
                                                </button>
                                            </c:when>
                                            <c:when test="${appointment.status_zjp == '待到达'}">
                                                <!-- 添加扫码核销按钮 -->
                                                <button class="btn scan-btn"
                                                        data-appointment-id="${appointment.appointmentId_zjp}">
                                                    <i class="fas fa-qrcode"></i> 扫码核销
                                                </button>
                                                <button class="btn btn-reject"
                                                        data-action="not-arrived"
                                                        data-appointment-id="${appointment.appointmentId_zjp}">
                                                    <i class="fas fa-times"></i> 未到达
                                                </button>
                                                <button class="btn btn-reject reject-btn"
                                                        data-appointment-id="${appointment.appointmentId_zjp}">
                                                    <i class="fas fa-times"></i> 取消预约
                                                </button>
                                            </c:when>
                                        </c:choose>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="no-appointments">
                            <i class="fas fa-calendar-times"></i>
                            <h3>暂无预约记录</h3>
                            <p>当前没有客户预约您的套餐服务</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<!-- 拒绝预约模态框 -->
<div class="modal fade" id="rejectModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-exclamation-triangle me-2"></i>拒绝预约</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="rejectForm">
                    <input type="hidden" id="rejectAppointmentId" name="appointmentId">
                    <div class="mb-3">
                        <label for="rejectReason" class="form-label">拒绝原因 <span class="text-danger">*</span></label>
                        <textarea class="form-control cancel-reason-textarea" id="rejectReason" name="rejectReason"
                                  rows="4" placeholder="请详细说明拒绝该预约的原因..." required></textarea>
                        <div class="form-text">请提供具体原因，这将发送给客户</div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-1"></i>取消
                </button>
                <button type="button" class="btn btn-danger" id="confirmRejectBtn">
                    <i class="fas fa-ban me-1"></i>确认拒绝
                </button>
            </div>
        </div>
    </div>
</div>

<!-- 扫码核销模态框 -->
<div class="modal fade" id="scanModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-qrcode me-2"></i>扫码核销</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="text-center">
                    <div id="scanArea" class="mb-3">
                        <video id="scannerVideo" width="100%" height="300"
                               style="border: 2px solid #dee2e6; border-radius: 8px;"></video>
                        <canvas id="scanCanvas" style="display: none;"></canvas>
                    </div>
                    <div id="scanResult" class="alert" style="display: none;"></div>
                    <div class="mb-3">
                        <button type="button" class="btn btn-outline-primary" id="switchCameraBtn">
                            <i class="fas fa-camera"></i> 切换摄像头
                        </button>
                        <button type="button" class="btn btn-outline-secondary" id="toggleFlashBtn">
                            <i class="fas fa-lightbulb"></i> 打开闪光灯
                        </button>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-1"></i>关闭
                </button>
                <button type="button" class="btn btn-success" id="confirmCheckInBtn" style="display: none;">
                    <i class="fas fa-check-circle me-1"></i>确认核销
                </button>
            </div>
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
                    <img id="avatarPreview"
                         src="${empty sessionScope.m.avatarUrl_zjp ? '/img/photo119.jpg' : sessionScope.m.avatarUrl_zjp}"
                         alt="头像预览" class="avatar-preview">

                    <label for="avatarInput" class="avatar-upload-btn">
                        <i class="fas fa-upload me-2"></i>选择图片
                    </label>
                    <input type="file" id="avatarInput" accept="image/*" style="display: none;">

                    <div class="avatar-upload-info">
                        支持 JPG、PNG 格式，文件大小不超过 2MB
                    </div>

                    <div class="progress d-none" id="uploadProgress"
                         style="height: 10px; margin-top: 15px; width: 100%;">
                        <div class="progress-bar" role="progressbar"
                             style="width: 0%; background-color: var(--primary-color);"></div>
                    </div>

                    <div class="upload-status" id="uploadStatus"></div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal"
                        style="background: var(--gray); border: none; padding: 8px 16px; border-radius: 6px;">取消
                </button>
                <button type="button" class="btn btn-primary" id="uploadAvatarBtn"
                        style="background: var(--primary-color); border: none; padding: 8px 16px; border-radius: 6px;">
                    上传头像
                </button>
            </div>
        </div>
    </div>
</div>

<!-- 商家视角聊天对话框 -->
<div class="chat-overlay" id="merchantChatOverlay"></div>
<div class="chat-modal" id="merchantChatModal">
    <div class="chat-header">
        <h5 id="merchantChatUserName">用户名称</h5>
        <button class="close-chat" onclick="closeMerchantChat()">
            <i class="fas fa-times"></i>
        </button>
    </div>
    <div class="chat-messages" id="merchantChatMessages">
        <div class="text-center text-muted py-4">加载历史消息...</div>
    </div>
    <div class="chat-upload-status" id="merchantChatUploadStatus"></div>
    <div class="chat-input">
        <input type="text" id="merchantChatMessageInput" placeholder="输入消息..." onkeypress="handleMerchantChatKeyPress(event)">
        <div class="file-input-wrapper">
            <button type="button" class="btn btn-outline-secondary">
                <i class="fas fa-paperclip"></i>
            </button>
            <input type="file" id="merchantChatFileInput" accept="image/*,.pdf,.doc,.docx,.zip" onchange="sendMerchantChatFile()">
        </div>
        <button onclick="sendMerchantChatMessage()">
            <i class="fas fa-paper-plane"></i>
        </button>
    </div>
</div>
<!-- Toast消息容器 -->
<div class="toast-container"></div>

<script src="https://unpkg.com/@zxing/library@latest"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    // ========== 商家视角聊天功能 ==========
    let currentChatUserId = null;
    let currentMerchantId = ${m.merchantId_zjp};

    // 打开聊天对话框 - 商家视角
    function openChat(userId, userName, avatarUrl) {
        currentChatUserId = userId;
        document.getElementById('merchantChatUserName').textContent = userName;
        document.getElementById('merchantChatOverlay').classList.add('active');
        document.getElementById('merchantChatModal').classList.add('active');

        // 加载历史消息
        loadMerchantChatHistory(userId);
    }

    // 关闭聊天对话框
    function closeMerchantChat() {
        document.getElementById('merchantChatOverlay').classList.remove('active');
        document.getElementById('merchantChatModal').classList.remove('active');
        currentChatUserId = null;
    }

    // 加载聊天历史 - 商家视角
    function loadMerchantChatHistory(userId) {
        const messagesContainer = document.getElementById('merchantChatMessages');

        // 使用AJAX获取历史消息
        fetch('${pageContext.request.contextPath}/messages/getMessageHistory?' + new URLSearchParams({
            senderId: userId,
            receiverId: currentMerchantId,
            senderType: 'user',
            receiverType: 'merchant'
        }))
            .then(response => response.json())
            .then(data => {
                renderMerchantMessages(data);
            })
            .catch(error => {
                console.error('加载消息失败:', error);
                messagesContainer.innerHTML = '<div class="text-center text-danger">加载消息失败</div>';
            });
    }

    // 渲染消息 - 商家视角
    function renderMerchantMessages(msgList) {
        const messagesContainer = document.getElementById('merchantChatMessages');
        messagesContainer.innerHTML = '';

        if (!msgList || msgList.length === 0) {
            messagesContainer.innerHTML = '<div class="text-center text-muted py-4">暂无消息记录</div>';
            return;
        }

        msgList.forEach(msg => {
            // 判断消息发送者：商家发送的消息靠右，用户发送的消息靠左
            const isMerchantSender = (msg.senderId_zjp == currentMerchantId && msg.senderType_zjp === 'merchant');
            console.log('消息详情:', {
                senderId: msg.senderId_zjp,
                senderType: msg.senderType_zjp,
                currentMerchantId: currentMerchantId,
                isMerchantSender: isMerchantSender,
                message: msg.message_zjp
            });

            const messageDiv = document.createElement('div');

            // 修复：确保正确应用样式类
            if (isMerchantSender) {
                messageDiv.className = 'message message-sent';
            } else {
                messageDiv.className = 'message message-received';
            }

            // 消息内容处理
            const messageText = msg.message_zjp || '';
            if (messageText.match(/\.(jpeg|jpg|png|gif|bmp|webp)$/i)) {
                // 图片消息
                const img = document.createElement('img');
                img.src = messageText;
                img.alt = '图片';
                img.style.maxWidth = '200px';
                img.style.borderRadius = '8px';
                img.style.cursor = 'pointer';
                img.onclick = () => window.open(messageText, '_blank');
                messageDiv.appendChild(img);
            } else if (messageText.match(/\.(pdf|doc|docx|zip|rar|txt|xls|xlsx)$/i)) {
                // 文件消息
                let fileName = getFileNameFromUrl(messageText);

                const fileContainer = document.createElement('div');
                fileContainer.style.cssText = `
                background-color: ${isMerchantSender ? 'rgba(255,255,255,0.2)' : '#e0e0e0'};
                border-radius: 10px;
                padding: 10px 12px;
                max-width: 250px;
                word-break: break-all;
                display: inline-block;
            `;

                const fileLink = document.createElement('a');
                fileLink.href = messageText;
                fileLink.target = '_blank';
                fileLink.download = fileName;
                fileLink.style.cssText = 'text-decoration: none; display: flex; align-items: center; color: inherit;';

                const fileIcon = document.createElement('i');
                fileIcon.className = 'fas fa-file me-2';
                fileIcon.style.color = isMerchantSender ? 'white' : '#555';

                const fileNameSpan = document.createElement('span');
                fileNameSpan.textContent = fileName;
                fileNameSpan.style.cssText = `color: ${isMerchantSender ? 'white' : '#333'}; font-size: 0.95em;`;

                fileLink.appendChild(fileIcon);
                fileLink.appendChild(fileNameSpan);
                fileContainer.appendChild(fileLink);
                messageDiv.appendChild(fileContainer);
            } else {
                // 文本消息
                messageDiv.textContent = messageText;
            }

            // 添加时间
            const timeDiv = document.createElement('div');
            timeDiv.className = 'message-time';
            timeDiv.textContent = formatChatTime(msg.createdTime_zjp);
            messageDiv.appendChild(timeDiv);

            messagesContainer.appendChild(messageDiv);
        });

        // 滚动到底部
        messagesContainer.scrollTop = messagesContainer.scrollHeight;
    }

    // 发送消息 - 商家视角
    function sendMerchantChatMessage() {
        const input = document.getElementById('merchantChatMessageInput');
        const text = input.value.trim();

        if (!currentChatUserId || !text) return;

        fetch('${pageContext.request.contextPath}/messages/sendMessage', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: new URLSearchParams({
                senderId: currentMerchantId,
                senderType: 'merchant',
                receiverId: currentChatUserId,
                receiverType: 'user',
                message: text
            })
        })
            .then(response => {
                if (response.ok) {
                    input.value = '';
                    loadMerchantChatHistory(currentChatUserId);
                } else {
                    alert('发送消息失败');
                }
            })
            .catch(error => {
                console.error('发送消息失败:', error);
                alert('发送消息失败');
            });
    }

    // 发送文件 - 商家视角
    function sendMerchantChatFile() {
        const fileInput = document.getElementById('merchantChatFileInput');
        const file = fileInput.files[0];
        const statusDiv = document.getElementById('merchantChatUploadStatus');

        if (!file || !currentChatUserId) return;

        statusDiv.textContent = '上传中...';
        statusDiv.className = 'chat-upload-status';

        const formData = new FormData();
        formData.append('file', file);
        formData.append('senderId', currentMerchantId);
        formData.append('senderType', 'merchant');
        formData.append('receiverId', currentChatUserId);
        formData.append('receiverType', 'user');

        fetch('${pageContext.request.contextPath}/messages/uploadMessageFile', {
            method: 'POST',
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    statusDiv.textContent = '上传成功';
                    statusDiv.className = 'chat-upload-status success';
                    loadMerchantChatHistory(currentChatUserId);
                    setTimeout(() => {
                        statusDiv.textContent = '';
                        statusDiv.className = 'chat-upload-status';
                    }, 2000);
                } else {
                    statusDiv.textContent = '上传失败: ' + (data.message || '未知错误');
                    statusDiv.className = 'chat-upload-status error';
                }
            })
            .catch(error => {
                console.error('上传文件失败:', error);
                statusDiv.textContent = '上传失败';
                statusDiv.className = 'chat-upload-status error';
            });

        fileInput.value = '';
    }

    // 辅助函数
    function formatChatTime(timestamp) {
        const date = new Date(timestamp);
        return date.toLocaleDateString() + ' ' + date.toLocaleTimeString([], {hour: '2-digit', minute:'2-digit'});
    }

    function getFileNameFromUrl(url) {
        return url.substring(url.lastIndexOf('/') + 1);
    }

    function handleMerchantChatKeyPress(event) {
        if (event.key === 'Enter' && !event.shiftKey) {
            event.preventDefault();
            sendMerchantChatMessage();
        }
    }

    // 点击遮罩层关闭聊天框
    document.getElementById('merchantChatOverlay').addEventListener('click', function(e) {
        if (e.target === this) {
            closeMerchantChat();
        }
    });


    $(document).ready(function () {
        // ========== 搜索和过滤功能 ==========
        const searchInput = document.getElementById('searchInput');
        const filterButtons = document.querySelectorAll('.filter-btn');
        const appointmentCards = document.querySelectorAll('.appointment-card');

        // 初始化计数
        updateVisibleCount();

        // 搜索功能
        searchInput.addEventListener('input', function () {
            const searchTerm = this.value.toLowerCase();

            appointmentCards.forEach(card => {
                const appointmentId = card.querySelector('.appointment-id')?.textContent.toLowerCase() || '';
                const userName = card.querySelector('.user-name')?.textContent.toLowerCase() || '';
                const packageName = card.querySelector('.package-name')?.textContent.toLowerCase() || '';
                const userPhone = card.querySelector('.user-phone')?.textContent.toLowerCase() || '';

                const matchesSearch = appointmentId.includes(searchTerm) ||
                    userName.includes(searchTerm) ||
                    packageName.includes(searchTerm) ||
                    userPhone.includes(searchTerm);

                // 如果当前项已经通过状态过滤隐藏，不要显示它
                const currentFilter = document.querySelector('.filter-btn.active')?.dataset.filter;
                const statusMatch = currentFilter === 'all' || card.dataset.status === currentFilter;

                card.style.display = (matchesSearch && statusMatch) ? '' : 'none';
            });

            updateVisibleCount();
        });

// 获取日期筛选输入框
        const dateFilter = document.getElementById('dateFilter');
        const clearDateBtn = document.getElementById('clearDateBtn');

// 过滤按钮功能
        filterButtons.forEach(button => {
            button.addEventListener('click', function () {
                const filter = this.dataset.filter;

                // 更新按钮激活状态
                filterButtons.forEach(btn => btn.classList.remove('active'));
                this.classList.add('active');

                // 清除日期筛选
                dateFilter.value = '';

                // 应用状态过滤
                applyStatusFilter(filter);

                // 如果搜索框有内容，需要同时应用搜索过滤
                const searchTerm = searchInput.value.toLowerCase();
                if (searchTerm) {
                    appointmentCards.forEach(card => {
                        if (card.style.display !== 'none') {
                            const appointmentId = card.querySelector('.appointment-id')?.textContent.toLowerCase() || '';
                            const userName = card.querySelector('.user-name')?.textContent.toLowerCase() || '';
                            const packageName = card.querySelector('.package-name')?.textContent.toLowerCase() || '';
                            const userPhone = card.querySelector('.user-phone')?.textContent.toLowerCase() || '';

                            const matchesSearch = appointmentId.includes(searchTerm) ||
                                userName.includes(searchTerm) ||
                                packageName.includes(searchTerm) ||
                                userPhone.includes(searchTerm);
                            card.style.display = matchesSearch ? '' : 'none';
                        }
                    });
                }

                updateVisibleCount();
            });
        });

// 日期筛选功能
        dateFilter.addEventListener('change', function() {
            const selectedDate = this.value;

            if (!selectedDate) {
                // 如果清空了日期，显示所有卡片
                appointmentCards.forEach(card => card.style.display = '');
                updateVisibleCount();
                return;
            }

            // 移除状态按钮的激活状态
            filterButtons.forEach(btn => btn.classList.remove('active'));

            // 应用日期筛选
            appointmentCards.forEach(card => {
                const appointmentDateElement = card.querySelector('.detail-item:nth-child(1) .detail-value');
                const appointmentDateStr = appointmentDateElement?.textContent.trim();

                if (appointmentDateStr) {
                    // 转换预约时间为日期格式进行比较
                    const appointmentDate = parseAppointmentDate(appointmentDateStr);
                    const selectedDateObj = new Date(selectedDate);

                    // 比较日期部分（忽略时间）
                    const isSameDate = appointmentDate &&
                        appointmentDate.getFullYear() === selectedDateObj.getFullYear() &&
                        appointmentDate.getMonth() === selectedDateObj.getMonth() &&
                        appointmentDate.getDate() === selectedDateObj.getDate();

                    card.style.display = isSameDate ? '' : 'none';
                } else {
                    card.style.display = 'none';
                }
            });

            updateVisibleCount();
        });

// 清除日期筛选按钮
        clearDateBtn.addEventListener('click', function() {
            dateFilter.value = '';

            // 应用当前激活的状态筛选
            const activeFilterBtn = document.querySelector('.filter-btn.active');
            if (activeFilterBtn) {
                applyStatusFilter(activeFilterBtn.dataset.filter);
            } else {
                appointmentCards.forEach(card => card.style.display = '');
            }

            updateVisibleCount();
        });

// 应用状态筛选的通用函数
        function applyStatusFilter(filter) {
            appointmentCards.forEach(card => {
                if (filter === 'all') {
                    card.style.display = '';
                } else {
                    const status = card.dataset.status;
                    card.style.display = status === filter ? '' : 'none';
                }
            });
        }

// 解析预约日期时间的辅助函数
        function parseAppointmentDate(dateStr) {
            if (!dateStr) return null;

            try {
                // 移除可能存在的换行和多余空格
                dateStr = dateStr.replace(/\s+/g, ' ').trim();

                // 尝试多种日期格式
                let date;

                // 格式1: 2024-01-15 14:30:00
                if (dateStr.match(/^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$/)) {
                    date = new Date(dateStr.replace(' ', 'T'));
                }
                // 格式2: 2024-01-15 14:30
                else if (dateStr.match(/^\d{4}-\d{2}-\d{2} \d{2}:\d{2}$/)) {
                    date = new Date(dateStr.replace(' ', 'T') + ':00');
                }
                // 格式3: 2024/01/15 14:30:00
                else if (dateStr.match(/^\d{4}\/\d{2}\/\d{2} \d{2}:\d{2}:\d{2}$/)) {
                    date = new Date(dateStr.replace(/\//g, '-').replace(' ', 'T'));
                }
                // 格式4: 2024年01月15日 14:30
                else if (dateStr.match(/^\d{4}年\d{2}月\d{2}日 \d{2}:\d{2}$/)) {
                    const cleaned = dateStr.replace(/[年月日]/g, '-').replace(' ', 'T') + ':00';
                    date = new Date(cleaned);
                }
                // 其他格式尝试直接解析
                else {
                    date = new Date(dateStr);
                }

                return isNaN(date.getTime()) ? null : date;

            } catch (error) {
                console.error('解析日期失败:', dateStr, error);
                return null;
            }
        }

        function updateVisibleCount() {
            const visibleItems = document.querySelectorAll('.appointment-card:not([style*="display: none"])').length;
            document.getElementById('totalCount').textContent = visibleItems;
        }

        // ========== 折叠菜单逻辑 ==========
        const collapsibleLinks = document.querySelectorAll('.collapsible');
        collapsibleLinks.forEach(link => {
            link.addEventListener('click', function (e) {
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

        // ========== 头像上传功能 ==========
        const avatarInput = document.getElementById('avatarInput');
        const avatarPreview = document.getElementById('avatarPreview');
        const uploadBtn = document.getElementById('uploadAvatarBtn');
        const uploadStatus = document.getElementById('uploadStatus');
        const uploadProgress = document.getElementById('uploadProgress');

        // 点击头像预览
        avatarInput.addEventListener('change', function (e) {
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
                reader.onload = function (e) {
                    avatarPreview.src = e.target.result;
                    uploadStatus.textContent = '图片已选择，点击上传按钮进行上传';
                    uploadStatus.className = 'upload-status info';
                };
                reader.readAsDataURL(file);
            }
        });

        // 上传头像
        uploadBtn.addEventListener('click', function () {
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
            xhr.upload.addEventListener('progress', function (e) {
                if (e.lengthComputable) {
                    const percentComplete = (e.loaded / e.total) * 100;
                    uploadProgress.querySelector('.progress-bar').style.width = percentComplete + '%';
                }
            });

            // 上传完成
            xhr.addEventListener('load', function () {
                if (xhr.status === 200) {
                    const response = JSON.parse(xhr.responseText);
                    if (response.success) {
                        uploadStatus.textContent = response.message;
                        uploadStatus.className = 'upload-status success';

                        // 更新页面上的头像
                        document.getElementById('userAvatar').src = response.avatarUrl;

                        // 3秒后关闭模态框
                        setTimeout(function () {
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
            xhr.addEventListener('error', function () {
                uploadStatus.textContent = '上传出错，请重试';
                uploadStatus.className = 'upload-status error';
                uploadProgress.classList.add('d-none');
            });

            xhr.open('POST', '${pageContext.request.contextPath}/merchant/uploadAvatar');
            xhr.send(formData);
        });

        // ========== 拒绝预约功能 ==========
        $('.reject-btn').on('click', function () {
            var appointmentId = $(this).data('appointment-id');
            $('#rejectAppointmentId').val(appointmentId);
            $('#rejectReason').val('');
            var rejectModal = new bootstrap.Modal(document.getElementById('rejectModal'));
            rejectModal.show();
        });

        $('#confirmRejectBtn').on('click', function () {
            var appointmentId = $('#rejectAppointmentId').val();
            var cancelReason = $('#rejectReason').val().trim();

            if (!cancelReason) {
                showToast('请输入拒绝原因', 'danger');
                return;
            }

            $.ajax({
                url: '${pageContext.request.contextPath}/appointment/cancel',
                type: 'POST',
                contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
                data: {
                    appointmentId: appointmentId,
                    cancelReason: cancelReason
                },
                success: function (response) {
                    if (response.success) {
                        var rejectModal = bootstrap.Modal.getInstance(document.getElementById('rejectModal'));
                        rejectModal.hide();
                        showToast(response.message, 'success');
                        setTimeout(function () {
                            location.reload();
                        }, 1500);
                    } else {
                        showToast(response.message, 'danger');
                    }
                },
                error: function (xhr) {
                    showToast('系统错误: ' + xhr.responseText, 'danger');
                }
            });
        });

        // ========== 状态更新功能 ==========
        $(document).on('click', '.action-buttons .btn', function (e) {
            e.preventDefault();
            e.stopPropagation();

            const $btn = $(this);
            const appointmentId = $btn.data('appointment-id');
            const action = $btn.data('action');

            if (!appointmentId) {
                showToast('无法获取预约ID', 'danger');
                return;
            }

            // 根据 action 类型执行不同逻辑
            switch (action) {
                case 'reject':
                    // 直接打开拒绝模态框，不弹 SweetAlert
                    $('#rejectAppointmentId').val(appointmentId);
                    $('#rejectReason').val('');
                    const rejectModal = new bootstrap.Modal(document.getElementById('rejectModal'));
                    rejectModal.show();
                    break;

                case 'confirm':
                    showConfirmDialog(appointmentId, '待到达', '确认预约？此操作将生成核销二维码。');
                    break;

                case 'not-arrived':
                    showConfirmDialog(appointmentId, '未到达', '确认客户未到达？');
                    break;

                default:
                    showToast('未知操作', 'warning');
            }
        });

// 通用确认对话框（用于非拒绝操作）
        function showConfirmDialog(appointmentId, targetStatus, message) {
            Swal.fire({
                title: '确认操作',
                text: message,
                icon: 'question',
                showCancelButton: true,
                confirmButtonText: '确定',
                cancelButtonText: '取消',
                confirmButtonColor: '#0d6efd'
            }).then((result) => {
                if (result.isConfirmed) {
                    // 其他状态走 updateStatusWithQRCode
                    if (targetStatus === '待到达') {
                        getAppointmentDetails(appointmentId).then(appointmentData => {
                            generateQRCode(appointmentData).then(qrCodeData => {
                                updateStatusWithQRCode(appointmentId, targetStatus, qrCodeData);
                            }).catch(error => {
                                console.error('二维码生成失败:', error);
                                Swal.fire('错误', '二维码生成失败，请重试', 'error');
                            });
                        }).catch(error => {
                            // 即使详情获取失败，也允许更新状态（不带二维码）
                            updateStatusWithQRCode(appointmentId, targetStatus, null);
                        });
                    } else {
                        updateStatusWithQRCode(appointmentId, targetStatus, null);
                    }
                }
            });
        }

        // 获取预约详细信息
        function getAppointmentDetails(appointmentId) {
            return new Promise((resolve, reject) => {
                $.ajax({
                    url: '${pageContext.request.contextPath}/appointment/getAppointmentDetails',
                    type: 'GET',
                    data: {appointmentId: appointmentId},
                    success: function (response) {
                        if (response.success) {
                            resolve(response.data);
                        } else {
                            reject(new Error(response.message));
                        }
                    },
                    error: function (xhr) {
                        reject(new Error('获取预约详情失败'));
                    }
                });
            });
        }

        // 生成二维码
        function generateQRCode(appointmentData) {
            return new Promise((resolve, reject) => {
                try {
                    // 计算过期时间（预约时间 + 30分钟）
                    const appointmentTime = new Date(appointmentData.appointmentTime_zjp);
                    const expiryTime = new Date(appointmentTime.getTime() + 30 * 60 * 1000); // 30分钟

                    // 构建二维码数据对象
                    const qrData = {
                        appointmentId: appointmentData.appointmentId_zjp,
                        userId: appointmentData.userId_zjp,
                        packageId: appointmentData.packageId_zjp,
                        merchantId: appointmentData.merchantId_zjp,
                        appointmentTime: appointmentData.appointmentTime_zjp,
                        expiryTime: expiryTime.toISOString(),
                        timestamp: new Date().toISOString()
                    };

                    // 将数据转换为JSON字符串
                    const qrDataString = JSON.stringify(qrData);

                    // 使用ZXing生成二维码
                    const codeWriter = new ZXing.BrowserQRCodeSvgWriter();
                    const svgElement = codeWriter.write(qrDataString, 300, 300);

                    // 将SVG转换为Data URL
                    const svgString = new XMLSerializer().serializeToString(svgElement);
                    const dataUrl = 'data:image/svg+xml;base64,' + btoa(unescape(encodeURIComponent(svgString)));

                    resolve({
                        qrCodeData: dataUrl,
                        qrContent: qrDataString,
                        expiryTime: expiryTime.toISOString()
                    });

                } catch (error) {
                    reject(error);
                }
            });
        }

        // 更新状态并保存二维码
        function updateStatusWithQRCode(appointmentId, status, qrCodeData) {
            const formData = new FormData();
            formData.append('appointmentId', appointmentId);
            formData.append('status', status);

            if (qrCodeData) {
                formData.append('qrCodeData', qrCodeData.qrCodeData);
                formData.append('qrContent', qrCodeData.qrContent);
                formData.append('expiryTime', qrCodeData.expiryTime);
            }

            fetch('${pageContext.request.contextPath}/appointment/updateAppointmentStatus', {
                method: 'POST',
                body: formData,
                headers: {
                    'Accept': 'application/json'
                }
            })
                .then(response => {
                    if (!response.ok) {
                        return response.text().then(text => {
                            throw new Error(`HTTP error! status: ${response.status}, body: ${text}`);
                        });
                    }
                    return response.json();
                })
                .then(data => {
                    if (data.success) {
                        Swal.fire('操作成功', data.message, 'success')
                            .then(() => location.reload());
                    } else {
                        Swal.fire('操作失败', data.message, 'error');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    Swal.fire('操作失败', error.message, 'error');
                });
        }

        // ========== 扫码核销功能 ==========
        let scanner = null;
        let currentStream = null;
        let currentAppointmentId = null;
        let flashEnabled = false;
        let currentDeviceId = null;
        let isScanning = false;
        let scanTimeout = null;

// 扫码按钮点击事件
        $(document).on('click', '.scan-btn', function () {
            currentAppointmentId = $(this).data('appointment-id');
            $('#scanModal').modal('show');
        });

// 模态框显示事件
        $('#scanModal').on('shown.bs.modal', function () {
            // 重置确认按钮状态
            $('#confirmCheckInBtn').hide().prop('disabled', false);

            // 清空之前的结果
            const resultDiv = document.getElementById('scanResult');
            if (resultDiv) {
                resultDiv.style.display = 'none';
                resultDiv.innerHTML = '';
            }

            setTimeout(initScanner, 300);
        });

        // 初始化扫码器
        function initScanner() {
            stopScanner();

            const video = document.getElementById('scannerVideo');
            const resultDiv = document.getElementById('scanResult');
            const confirmBtn = document.getElementById('confirmCheckInBtn');

            // 重置UI状态
            resultDiv.style.display = 'none';
            confirmBtn.style.display = 'none';
            resultDiv.innerHTML = '';

            if (video.srcObject) {
                video.srcObject.getTracks().forEach(track => track.stop());
                video.srcObject = null;
            }

            const constraints = {
                video: {
                    facingMode: 'environment',
                    width: {ideal: 1280},
                    height: {ideal: 720},
                    deviceId: currentDeviceId ? {exact: currentDeviceId} : undefined
                }
            };

            navigator.mediaDevices.getUserMedia(constraints)
                .then(function (stream) {
                    currentStream = stream;
                    video.srcObject = stream;

                    return new Promise((resolve, reject) => {
                        video.onloadedmetadata = function () {
                            resolve();
                        };
                        video.onerror = function (error) {
                            reject(error);
                        };
                        setTimeout(() => {
                            if (video.readyState >= 2) {
                                resolve();
                            } else {
                                reject(new Error('视频加载超时'));
                            }
                        }, 5000);
                    });
                })
                .then(() => {
                    return video.play().catch(error => {
                        console.warn('自动播放失败，尝试静音播放:', error);
                        video.muted = true;
                        return video.play();
                    });
                })
                .then(() => {
                    console.log('视频播放成功，开始扫描二维码');
                    startQRCodeScanning(video);
                })
                .catch(function (error) {
                    console.error('摄像头初始化失败:', error);

                    let errorMessage = '无法访问摄像头';
                    if (error.name === 'NotAllowedError') {
                        errorMessage = '请允许浏览器访问摄像头权限';
                    } else if (error.name === 'NotFoundError') {
                        errorMessage = '未找到可用的摄像头设备';
                    } else if (error.name === 'NotSupportedError') {
                        errorMessage = '浏览器不支持摄像头功能';
                    } else if (error.name === 'NotReadableError') {
                        errorMessage = '摄像头被其他应用占用';
                    } else if (error.message === '视频加载超时') {
                        errorMessage = '视频加载超时，请重试';
                    }

                    showToast(errorMessage, 'danger');
                    showManualInputOption();
                });
        }

        // 显示手动输入选项
        function showManualInputOption() {
            const resultDiv = document.getElementById('scanResult');
            resultDiv.style.display = 'block';
            resultDiv.className = 'alert alert-warning';
            resultDiv.innerHTML = `
                <h6>摄像头无法使用</h6>
                <p>您可以手动输入预约码进行核销：</p>
                <div class="input-group mb-2">
                    <input type="text" class="form-control" id="manualCodeInput" placeholder="请输入预约码">
                    <button class="btn btn-primary" type="button" id="manualVerifyBtn">验证</button>
                </div>
            `;

            $('#manualVerifyBtn').off('click').on('click', function () {
                const manualCode = $('#manualCodeInput').val().trim();
                if (!manualCode) {
                    showToast('请输入预约码', 'warning');
                    return;
                }
                handleManualVerification(manualCode);
            });
        }

        // 处理手动验证
        function handleManualVerification(code) {
            try {
                const qrData = JSON.parse(code);
                handleScanResult(code);
            } catch (error) {
                const appointmentId = parseInt(code);
                if (!isNaN(appointmentId) && appointmentId === currentAppointmentId) {
                    const mockQrData = {
                        appointmentId: appointmentId,
                        timestamp: new Date().toISOString()
                    };
                    handleScanResult(JSON.stringify(mockQrData));
                } else {
                    showScanResult('预约码格式错误或与当前预约不匹配', 'danger');
                }
            }
        }

        // 开始扫描
        function startQRCodeScanning(video) {
            if (scanner) {
                try {
                    scanner.reset();
                } catch (e) {
                    console.warn('重置扫描器时出现警告:', e);
                }
            }

            try {
                const codeReader = new ZXing.BrowserQRCodeReader();
                scanner = codeReader;
                isScanning = true;

                let lastScanTime = 0;
                const SCAN_INTERVAL = 1000; // 设置扫描间隔为1秒

                codeReader.decodeFromVideoDevice(null, video, (result, error) => {
                    if (!isScanning) return;

                    const currentTime = Date.now();
                    if (currentTime - lastScanTime < SCAN_INTERVAL) {
                        return; // 忽略过于频繁的扫描
                    }

                    if (result) {
                        console.log('扫描到二维码结果:', result.getText());
                        lastScanTime = currentTime;

                        handleScanResult(result.getText());
                        return;
                    }

                    if (error) {
                        if (error.message &&
                            (error.message.includes('NotFoundException') ||
                                error.message.includes('No QR code found'))) {
                            return;
                        }
                        console.warn('扫描过程中出现警告:', error);
                    }
                }).then(() => {
                    console.log('扫描器启动成功');
                }).catch(error => {
                    console.error('启动扫描器失败:', error);
                    if (error.name !== 'NotFoundException') {
                        showToast('扫描器启动失败: ' + error.message, 'danger');
                    }
                });

            } catch (error) {
                console.error('创建扫码器失败:', error);
                showToast('创建扫码器失败: ' + error.message, 'danger');
            }
        }

// 修改模态框显示事件，确保正确初始化
        $('#scanModal').on('shown.bs.modal', function () {
            // 重置确认按钮状态
            $('#confirmCheckInBtn').hide().prop('disabled', false);

            // 清空之前的结果
            const resultDiv = document.getElementById('scanResult');
            if (resultDiv) {
                resultDiv.style.display = 'none';
                resultDiv.innerHTML = '';
            }

            setTimeout(initScanner, 300);
        });

// 修改模态框隐藏事件，完全重置状态
        $('#scanModal').on('hidden.bs.modal', function () {
            console.log('扫码模态框已隐藏，清理资源');
            stopScanner();
            currentAppointmentId = null;
            currentDeviceId = null;
            flashEnabled = false;
            isScanning = false;

            // 重置UI状态
            $('#confirmCheckInBtn').hide().prop('disabled', false);
            const resultDiv = document.getElementById('scanResult');
            if (resultDiv) {
                resultDiv.style.display = 'none';
                resultDiv.innerHTML = '';
            }
        });


        // 备用扫描方案
        function startNativeQRScanning(video) {
            if (!('BarcodeDetector' in window)) {
                console.warn('浏览器不支持Barcode Detection API');
                return;
            }

            const barcodeDetector = new BarcodeDetector({formats: ['qr_code']});
            const canvas = document.createElement('canvas');
            const context = canvas.getContext('2d');

            function detectBarcode() {
                if (!isScanning) return;

                canvas.width = video.videoWidth;
                canvas.height = video.videoHeight;
                context.drawImage(video, 0, 0, canvas.width, canvas.height);

                barcodeDetector.detect(canvas)
                    .then(barcodes => {
                        if (barcodes.length > 0) {
                            const result = barcodes[0].rawValue;
                            console.log('原生API扫描到结果:', result);
                            handleScanResult(result);
                        }
                    })
                    .catch(error => {
                        console.warn('原生API扫描警告:', error);
                    })
                    .finally(() => {
                        if (isScanning) {
                            setTimeout(detectBarcode, 500);
                        }
                    });
            }

            detectBarcode();
        }

        function resetScanState() {
            isScanning = false;
            $('#confirmCheckInBtn').hide().prop('disabled', false);
            const resultDiv = document.getElementById('scanResult');
            if (resultDiv) {
                resultDiv.style.display = 'none';
            }
        }

        // 专门用于更新预约状态的函数
        function updateAppointmentStatus(appointmentId, status) {
            console.log('开始更新预约状态:', {appointmentId, status});

            // 构建请求数据
            const requestData = {
                appointmentId: appointmentId,
                status: status
            };

            // 发送AJAX请求
            $.ajax({
                url: '${pageContext.request.contextPath}/appointment/updateAppointmentStatus',
                type: 'POST',
                contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
                data: requestData,
                success: function (response) {
                    console.log('状态更新响应:', response);
                    if (response.success) {
                        showToast('核销成功！状态已更新为' + status, 'success');

                        // 关闭模态框并刷新页面
                        setTimeout(function () {
                            $('#scanModal').modal('hide');
                            location.reload();
                        }, 1500);
                    } else {
                        showToast('核销失败: ' + response.message, 'danger');
                        // 重新启用按钮
                        $('#confirmCheckInBtn').prop('disabled', false);
                    }
                },
                error: function (xhr, status, error) {
                    console.error('状态更新请求失败:', error);
                    showToast('系统错误: ' + error, 'danger');
                    // 重新启用按钮
                    $('#confirmCheckInBtn').prop('disabled', false);
                }
            });
        }

        // 处理扫描结果
        function handleScanResult(qrCodeData) {
            if (scanTimeout) {
                clearTimeout(scanTimeout);
            }

            // 立即停止扫描防止重复触发
            stopScanningButKeepVideo();

            scanTimeout = setTimeout(() => {
                try {
                    console.log('开始解析二维码数据...');
                    const qrData = JSON.parse(qrCodeData);

                    if (!validateQRCode(qrData, currentAppointmentId)) {
                        console.warn('二维码验证失败');
                        showScanResult('二维码无效或与当前预约不匹配', 'danger');
                        // 重新启动扫描
                        setTimeout(() => {
                            if ($('#scanModal').is(':visible')) {
                                startQRCodeScanning(document.getElementById('scannerVideo'));
                            }
                        }, 2000);
                        return;
                    }

                    if (isQRCodeExpired(qrData.expiryTime)) {
                        console.warn('二维码已过期');
                        showScanResult('二维码已过期', 'warning');
                        // 重新启动扫描
                        setTimeout(() => {
                            if ($('#scanModal').is(':visible')) {
                                startQRCodeScanning(document.getElementById('scannerVideo'));
                            }
                        }, 2000);
                        return;
                    }

                    // 显示成功结果和确认按钮
                    console.log('二维码验证成功，显示确认核销按钮');
                    showScanResult('二维码验证成功，请确认核销', 'success');
                    $('#confirmCheckInBtn').show().prop('disabled', false);

                    // 绑定确认按钮事件（使用一次性绑定防止重复）
                    $('#confirmCheckInBtn').off('click').on('click', function () {
                        if (!currentAppointmentId) {
                            showToast('没有有效的预约ID', 'danger');
                            return;
                        }
                        // 禁用按钮防止重复点击
                        $(this).prop('disabled', true);
                        console.log('确认核销按钮被点击，预约ID:', currentAppointmentId);

                        // 直接调用状态更新函数，而不是使用全局的 updateStatus
                        updateAppointmentStatus(currentAppointmentId, '待完成');
                    });

                } catch (error) {
                    console.error('二维码解析失败:', error);
                    console.log('原始二维码数据:', qrCodeData);
                    showScanResult('二维码格式错误', 'danger');
                    // 重新启动扫描
                    setTimeout(() => {
                        if ($('#scanModal').is(':visible')) {
                            startQRCodeScanning(document.getElementById('scannerVideo'));
                        }
                    }, 2000);
                }
            }, 300);
        }

        // 验证二维码数据
        function validateQRCode(qrData, currentAppointmentId) {
            console.log('开始验证二维码数据...');

            // 检查必要字段是否存在
            if (!qrData.appointmentId || !qrData.userId || !qrData.merchantId) {
                console.warn('二维码缺少必要字段');
                return false;
            }

            // 验证预约ID是否匹配
            if (parseInt(qrData.appointmentId) !== parseInt(currentAppointmentId)) {
                console.warn('预约ID不匹配:', qrData.appointmentId, '当前:', currentAppointmentId);
                return false;
            }

            // 验证商家ID是否匹配（从session中获取当前商家ID）
            const currentMerchantId = window.APP_CONFIG.currentMerchantId;
            if (parseInt(qrData.merchantId) !== parseInt(currentMerchantId)) {
                console.warn('商家ID不匹配:', qrData.merchantId, '当前:', currentMerchantId);
                return false;
            }

            console.log('二维码验证通过');
            return true;
        }

        // 检查二维码是否过期
        function isQRCodeExpired(expiryTime) {
            if (!expiryTime) {
                console.warn('二维码没有过期时间');
                return true; // 如果没有过期时间，视为已过期
            }

            const now = new Date();
            const expiry = new Date(expiryTime);

            console.log('检查过期时间:', '现在:', now, '过期:', expiry);
            console.log('是否过期:', now > expiry);

            return now > expiry;
        }


        // 显示扫描结果
        function showScanResult(message, type) {
            const resultDiv = document.getElementById('scanResult');
            if (!resultDiv) return;

            // 使用 requestAnimationFrame 确保平滑的UI更新
            requestAnimationFrame(() => {
                resultDiv.style.display = 'block';
                resultDiv.className = `alert alert-${type}`;
                resultDiv.innerHTML = `
            <i class="fas ${type == 'success' ? 'fa-check-circle' : type == 'warning' ? 'fa-exclamation-triangle' : 'fa-times-circle'} me-2"></i>
            ${message}
        `;

                // 如果是成功状态，确保确认按钮显示
                if (type === 'success') {
                    requestAnimationFrame(() => {
                        const confirmBtn = document.getElementById('confirmCheckInBtn');
                        if (confirmBtn) {
                            confirmBtn.style.display = 'block';
                            confirmBtn.style.opacity = '1';
                            console.log('确认核销按钮已显示');
                        }
                    });
                }
            });
        }

        // 停止扫描但保持视频流
        function stopScanningButKeepVideo() {
            isScanning = false;
            if (scanner) {
                try {
                    scanner.reset();
                } catch (error) {
                    console.warn('停止扫描器时出现警告:', error);
                }
            }
        }

        // 完全停止扫描器
        function stopScanner() {
            console.log('停止扫描器...');
            isScanning = false;

            if (scanTimeout) {
                clearTimeout(scanTimeout);
                scanTimeout = null;
            }

            if (scanner) {
                try {
                    scanner.reset();
                    scanner = null;
                } catch (error) {
                    console.warn('停止扫描器时出现警告:', error);
                }
            }

            if (currentStream) {
                currentStream.getTracks().forEach(track => track.stop());
                currentStream = null;
            }

            const video = document.getElementById('scannerVideo');
            if (video) {
                video.srcObject = null;
                video.onloadedmetadata = null;
                video.onerror = null;
            }
        }

        // 模态框隐藏事件
        $('#scanModal').on('hidden.bs.modal', function () {
            console.log('扫码模态框已隐藏，清理资源');
            stopScanner();
            currentAppointmentId = null;
            currentDeviceId = null;
            flashEnabled = false;
            isScanning = false;
        });

// 切换摄像头
        $('#switchCameraBtn').on('click', function () {
            if (!isScanning) return;

            navigator.mediaDevices.enumerateDevices()
                .then(devices => {
                    const videoDevices = devices.filter(device => device.kind === 'videoinput');
                    if (videoDevices.length <= 1) {
                        showToast('未找到其他摄像头', 'info');
                        return;
                    }

                    const currentIndex = videoDevices.findIndex(device =>
                        device.deviceId === currentDeviceId);
                    const nextIndex = (currentIndex + 1) % videoDevices.length;
                    currentDeviceId = videoDevices[nextIndex].deviceId;

                    console.log('切换到摄像头:', currentDeviceId);
                    showToast('切换摄像头中...', 'info');

                    initScanner();
                })
                .catch(error => {
                    console.error('获取摄像头设备失败:', error);
                    showToast('切换摄像头失败', 'danger');
                });
        });

// 切换闪光灯
        $('#toggleFlashBtn').on('click', function () {
            if (!currentStream) return;
            const videoTrack = currentStream.getVideoTracks()[0];
            if (!videoTrack || !videoTrack.getCapabilities || !videoTrack.getCapabilities().torch) {
                showToast('当前设备不支持闪光灯控制', 'info');
                return;
            }

            flashEnabled = !flashEnabled;
            videoTrack.applyConstraints({
                advanced: [{torch: flashEnabled}]
            }).then(() => {
                $(this).html(`<i class="fas fa-lightbulb"></i> ${flashEnabled ? '关闭' : '打开'}闪光灯`);
            }).catch(error => {
                console.error('控制闪光灯失败:', error);
            });
        });

        // ========== 初始化函数 ==========
        // 初始化所有功能
        function initializeAll() {
            initializeStatusUpdateButtons();
        }

        // 调用初始化
        initializeAll();

        // ========== 公共工具函数 ==========
        function showToast(message, type) {
            var toastContainer = $('.toast-container');
            var toastId = 'toast-' + Date.now();

            var toastHtml = `
                <div id="${toastId}" class="toast align-items-center text-white bg-${type} border-0" role="alert" aria-live="assertive" aria-atomic="true">
                    <div class="d-flex">
                        <div class="toast-body">
                            ${message}
                        </div>
                        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                    </div>
                </div>
            `;

            toastContainer.append(toastHtml);

            try {
                var toastElement = document.getElementById(toastId);
                if (toastElement) {
                    var toast = new bootstrap.Toast(toastElement);
                    toast.show();
                    setTimeout(function () {
                        $('#' + toastId).remove();
                    }, 5000);
                }
            } catch (e) {
                console.error("Toast error:", e);
                alert(message);
            }
        }
    });

    // 全局配置
    window.APP_CONFIG = {
        currentMerchantId: ${sessionScope.m.merchantId_zjp}
    };
</script>
</body>
</html>