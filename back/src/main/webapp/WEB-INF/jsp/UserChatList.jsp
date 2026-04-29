<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<html lang="zh">
<head>
    <meta charset="UTF-8">
    <title>线上沟通</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f6f9;
            font-family: "Microsoft YaHei", sans-serif;
        }

        .chat-container {
            display: flex;
            max-width: 1200px;
            margin: 30px auto;
            height: 80vh;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 12px;
            overflow: hidden;
        }

        .merchant-list {
            width: 30%;
            background-color: #fff;
            border-right: 1px solid #ddd;
            display: flex;
            flex-direction: column;
        }

        .merchant-list-header {
            padding: 15px;
            border-bottom: 1px solid #eee;
        }

        .merchant-list-body {
            flex: 1;
            overflow-y: auto;
        }

        .chat-area {
            width: 70%;
            display: flex;
            flex-direction: column;
            background-color: #f0f2f5;
        }

        .merchant-item {
            padding: 15px;
            border-bottom: 1px solid #eee;
            cursor: pointer;
            transition: background 0.2s;
            position: relative;
        }

        .merchant-item:hover {
            background-color: #f7f7f7;
        }

        .merchant-item.active {
            background-color: #e6f7ff;
            font-weight: bold;
        }

        .merchant-avatar {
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

        :root {
            --primary-color: #FF6B6B;
            --secondary-color: #4ECDC4;
            --accent-color: #FFE66D;
            --dark-color: #292F36;
            --light-color: #F7FFF7;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
        }

        .navbar {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .navbar-brand {
            font-weight: 700;
            color: white !important;
            font-size: 1.8rem;
        }

        .nav-link {
            color: rgba(255,255,255,0.9) !important;
            font-weight: 500;
            margin: 0 8px;
            transition: all 0.3s;
        }

        .nav-link:hover {
            color: white !important;
            transform: translateY(-2px);
        }

        /* 头像上传相关样式 */
        .avatar-upload-container {
            text-align: center;
            padding: 20px;
        }

        .avatar-preview {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            margin: 0 auto 20px;
            border: 3px solid var(--primary-color);
            display: block;
        }

        .avatar-upload-btn {
            display: inline-block;
            padding: 10px 20px;
            background: var(--primary-color);
            color: white;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .avatar-upload-btn:hover {
            background: #ff5252;
        }

        #avatarInput {
            display: none;
        }

        .upload-status {
            margin-top: 10px;
            font-size: 14px;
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

        /* 备注相关样式 */
        .merchant-name {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .remark-edit-btn {
            background: none;
            border: none;
            color: #6c757d;
            cursor: pointer;
            padding: 2px 5px;
            border-radius: 3px;
            transition: all 0.2s;
        }

        .remark-edit-btn:hover {
            background-color: #f0f0f0;
            color: #495057;
        }

        .remark-display {
            display: flex;
            align-items: center;
        }

        .original-name {
            font-size: 0.8em;
            color: #6c757d;
            margin-left: 5px;
        }
        /* 个人中心模态框样式 */
        .profile-modal .modal-dialog {
            max-width: 600px;
        }

        .profile-header {
            text-align: center;
            padding: 20px 0;
            border-bottom: 1px solid #eee;
            margin-bottom: 20px;
        }

        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #fff;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 15px;
        }

        .profile-form .form-group {
            margin-bottom: 1.5rem;
        }

        .profile-form label {
            font-weight: 600;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .profile-form .form-control {
            border-radius: 8px;
            border: 1px solid #ddd;
            padding: 10px 15px;
            transition: all 0.3s ease;
        }

        .profile-form .form-control:focus {
            border-color: #007bff;
            box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25);
        }

        .profile-form .readonly-field {
            background-color: #f8f9fa;
            color: #6c757d;
        }

        .credit-badge {
            background: linear-gradient(45deg, #ff6b6b, #ee5a24);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: bold;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .form-section {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .form-section h6 {
            color: #495057;
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 1px solid #dee2e6;
        }
    </style>
</head>
<body>
<!-- 引入导航栏片段 -->
<%@ include file="UserNavbar.jsp" %>

<div class="container-fluid">
    <div class="chat-container">

        <!-- 商家列表 -->
        <div class="merchant-list">
            <div class="merchant-list-header">
                <h5 class="mb-3">商家列表</h5>
                <!-- 搜索框 -->
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" class="form-control" placeholder="搜索商家..." id="searchInput">
                </div>
            </div>

            <div class="merchant-list-body" id="merchantListBody">
                <c:forEach items="${merchants}" var="merchant">
                    <div class="merchant-item" data-merchantid="${merchant.merchantId_zjp}" data-merchantname="${merchant.merchantName_zjp}"
                         onclick="loadChat(${merchant.merchantId_zjp}, '${merchant.merchantName_zjp}', '${merchant.avatarUrl_zjp}')">
                        <div style="display: flex; align-items: center;">
                            <div class="merchant-avatar">
                                        <img src="${empty merchant.avatarUrl_zjp?'/img/photo119.jpg':merchant.avatarUrl_zjp}" alt="商家logo" width="40" height="40"/>
                            </div>
                            <div style="flex: 1;">
                                <div class="merchant-name">
                                    <strong>${merchant.merchantName_zjp}</strong>
                                </div>
                                <div class="last-message-time">
                                    <c:if test="${not empty lastMessageTimes[merchant.merchantId_zjp]}">
                                        <fmt:formatDate value="${lastMessageTimes[merchant.merchantId_zjp]}" pattern="yyyy-MM-dd HH:mm" />
                                    </c:if>
                                    <c:if test="${empty lastMessageTimes[merchant.merchantId_zjp]}">
                                        暂无聊天记录
                                    </c:if>
                                </div>
                                <c:if test="${unreadCounts[merchant.merchantId_zjp] > 0}">
                                    <span class="unread-count">${unreadCounts[merchant.merchantId_zjp]}</span>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>

        <!-- 聊天区域 -->
        <div class="chat-area">
            <div id="chat-header" class="p-3 bg-white border-bottom d-none">
                <strong id="current-merchant-name">未选择商家</strong>
            </div>

            <div id="message-box" class="message-box">
                <div class="no-chat">请选择一个商家开始聊天</div>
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

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 个人中心功能
    document.addEventListener('DOMContentLoaded', function() {
        // 初始化个人中心模态框
        const profileModal = new bootstrap.Modal(document.getElementById('profileModal'));
        const profileForm = document.getElementById('profileForm');
        const saveProfileBtn = document.getElementById('saveProfileBtn');
        const profileToast = new bootstrap.Toast(document.getElementById('profileToast'));

        // 修改导航栏中的个人中心链接
        const profileLink = document.querySelector('a[href="${pageContext.request.contextPath}/user/profile"]');
        if (profileLink) {
            profileLink.addEventListener('click', function(e) {
                e.preventDefault();
                profileModal.show();
            });
        }

        // 保存个人信息
        saveProfileBtn.addEventListener('click', function() {
            saveProfile();
        });

        // 表单验证
        function validateForm() {
            const userName = document.getElementById('userName').value.trim();
            const phone = document.getElementById('phone').value.trim();
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            // 用户名验证
            if (!userName) {
                showToast('请输入用户名', 'error');
                return false;
            }

            // 手机号验证（中国大陆）
            const phoneRegex = /^1[3-9]\d{9}$/;
            if (!phone) {
                showToast('请输入手机号', 'error');
                return false;
            }
            if (!phoneRegex.test(phone)) {
                showToast('请输入有效的中国大陆手机号', 'error');
                return false;
            }

            // 密码验证
            if (newPassword || confirmPassword) {
                if (newPassword !== confirmPassword) {
                    showToast('两次输入的新密码不一致', 'error');
                    return false;
                }
                if (newPassword.length < 6) {
                    showToast('新密码长度不能少于6位', 'error');
                    return false;
                }
            }

            return true;
        }

        // 保存个人信息
        function saveProfile() {
            if (!validateForm()) {
                return;
            }

            const formData = new FormData();
            formData.append('userId_zjp', document.getElementById('userId').value);
            formData.append('userName_zjp', document.getElementById('userName').value.trim());
            formData.append('gender_zjp', document.getElementById('gender').value);
            formData.append('phone_zjp', document.getElementById('phone').value.trim());
            const currentPassword = document.getElementById('currentPassword').value;
            const newPassword = document.getElementById('newPassword').value;

            // 如果有修改密码，需要验证当前密码
            if (newPassword) {
                if (!currentPassword) {
                    showToast('修改密码需要输入当前密码', 'error');
                    return;
                }
                formData.append('currentPassword', currentPassword);
                formData.append('newPassword', newPassword);
            }

            saveProfileBtn.disabled = true;
            saveProfileBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>保存中...';

            fetch('${pageContext.request.contextPath}/user/updateProfile', {
                method: 'POST',
                body: formData
            })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        showToast('个人信息更新成功', 'success');
                        // 更新页面显示
                        updateUserDisplay(data.user);
                        // 延迟关闭模态框
                        setTimeout(() => {
                            profileModal.hide();
                            // 重置表单状态
                            resetForm();
                        }, 1500);
                    } else {
                        showToast(data.message || '更新失败', 'error');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    showToast('网络错误，请重试', 'error');
                })
                .finally(() => {
                    saveProfileBtn.disabled = false;
                    saveProfileBtn.innerHTML = '<i class="fas fa-save me-2"></i>保存修改';
                });
        }

        // 更新页面显示的用户信息
        function updateUserDisplay(user) {
            // 更新导航栏用户名
            const usernameEl = document.querySelector('.navbar-username');
            if (usernameEl) {
                usernameEl.textContent = user.userName_zjp;
            }
        }

        // 重置表单
        function resetForm() {
            document.getElementById('currentPassword').value = '';
            document.getElementById('newPassword').value = '';
            document.getElementById('confirmPassword').value = '';

            // 移除验证样式
            const inputs = profileForm.querySelectorAll('.is-invalid');
            inputs.forEach(input => input.classList.remove('is-invalid'));
        }

        // 显示提示消息
        function showToast(message, type = 'info') {
            const toastMessage = document.getElementById('toastMessage');
            toastMessage.textContent = message;

            const toastHeader = document.querySelector('#profileToast .toast-header');
            const icon = toastHeader.querySelector('i');

            // 根据类型设置图标和颜色
            switch(type) {
                case 'success':
                    icon.className = 'fas fa-check-circle text-success me-2';
                    break;
                case 'error':
                    icon.className = 'fas fa-exclamation-circle text-danger me-2';
                    break;
                default:
                    icon.className = 'fas fa-bell text-primary me-2';
            }

            profileToast.show();
        }

        // 模态框显示时的事件
        document.getElementById('profileModal').addEventListener('show.bs.modal', function() {
            resetForm();
        });
    });
    let currentMerchantId = null;
    let userId = ${u.userId_zjp};
    let currentEditingMerchantId = null;

    // 头像上传相关功能
    let selectedAvatarFile = null;

    // 头像选择预览
    document.getElementById('avatarInput').addEventListener('change', function(e) {
        const file = e.target.files[0];
        if (file) {
            // 验证文件类型
            if (!file.type.startsWith('image/')) {
                document.getElementById('uploadStatus').textContent = '请选择图片文件';
                document.getElementById('uploadStatus').style.color = 'red';
                return;
            }

            // 验证文件大小
            if (file.size > 2 * 1024 * 1024) { // 2MB
                document.getElementById('uploadStatus').textContent = '图片大小不能超过2MB';
                document.getElementById('uploadStatus').style.color = 'red';
                return;
            }

            selectedAvatarFile = file;
            const reader = new FileReader();
            reader.onload = function(e) {
                document.getElementById('avatarPreview').src = e.target.result;
                document.getElementById('uploadStatus').textContent = '已选择图片: ' + file.name;
                document.getElementById('uploadStatus').style.color = 'green';
            };
            reader.readAsDataURL(file);
        }
    });

    // 上传头像
    document.getElementById('uploadAvatarBtn').addEventListener('click', function() {
        if (!selectedAvatarFile) {
            document.getElementById('uploadStatus').textContent = '请先选择图片';
            document.getElementById('uploadStatus').style.color = 'red';
            return;
        }

        const formData = new FormData();
        formData.append('avatar', selectedAvatarFile);

        // 显示上传中状态
        const uploadBtn = document.getElementById('uploadAvatarBtn');
        const originalText = uploadBtn.innerHTML;
        uploadBtn.disabled = true;
        uploadBtn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> 上传中...';
        document.getElementById('uploadStatus').textContent = '上传中，请稍候...';
        document.getElementById('uploadStatus').style.color = 'blue';

        fetch('${pageContext.request.contextPath}/user/uploadAvatar', {
            method: 'POST',
            body: formData
        })
            .then(response => {
                if (!response.ok) {
                    throw new Error('上传失败: ' + response.statusText);
                }
                return response.json();
            })
            .then(data => {
                if (data.success) {
                    // 更新页面上的头像
                    document.getElementById('userAvatar').src = data.avatarUrl + '?t=' + new Date().getTime();

                    // 关闭上传模态框
                    const modal = bootstrap.Modal.getInstance(document.getElementById('avatarUploadModal'));
                    modal.hide();

                    // 显示成功提示
                    const successModal = new bootstrap.Modal(document.getElementById('avatarSuccessModal'));
                    successModal.show();
                } else {
                    throw new Error(data.message || '上传失败');
                }
            })
            .catch(error => {
                document.getElementById('uploadStatus').textContent = error.message;
                document.getElementById('uploadStatus').style.color = 'red';
            })
            .finally(() => {
                uploadBtn.disabled = false;
                uploadBtn.innerHTML = originalText;
            });
    });

    // 搜索功能
    document.getElementById('searchInput').addEventListener('input', function() {
        const searchTerm = this.value.toLowerCase();
        const merchantItems = document.querySelectorAll('.merchant-item');
        let hasVisibleItems = false;

        merchantItems.forEach(item => {
            const merchantName = item.getAttribute('data-merchantname').toLowerCase();
            const remarkName = item.querySelector('.remark-name').textContent.toLowerCase();

            if (merchantName.includes(searchTerm) || remarkName.includes(searchTerm)) {
                item.style.display = '';
                hasVisibleItems = true;
            } else {
                item.style.display = 'none';
            }
        });

        // 如果没有搜索结果，显示提示
        const merchantListBody = document.getElementById('merchantListBody');
        let noResultsMsg = merchantListBody.querySelector('.no-results');

        if (!hasVisibleItems) {
            if (!noResultsMsg) {
                noResultsMsg = document.createElement('div');
                noResultsMsg.className = 'no-results';
                noResultsMsg.textContent = '未找到匹配的商家';
                merchantListBody.appendChild(noResultsMsg);
            }
        } else if (noResultsMsg) {
            noResultsMsg.remove();
        }
    });
    function loadChat(merchantId, merchantName, avatarUrl_zjp) {
        currentMerchantId = merchantId;

        // 遍历所有 merchant-item，手动匹配 data-merchantid
        let $merchantItem = null;
        $('.merchant-item').each(function() {
            const id = $(this).data('merchantid'); // jQuery 自动转为 number 或 string
            if (String(id) === String(merchantId)) {
                $merchantItem = $(this);
                return false; // break
            }
        });

        if (!$merchantItem || $merchantItem.length === 0) {
            console.warn('未找到 merchantId =', merchantId, '的商家项');
            return;
        }

        // ✅ 移除未读红点
        $merchantItem.find('.unread-count').remove();
        $merchantItem.addClass('active').siblings().removeClass('active');

        // 更新聊天头部
        $('#current-merchant-name').text(merchantName);
        $('#chat-header').removeClass('d-none');
        $('#input-area').removeClass('d-none');
        $('#message-box').html('<div class="text-center text-muted">加载历史消息...</div>');

        // 加载消息
        $.get('${pageContext.request.contextPath}/messages/getMessageHistory2', {
            senderId: merchantId,
            receiverId: userId,
            senderType: 'merchant',
            receiverType: 'user'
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
            let isSent = msg.senderId_zjp == userId && msg.senderType_zjp === 'user';
            let className = isSent ? 'msg-sent' : 'msg-received';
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
            // 判断是否为文件（非图片）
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
        if (!currentMerchantId || !text) return;

        $.post('${pageContext.request.contextPath}/messages/sendMessage', {
            senderId: userId,
            senderType: 'user',
            receiverId: currentMerchantId,
            receiverType: 'merchant',
            message: text
        }, function () {
            // 清空输入框并刷新消息
            input.val('');
            loadChat(currentMerchantId,
                $(`.merchant-item[data-merchantid='${currentMerchantId}']`).data('merchantname'),
                '');
        });
    }

    function sendFile() {
        const fileInput = document.getElementById('file-input');
        const file = fileInput.files[0];
        if (!file || !currentMerchantId) return;

        const formData = new FormData();
        formData.append('file', file);
        formData.append('senderId', userId);
        formData.append('senderType', 'user');
        formData.append('receiverId', currentMerchantId);
        formData.append('receiverType', 'merchant');

        $.ajax({
            url: '${pageContext.request.contextPath}/messages/uploadMessageFile',
            type: 'POST',
            data: formData,
            processData: false,
            contentType: false,
            success: function (response) {
                if (response.success) {
                    loadChat(currentMerchantId,
                        $(`.merchant-item[data-merchantid='${currentMerchantId}']`).data('merchantname'),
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
</script>

</body>
</html>