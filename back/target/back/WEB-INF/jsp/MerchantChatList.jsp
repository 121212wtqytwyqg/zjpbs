<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<html lang="zh">
<head>
    <meta charset="UTF-8">
    <title>后期需求</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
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

        /* 聊天页面样式 */
        .chat-container {
            display: flex;
            height: calc(100vh - 180px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 12px;
            overflow: hidden;
            background-color: white;
        }

        .user-list {
            width: 30%;
            background-color: #fff;
            border-right: 1px solid #ddd;
            display: flex;
            flex-direction: column;
        }

        .user-list-header {
            padding: 15px;
            border-bottom: 1px solid #eee;
        }

        .user-list-body {
            flex: 1;
            overflow-y: auto;
        }

        .chat-area {
            width: 70%;
            display: flex;
            flex-direction: column;
            background-color: #f0f2f5;
        }

        .user-item {
            padding: 15px;
            border-bottom: 1px solid #eee;
            cursor: pointer;
            transition: background 0.2s;
            position: relative;
        }

        .user-item:hover {
            background-color: #f7f7f7;
        }

        .user-item.active {
            background-color: #e6f7ff;
            font-weight: bold;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            background-color: #007bff;
            color: white;
            text-align: center;
            line-height: 40px;
            margin-right: 10px;
        }

        .message-box {
            flex: 1;
            padding: 20px;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
        }

        .msg {
            max-width: 70%;
            padding: 10px 14px;
            margin-bottom: 10px;
            border-radius: 18px;
            word-wrap: break-word;
        }

        .msg-sent {
            align-self: flex-end;
            background-color: #007bff;
            color: white;
        }

        .msg-received {
            align-self: flex-start;
            background-color: #d9fdd3;
            color: black;
        }

        .msg img, .msg a {
            max-width: 200px;
            border-radius: 8px;
            margin-top: 5px;
        }

        .msg-footer {
            font-size: 0.75em;
            opacity: 0.7;
            margin-top: 4px;
            text-align: right;
        }

        .input-area {
            display: flex;
            padding: 10px;
            background-color: #fff;
            border-top: 1px solid #ddd;
        }

        .input-area input[type="text"] {
            flex: 1;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 20px;
            outline: none;
        }

        .input-area button {
            margin-left: 10px;
            border-radius: 20px;
            padding: 10px 15px;
        }

        .file-input-wrapper {
            position: relative;
            overflow: hidden;
            display: inline-block;
        }

        .file-input-wrapper input[type=file] {
            position: absolute;
            left: 0;
            top: 0;
            opacity: 0;
            width: 100%;
            height: 100%;
            cursor: pointer;
        }

        .no-chat {
            color: #999;
            text-align: center;
            padding: 40px;
        }

        .typing-indicator {
            font-style: italic;
            color: #666;
            padding: 5px 10px;
        }
        .last-message-time {
            font-size: 0.75em;
            color: #6c757d;
            margin-top: 4px;
        }

        .unread-count {
            background-color: #dc3545;
            color: white;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            text-align: center;
            line-height: 20px;
            font-size: 0.75em;
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
        }

        .user-item {
            position: relative;
            padding: 15px;
            border-bottom: 1px solid #eee;
            cursor: pointer;
            transition: background 0.2s;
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

        /* 搜索框样式 */
        .search-box {
            position: relative;
            margin-bottom: 15px;
        }

        .search-box i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
            z-index: 10;
        }

        .search-box input {
            padding-left: 40px;
            border-radius: 20px;
            border: 1px solid #ddd;
        }

        .search-box input:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(255, 107, 107, 0.25);
        }

        .no-results {
            text-align: center;
            padding: 20px;
            color: #6c757d;
            font-style: italic;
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
            .chat-container {
                flex-direction: column;
                height: auto;
            }
            .user-list, .chat-area {
                width: 100%;
            }
            .user-list {
                max-height: 200px;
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
                <h1>客户聊天</h1>
                <p>与客户沟通后期需求</p>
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
            <div class="chat-container">
                <!-- 用户列表 -->
                <div class="user-list">
                    <div class="user-list-header">
                        <h5 class="mb-3">客户列表</h5>
                        <!-- 搜索框 -->
                        <div class="search-box">
                            <i class="fas fa-search"></i>
                            <input type="text" class="form-control" placeholder="搜索客户..." id="searchInput">
                        </div>
                    </div>

                    <div class="user-list-body" id="userListBody">
                        <c:forEach items="${users}" var="user">
                            <div class="user-item" data-userid="${user.userId_zjp}" data-username="${user.userName_zjp}"
                                 onclick="loadChat(${user.userId_zjp}, '${user.userName_zjp}', '${user.avatarUrl_zjp}')">
                                <div style="display: flex; align-items: center;">
                                    <div class="user-avatar">
                                                <img src="${not empty user.avatarUrl_zjp?user.avatarUrl_zjp:'/img/photo53.jpg'}" width="40" height="40"/>
                                    </div>
                                    <div style="flex: 1;">
                                        <div style="display: flex; justify-content: space-between;">
                                            <strong>${user.userName_zjp}</strong>
                                            <c:if test="${unreadCounts[user.userId_zjp] > 0}">
                                                <span class="unread-count">${unreadCounts[user.userId_zjp]}</span>
                                            </c:if>
                                        </div>
                                        <div class="last-message-time">
                                            <c:if test="${not empty lastMessageTimes[user.userId_zjp]}">
                                                <fmt:formatDate value="${lastMessageTimes[user.userId_zjp]}" pattern="yyyy-MM-dd HH:mm" />
                                            </c:if>
                                            <c:if test="${empty lastMessageTimes[user.userId_zjp]}">
                                                暂无聊天记录
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>

                <!-- 聊天区域 -->
                <div class="chat-area">
                    <div id="chat-header" class="p-3 bg-white border-bottom d-none">
                        <strong id="current-user-name">未选择用户</strong>
                    </div>

                    <div id="message-box" class="message-box">
                        <div class="no-chat">请选择一个用户开始聊天</div>
                    </div>

                    <div id="input-area" class="input-area d-none">
                        <input type="text" id="message-input" class="form-control" placeholder="输入消息..." />

                        <div class="file-input-wrapper btn btn-outline-secondary">
                            <i class="fas fa-paperclip"></i>
                            <input type="file" id="file-input" accept="image/*,.pdf,.doc,.docx,.zip" onchange="sendFile()" />
                        </div>

                        <button class="btn btn-primary" onclick="sendMessage()">发送</button>
                    </div>

                    <div id="typing-indicator" class="typing-indicator d-none">对方正在输入...</div>
                </div>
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

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    let currentUserId = null;
    let merchantId = ${m.merchantId_zjp};

    // 搜索功能
    document.getElementById('searchInput').addEventListener('input', function() {
        const searchTerm = this.value.toLowerCase();
        const userItems = document.querySelectorAll('.user-item');
        let hasVisibleItems = false;

        userItems.forEach(item => {
            const userName = item.getAttribute('data-username').toLowerCase();
            if (userName.includes(searchTerm)) {
                item.style.display = '';
                hasVisibleItems = true;
            } else {
                item.style.display = 'none';
            }
        });

        // 如果没有搜索结果，显示提示
        const userListBody = document.getElementById('userListBody');
        let noResultsMsg = userListBody.querySelector('.no-results');

        if (!hasVisibleItems) {
            if (!noResultsMsg) {
                noResultsMsg = document.createElement('div');
                noResultsMsg.className = 'no-results';
                noResultsMsg.textContent = '未找到匹配的客户';
                userListBody.appendChild(noResultsMsg);
            }
        } else if (noResultsMsg) {
            noResultsMsg.remove();
        }
    });

    function loadChat(userId, userName, avatarUrl) {
        currentUserId = userId;

        // 遍历所有 user-item，手动匹配 data-userid
        let $userItem = null;
        $('.user-item').each(function() {
            const id = $(this).data('userid'); // jQuery 自动处理为 number 或 string
            if (String(id) === String(userId)) {
                $userItem = $(this);
                return false; // break
            }
        });

        if (!$userItem || $userItem.length === 0) {
            console.warn('未找到 userId =', userId, '的用户项');
            return;
        }

        // ✅ 移除该用户的未读红点
        $userItem.find('.unread-count').remove();

        // 设置当前项为 active，其他取消
        $userItem.addClass('active').siblings().removeClass('active');

        // 更新聊天头部
        $('#current-user-name').text(userName);
        $('#chat-header').removeClass('d-none');
        $('#input-area').removeClass('d-none');
        $('#message-box').html('<div class="text-center text-muted">加载历史消息...</div>');

        // 获取历史消息
        $.get('${pageContext.request.contextPath}/messages/getMessageHistory', {
            senderId: userId,
            receiverId: merchantId,
            senderType: 'user',
            receiverType: 'merchant'
        }, function (data) {
            renderMessages(data);
            $('#message-box').scrollTop($('#message-box')[0].scrollHeight);
        }).fail(function() {
            $('#message-box').html('<div class="text-center text-danger">加载失败</div>');
        });
    }

    function renderMessages(msgList) {
        const box = $('#message-box');
        box.empty();

        if (!msgList || msgList.length === 0) {
            box.append('<div class="text-center text-muted">暂无消息记录</div>');
            return;
        }

        msgList.forEach(function (msg) {
            let isSent = msg.senderId_zjp == merchantId && msg.senderType_zjp === 'merchant';
            let className = isSent ?  'msg-sent':'msg-received';
            let content = $('<div>').addClass('msg ' + className);

            // 判断是否为图片（扩展名判断）
            const messageText = msg.message_zjp || '';
            if (messageText.match(/\.(jpeg|jpg|png|gif|bmp|webp)$/i)) {
                // 创建图片容器
                let imgContainer = $('<div>').css({'text-align': isSent ? 'right' : 'left'});
                let img = $('<img>')
                    .attr('src', messageText)
                    .attr('alt', '图片')
                    .css({
                        'max-width': '200px',
                        'max-height': '200px',
                        'border-radius': '8px',
                        'cursor': 'pointer'
                    })
                    .on('click', function() {
                        window.open(messageText, '_blank');
                    });
                imgContainer.append(img);
                content.append(imgContainer);
            }
            // 判断是否为文件
            else if (messageText.match(/\.(pdf|doc|docx|zip|rar|txt|xls|xlsx|ppt|pptx)$/i)) {
                let fileName = getFileName(messageText);

                // 创建文件消息容器
                let fileContainer = $('<div>').css({
                    'background-color': isSent ? 'rgba(255,255,255,0.2)' : '#e0e0e0',
                    'border-radius': '10px',
                    'padding': '10px 12px',
                    'max-width': '250px',
                    'word-break': 'break-all',
                    'display': 'inline-block'
                });

                // 文件图标 + 文件名
                let fileIcon = $('<i>').addClass('fas fa-file me-2').css({
                    'color': isSent ? 'white' : '#555'
                });

                let fileNameSpan = $('<span>').text(fileName).css({
                    'color': isSent ? 'white' : '#333',
                    'font-size': '0.95em'
                });

                let fileLink = $('<a>')
                    .attr('href', messageText)
                    .attr('target', '_blank')
                    .attr('download', fileName)
                    .css({
                        'text-decoration': 'none',
                        'display': 'flex',
                        'align-items': 'center'
                    })
                    .append(fileIcon)
                    .append(fileNameSpan);

                fileContainer.append(fileLink);
                content.append(fileContainer);
            }
            // 普通文本
            else {
                content.text(messageText);
            }

            // 添加时间戳
            let timeDiv = $('<div>').addClass('msg-footer')
                .text(formatTime(msg.createdTime_zjp));
            content.append(timeDiv);

            box.append(content);
        });

        box.scrollTop(box[0].scrollHeight);
    }

    function formatTime(timestamp) {
        let date = new Date(timestamp);
        return date.toLocaleDateString() + ' ' + date.toLocaleTimeString([], {hour: '2-digit', minute:'2-digit'});
    }

    function getFileName(url) {
        return url.substring(url.lastIndexOf('/') + 1);
    }

    function sendMessage() {
        const input = $('#message-input');
        const text = input.val().trim();
        if (!currentUserId || !text) return;

        $.post('${pageContext.request.contextPath}/messages/sendMessage', {
            senderId: merchantId,
            senderType: 'merchant',
            receiverId: currentUserId,
            receiverType: 'user',
            message: text
        }, function () {
            // 清空输入框并刷新消息
            input.val('');
            loadChat(currentUserId,
                $(`.user-item[data-userid='${currentUserId}']`).data('username'),
                '');
        });
    }

    function sendFile() {
        const fileInput = document.getElementById('file-input');
        const file = fileInput.files[0];
        if (!file || !currentUserId) return;

        const formData = new FormData();
        formData.append('file', file);
        formData.append('senderId', merchantId);
        formData.append('senderType', 'merchant');
        formData.append('receiverId', currentUserId);
        formData.append('receiverType', 'user');

        $.ajax({
            url: '${pageContext.request.contextPath}/messages/uploadMessageFile',
            type: 'POST',
            data: formData,
            processData: false,
            contentType: false,
            success: function (response) {
                if (response.success) {
                    loadChat(currentUserId,
                        $(`.user-item[data-userid='${currentUserId}']`).data('username'),
                        '');
                } else {
                    alert('文件上传失败');
                }
            },
            error: function () {
                alert('文件上传出错');
            }
        });

        fileInput.value = ''; // 重置文件输入
    }

    // 监听回车发送消息
    $('#message-input').on('keypress', function (e) {
        if (e.which === 13 && !e.shiftKey) {
            e.preventDefault();
            sendMessage();
        }
    });

    // 侧边栏菜单功能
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
    });
</script>
</body>
</html>