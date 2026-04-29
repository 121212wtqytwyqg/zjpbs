<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的成片</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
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
            color: #333;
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

        .photo-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .photo-card {
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            background: white;
            border: none;
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        .photo-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
        }

        .card-header {
            background: linear-gradient(to right, var(--primary-color), var(--secondary-color));
            color: white;
            padding: 0.75rem 1rem;
            font-weight: 600;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card-body {
            padding: 1rem;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .merchant-info {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 0.75rem;
        }

        .merchant-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid var(--primary-color);
        }

        .merchant-details {
            flex-grow: 1;
        }

        .merchant-name {
            font-weight: 600;
            font-size: 0.95rem;
            margin-bottom: 0.1rem;
        }

        .merchant-phone {
            font-size: 0.8rem;
            color: #6c757d;
        }

        .package-info {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 0.75rem;
            margin-bottom: 0.75rem;
        }

        .package-name {
            font-weight: 600;
            color: var(--dark-color);
            font-size: 0.9rem;
            margin-bottom: 0.25rem;
        }

        .appointment-date {
            color: #6c757d;
            font-size: 0.8rem;
            display: flex;
            align-items: center;
            gap: 0.25rem;
        }

        .file-info {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin: 0.75rem 0;
            padding: 0.5rem;
            background: #f8f9fa;
            border-radius: 8px;
        }

        .file-icon {
            font-size: 24px;
            color: var(--primary-color);
        }

        .file-details {
            flex-grow: 1;
        }

        .file-name {
            font-weight: 500;
            font-size: 0.9rem;
            margin-bottom: 0.1rem;
            word-break: break-all;
        }

        .file-date {
            font-size: 0.75rem;
            color: #6c757d;
            display: flex;
            align-items: center;
            gap: 0.25rem;
        }

        .status-badge {
            font-size: 0.7rem;
            padding: 0.25rem 0.5rem;
            border-radius: 20px;
            font-weight: 500;
        }

        .status-badge.pending {
            background-color: #fff3cd;
            color: #856404;
        }

        .status-badge.confirmed {
            background-color: #d4edda;
            color: #155724;
        }

        .action-buttons {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 0.5rem;
            margin-top: auto;
        }

        .btn-action {
            padding: 0.5rem;
            font-size: 0.8rem;
            border-radius: 6px;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.25rem;
        }

        .btn-download {
            background: linear-gradient(to right, #4facfe, #00f2fe);
            color: white;
            border: none;
        }

        .btn-download:hover {
            background: linear-gradient(to right, #3aa8fd, #00d8fc);
            transform: scale(1.03);
        }

        .btn-review {
            background: linear-gradient(to right, #a8edea, #fed6e3);
            color: var(--dark-color);
            border: none;
        }

        .btn-review:hover {
            background: linear-gradient(to right, #98e8e5, #fecaca);
            transform: scale(1.03);
        }

        .btn-review:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        .no-data {
            text-align: center;
            padding: 40px 20px;
            color: #6c757d;
            grid-column: 1 / -1;
        }

        .filter-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
            padding: 0.75rem 1rem;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }

        .search-box {
            position: relative;
            flex-grow: 1;
            max-width: 300px;
        }

        .search-box input {
            padding-left: 2.5rem;
            border-radius: 20px;
            border: 1px solid #dee2e6;
        }

        .search-box i {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
        }

        .filter-options {
            display: flex;
            gap: 0.5rem;
        }

        .filter-btn {
            background: white;
            border: 1px solid #dee2e6;
            border-radius: 20px;
            padding: 0.4rem 0.8rem;
            font-size: 0.85rem;
            color: #495057;
            transition: all 0.2s;
        }

        .filter-btn:hover, .filter-btn.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        .results-count {
            font-size: 0.9rem;
            color: #6c757d;
        }

        footer {
            background-color: var(--dark-color);
            color: white;
            padding: 30px 0;
            margin-top: 50px;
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

        @media (max-width: 768px) {
            .photo-grid {
                grid-template-columns: 1fr;
            }

            .filter-bar {
                flex-direction: column;
                gap: 1rem;
                align-items: stretch;
            }

            .search-box {
                max-width: 100%;
            }

            .filter-options {
                flex-wrap: wrap;
                justify-content: center;
            }

            .results-count {
                text-align: center;
            }
        }
        #photoPreview {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 8px;
        }

        #photoPreview > div {
            position: relative;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            transition: transform 0.2s;
        }

        #photoPreview > div:hover {
            transform: scale(1.05);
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


<!-- 主内容区 -->
<div class="container my-4">
    <h2 class="text-center mb-3">📷 我的成片</h2>
    <p class="text-center text-muted mb-4">点击下载获取您的精美照片，确认后即可前往评论</p>

    <!-- 过滤和搜索栏 -->
    <div class="filter-bar">
        <div class="search-box">
            <i class="bi bi-search"></i>
            <input type="text" class="form-control" placeholder="搜索商家或套餐..." id="searchInput">
        </div>

        <div class="filter-options">
            <button class="filter-btn active" data-filter="all">全部</button>
            <button class="filter-btn" data-filter="confirmed">已确认</button>
            <button class="filter-btn" data-filter="pending">待确认</button>
        </div>

        <div class="results-count">
            共 <span id="totalCount">${fn:length(finalPhotos)}</span> 个成片
        </div>
    </div>

    <!-- 成片网格 -->
    <div class="photo-grid" id="photoGrid">
        <c:choose>
            <c:when test="${empty finalPhotos}">
                <div class="no-data">
                    <i class="fas fa-photo-film fa-3x mb-3 text-secondary"></i>
                    <h5>暂无成片</h5>
                    <p>您还没有收到任何成片，请耐心等待商家上传</p>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach items="${finalPhotos}" var="photo">
                    <!-- 提取文件名 -->
                    <c:set var="parts" value="${fn:split(photo.fileUrl_zjp, '/')}"/>
                    <c:set var="fileName" value="${parts[fn:length(parts) - 1]}"/>

                    <!-- 查找对应的预约信息 -->
                    <c:set var="appointment" value="${null}"/>
                    <c:forEach items="${appointments}" var="appt">
                        <c:if test="${appt.appointmentId_zjp == photo.appointmentId_zjp}">
                            <c:set var="appointment" value="${appt}"/>
                        </c:if>
                    </c:forEach>

                    <div class="photo-card" data-status="${photo.confirmed_zjp ? 'confirmed' : 'pending'}">
                        <div class="card-header">
                            <span>成片文件</span>
                            <span class="status-badge ${photo.confirmed_zjp ? 'confirmed' : 'pending'}">
                                    ${photo.confirmed_zjp ? '已确认' : '待确认'}
                            </span>
                        </div>

                        <div class="card-body">
                            <!-- 商家信息 -->
                            <c:if test="${not empty appointment}">
                                <c:forEach items="${merchants}" var="merchant">
                                    <c:if test="${merchant.merchantId_zjp == appointment.merchantId_zjp}">
                                        <div class="merchant-info">
                                            <img src="${empty sessionScope.m.avatarUrl_zjp ? '/img/photo119.jpg' : sessionScope.m.avatarUrl_zjp}" alt="${merchant.shopName_zjp}" class="merchant-avatar">
                                            <div class="merchant-details">
                                                <div class="merchant-name">${merchant.shopName_zjp}</div>
                                                <div class="merchant-phone">${merchant.phone_zjp}</div>
                                            </div>
                                        </div>
                                    </c:if>
                                </c:forEach>

                                <!-- 套餐信息 -->
                                <div class="package-info">
                                    <c:forEach items="${packages}" var="pkg">
                                        <c:if test="${pkg.packageId_zjp == appointment.packageId_zjp}">
                                            <div class="package-name">${pkg.packageName_zjp}</div>
                                        </c:if>
                                    </c:forEach>
                                    <div class="appointment-date">
                                        <i class="bi bi-calendar"></i>
                                            ${appointment.appointmentTime_zjp}
                                    </div>
                                </div>
                            </c:if>

                            <!-- 文件信息 -->
                            <div class="file-info">
                                <i class="fas fa-file-archive file-icon"></i>
                                <div class="file-details">
                                    <div class="file-name">${fileName}</div>
                                    <div class="file-date">
                                        <i class="bi bi-clock"></i>
                                            ${photo.createdTime_zjp}
                                    </div>
                                </div>
                            </div>

                            <!-- 操作按钮 -->
                            <div class="action-buttons">
                                <a href="${pageContext.request.contextPath}/photos/downloadFinalPhoto?fileUrl=${photo.fileUrl_zjp}&id=${photo.finalPhotoId_zjp}"
                                   class="btn btn-download btn-action"
                                   onclick="markAsConfirmed(${photo.finalPhotoId_zjp}, ${photo.appointmentId_zjp}, this)">
                                    <i class="bi bi-download"></i> 下载
                                </a>
                                <a href="javascript:void(0)" class="btn btn-review btn-action open-review-modal"
                                   data-appointment-id="${photo.appointmentId_zjp}"
                                    ${!photo.confirmed_zjp ? 'disabled' : ''}>
                                    <i class="bi bi-chat-left-text"></i> 评论
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- 评论模态框 -->
<div class="modal fade" id="reviewModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">发表评论</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">评分</label>
                    <div class="rating-stars" style="font-size: 2rem; color: #FFD700;">
                        <i class="far fa-star" data-value="1"></i>
                        <i class="far fa-star" data-value="2"></i>
                        <i class="far fa-star" data-value="3"></i>
                        <i class="far fa-star" data-value="4"></i>
                        <i class="far fa-star" data-value="5"></i>
                    </div>
                    <input type="hidden" id="ratingInput" value="0">
                </div>

                <div class="mb-3">
                    <label for="reviewContent" class="form-label">评论内容</label>
                    <textarea class="form-control" id="reviewContent" rows="4" maxlength="500" placeholder="分享您的拍摄体验..."></textarea>
                    <div class="form-text">最多500字</div>
                </div>

                <div class="mb-3">
                    <label for="reviewPhotos" class="form-label">上传照片（可选）</label>
                    <input type="file" class="form-control" id="reviewPhotos" accept="image/*" multiple>
                    <div class="form-text">支持多图上传</div>
                    <div id="photoPreview" class="d-flex flex-wrap mt-2 gap-2"></div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary" id="submitReviewBtn">提交评论</button>
            </div>
        </div>
    </div>
</div>
<!-- 查看评论模态框 -->
<div class="modal fade" id="viewReviewModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">您的评论</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">评分</label>
                    <div id="viewRating" style="font-size: 2rem; color: #FFD700;"></div>
                </div>
                <div class="mb-3">
                    <label class="form-label">评论内容</label>
                    <p id="viewContent" class="form-control-plaintext"></p>
                </div>
                <div class="mb-3">
                    <label class="form-label">评论图片</label>
                    <div id="viewPhotos" class="d-flex flex-wrap gap-2"></div>
                </div>
                <div class="text-muted small">
                    <i class="bi bi-clock"></i> <span id="viewTime"></span>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">关闭</button>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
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

    let selectedReviewFiles = []; // 存储已选文件对象（用于上传）

    document.getElementById('reviewPhotos').addEventListener('change', function () {
        const files = this.files;
        const preview = document.getElementById('photoPreview');
        let addedCount = 0;

        // 将 FileList 转为数组并过滤
        Array.from(files).forEach(file => {
            if (!file.type.startsWith('image/')) {
                alert(`跳过非图片文件: ${file.name}`);
                return;
            }

            if (file.size > 5 * 1024 * 1024) { // 5MB限制
                alert(`图片 "${file.name}" 超过5MB，已跳过`);
                return;
            }

            // 检查是否已存在（基于文件名+大小）
            const isDuplicate = selectedReviewFiles.some(f => f.name === file.name && f.size === file.size);
            if (isDuplicate) {
                alert(`文件 "${file.name}" 已添加，跳过重复`);
                return;
            }

            // 添加到数组
            selectedReviewFiles.push(file);
            addedCount++;

            // 创建预览元素
            const container = document.createElement('div');
            container.style.position = 'relative';
            container.style.width = '80px';
            container.style.height = '80px';
            container.style.borderRadius = '8px';
            container.style.overflow = 'hidden';
            container.style.boxShadow = '0 2px 6px rgba(0,0,0,0.1)';
            container.dataset.fileName = file.name; // 标记用于删除

            const img = document.createElement('img');
            img.src = URL.createObjectURL(file);
            img.style.width = '100%';
            img.style.height = '100%';
            img.style.objectFit = 'cover';

            // 删除按钮
            const removeBtn = document.createElement('button');
            removeBtn.type = 'button';
            removeBtn.innerHTML = '<i class="fas fa-times text-white"></i>';
            removeBtn.style.position = 'absolute';
            removeBtn.style.top = '0';
            removeBtn.style.right = '0';
            removeBtn.style.background = 'rgba(220, 53, 69, 0.9)';
            removeBtn.style.border = 'none';
            removeBtn.style.width = '24px';
            removeBtn.style.height = '24px';
            removeBtn.style.borderRadius = '50%';
            removeBtn.style.padding = '0';
            removeBtn.style.cursor = 'pointer';
            removeBtn.style.fontSize = '12px';
            removeBtn.style.display = 'flex';
            removeBtn.style.alignItems = 'center';
            removeBtn.style.justifyContent = 'center';
            removeBtn.title = '删除图片';

            removeBtn.addEventListener('click', function () {
                // 从预览中移除
                container.remove();
                // 从数组中移除
                selectedReviewFiles = selectedReviewFiles.filter(f => !(f.name === file.name && f.size === file.size));
                // 更新文件输入（保持同步）
                updateFileInputFromSelectedFiles();
                // 更新计数
                updatePreviewCount();
            });

            container.appendChild(img);
            container.appendChild(removeBtn);
            preview.appendChild(container);
        });

        if (addedCount > 0) {
            updatePreviewCount();
        }

        // 清空 input，避免无法重复选择同一文件
        this.value = '';
    });

    // 更新文件输入框的值（模拟多文件选择）
    function updateFileInputFromSelectedFiles() {
        const dataTransfer = new DataTransfer();
        selectedReviewFiles.forEach(file => dataTransfer.items.add(file));
        document.getElementById('reviewPhotos').files = dataTransfer.files;
    }

    // 更新预览数量提示
    function updatePreviewCount() {
        const count = selectedReviewFiles.length;
        const formText = document.querySelector('#reviewPhotos + .form-text');
        formText.textContent = `已选择 ${count} 张图片（支持多图上传，最多10张）`;

        // 可选：限制最多10张
        if (count >= 10) {
            document.getElementById('reviewPhotos').disabled = true;
            formText.textContent += ' ✅ 已达上限';
        } else {
            document.getElementById('reviewPhotos').disabled = false;
        }
    }

    // 初始化时也更新一次
    updatePreviewCount();

    // 动态绑定评论按钮事件
    document.addEventListener('DOMContentLoaded', function () {
        document.querySelectorAll('.open-review-modal').forEach(btn => {
            const appointmentId = btn.dataset.appointmentId;

            fetch('${pageContext.request.contextPath}/reviews/getReview?appointmentId=' + appointmentId)
                .then(res => {
                    if (!res.ok) {
                        throw new Error(`HTTP error! status: ${res.status}`);
                    }
                    // 检查是否有内容
                    const contentType = res.headers.get('content-type');
                    if (!contentType || !contentType.includes('application/json')) {
                        throw new Error('Response is not JSON');
                    }
                    return res.text(); // 先用 text() 读取，避免空 body 报错
                })
                .then(text => {
                    // 如果是空字符串，表示没有评论
                    if (text.trim() === '') {
                        // 未评论
                        btn.onclick = function () {
                            openReviewModal(appointmentId);
                        };
                        return;
                    }
                    // 尝试解析 JSON
                    try {
                        const review = JSON.parse(text);
                        if (review) {
                            btn.innerHTML = '<i class="bi bi-eye"></i> 查看评论';
                            btn.classList.remove('btn-review');
                            btn.classList.add('btn-outline-secondary');
                            btn.onclick = function () {
                                openViewReviewModal(review);
                            };
                        } else {
                            btn.onclick = function () {
                                openReviewModal(appointmentId);
                            };
                        }
                    } catch (e) {
                        console.error('JSON parse error:', e, text);
                        btn.onclick = function () {
                            openReviewModal(appointmentId);
                        };
                    }
                })
                .catch(err => {
                    console.error('Fetch error:', err);
                    // 出错时默认为未评论状态
                    btn.onclick = function () {
                        openReviewModal(appointmentId);
                    };
                });
        });
    });
    // 打开评论模态框
    function openReviewModal(appointmentId) {
        document.getElementById('ratingInput').value = 0;
        initStars(0);
        document.getElementById('reviewContent').value = '';
        document.getElementById('reviewPhotos').value = '';
        document.getElementById('photoPreview').innerHTML = '';

        const modal = new bootstrap.Modal(document.getElementById('reviewModal'));
        modal.show();

        document.getElementById('submitReviewBtn').onclick = function () {
            const rating = document.getElementById('ratingInput').value;
            const content = document.getElementById('reviewContent').value.trim();

            if (!rating || rating < 1) {
                alert('请评分');
                return;
            }
            if (!content) {
                alert('请输入评论内容');
                return;
            }

            const formData = new FormData();
            formData.append('appointmentId', appointmentId);
            formData.append('rating', rating);
            formData.append('content', content);

            // 上传图片（使用 selectedReviewFiles）
            if (selectedReviewFiles.length > 0) {
                selectedReviewFiles.forEach((file, index) => {
                    formData.append('photos', file); // 后端接收 List<MultipartFile>
                });
            }

            // 显示加载状态
            const submitBtn = document.getElementById('submitReviewBtn');
            const originalText = submitBtn.innerHTML;
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status"></span> 提交中...';

            fetch('${pageContext.request.contextPath}/reviews/submitReview', {
                method: 'POST',
                body: formData
            })
                .then(response => {
                    if (!response.ok) {
                        throw new Error(`HTTP ${response.status}: ${response.statusText}`);
                    }
                    // 检查是否为 JSON
                    const contentType = response.headers.get('content-type');
                    if (!contentType || !contentType.includes('application/json')) {
                        return response.text().then(text => {
                            console.error('非JSON响应:', text);
                            throw new Error('服务器返回了非JSON数据，可能是500错误页面');
                        });
                    }
                    return response.json();
                })
                .then(data => {
                    if (data.success) {
                        alert('评论提交成功！');
                        location.reload();
                    } else {
                        alert('提交失败: ' + data.message);
                    }
                })
                .catch(err => {
                    console.error('评论提交失败:', err);
                    alert('网络错误或服务器异常，请稍后重试');
                });
        };
    }


    // 打开查看评论模态框
    function openViewReviewModal(review) {
        const modal = new bootstrap.Modal(document.getElementById('viewReviewModal'));
        document.getElementById('viewContent').textContent = review.content_zjp;

        // 显示评分星星
        const viewRating = document.getElementById('viewRating');
        viewRating.innerHTML = '';
        for (let i = 1; i <= 5; i++) {
            const star = document.createElement('i');
            star.className = i <= review.rating_zjp ? 'fas fa-star' : 'far fa-star';
            viewRating.appendChild(star);
        }

        // 显示时间
        document.getElementById('viewTime').textContent = new Date(review.createdTime_zjp).toLocaleString();

        // 显示图片
        const viewPhotos = document.getElementById('viewPhotos');
        viewPhotos.innerHTML = '';
        if (review.photos_zjp) {
            const urls = review.photos_zjp.split(',');
            urls.forEach(url => {
                const img = document.createElement('img');
                img.src = url;
                img.style.width = '80px';
                img.style.height = '80px';
                img.style.objectFit = 'cover';
                img.style.borderRadius = '8px';
                viewPhotos.appendChild(img);
            });
        }

        modal.show();
    }

    // 标记为已确认
    function markAsConfirmed(photoId, appointmentId,element) {
        // 发送请求到服务器更新确认状态

        fetch('${pageContext.request.contextPath}/photos/markAsConfirmed?id=' + photoId + '&appointmentId=' + appointmentId, {
            method: 'POST'
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    // 更新UI状态
                    const card = element.closest('.photo-card');
                    const badge = card.querySelector('.status-badge');
                    badge.classList.remove('pending');
                    badge.classList.add('confirmed');
                    badge.textContent = '已确认';

                    // 更新数据状态
                    card.setAttribute('data-status', 'confirmed');

                    // 启用评论按钮
                    const reviewBtn = card.querySelector('.btn-review');
                    reviewBtn.removeAttribute('disabled');

                    // 更新筛选计数
                    updateFilterCounts();
                }
            })
            .catch(error => console.error('Error:', error));
    }

    // 搜索和过滤功能
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.getElementById('searchInput');
        const filterButtons = document.querySelectorAll('.filter-btn');
        const photoCards = document.querySelectorAll('.photo-card');

        // 搜索功能
        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();

            photoCards.forEach(card => {
                const merchantName = card.querySelector('.merchant-name')?.textContent.toLowerCase() || '';
                const packageName = card.querySelector('.package-name')?.textContent.toLowerCase() || '';
                const fileName = card.querySelector('.file-name')?.textContent.toLowerCase() || '';

                const matchesSearch = merchantName.includes(searchTerm) ||
                    packageName.includes(searchTerm) ||
                    fileName.includes(searchTerm);

                card.style.display = matchesSearch ? '' : 'none';
            });

            updateVisibleCount();
        });

        // 过滤功能
        filterButtons.forEach(button => {
            button.addEventListener('click', function() {
                const filter = this.getAttribute('data-filter');

                // 更新按钮激活状态
                filterButtons.forEach(btn => btn.classList.remove('active'));
                this.classList.add('active');

                // 应用过滤
                photoCards.forEach(card => {
                    if (filter === 'all') {
                        card.style.display = '';
                    } else {
                        const status = card.getAttribute('data-status');
                        card.style.display = status === filter ? '' : 'none';
                    }
                });

                updateVisibleCount();
            });
        });

        function updateVisibleCount() {
            const visibleCards = document.querySelectorAll('.photo-card:not([style*="display: none"])').length;
            document.getElementById('totalCount').textContent = visibleCards;
        }
    });

    // 星星评分
    function initStars(rating = 0) {
        const stars = document.querySelectorAll('.rating-stars i');
        stars.forEach(star => {
            const value = parseInt(star.dataset.value);
            star.className = value <= rating ? 'fas fa-star' : 'far fa-star';
        });
    }

    document.querySelectorAll('.rating-stars i').forEach(star => {
        star.addEventListener('click', function () {
            const rating = parseInt(this.dataset.value);
            document.getElementById('ratingInput').value = rating;
            initStars(rating);
        });

        star.addEventListener('mouseover', function () {
            const rating = parseInt(this.dataset.value);
            initStars(rating);
        });

        star.addEventListener('mouseout', function () {
            const current = parseInt(document.getElementById('ratingInput').value);
            initStars(current);
        });
    });
</script>
</body>
</html>