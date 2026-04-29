<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的收藏</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet"/>
    <style>
        :root {
            --primary-color: #FF6B6B;
            --secondary-color: #4ECDC4;
            --accent-color: #FFE66D;
            --dark-color: #292F36;
            --light-color: #F7FFF7;
            --card-shadow: 0 3px 10px rgba(0, 0, 0, 0.08);
            --card-hover-shadow: 0 6px 15px rgba(0, 0, 0, 0.12);
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4edf5 100%);
            min-height: 100vh;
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

        footer {
            background-color: var(--dark-color);
            color: white;
            padding: 30px 0;
            margin-top: 50px;
        }

        .dropdown-menu {
            min-width: 200px;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
            border: none;
        }

        .dropdown-item {
            padding: 12px 16px;
            display: flex;
            align-items: center;
            transition: all 0.2s ease;
            color: rgba(255, 255, 255, 0.9);
        }

        .dropdown-item:hover,
        .dropdown-item:focus {
            background-color: var(--primary-color);
            color: white;
        }

        .dropdown-item i {
            width: 20px;
            text-align: center;
            margin-right: 10px;
        }

        .dropdown-divider {
            margin: 6px 0;
            border-color: rgba(255, 255, 255, 0.1);
        }

        /* 页面标题样式 */
        .page-header {
            text-align: center;
            margin-bottom: 1.5rem;
            padding: 1rem 0;
            background: linear-gradient(135deg, rgba(255,255,255,0.9) 0%, rgba(247,255,247,0.9) 100%);
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            position: relative;
            overflow: hidden;
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
        }

        .page-title {
            font-weight: 700;
            color: var(--dark-color);
            margin-bottom: 0.3rem;
            font-size: 1.8rem;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .page-subtitle {
            color: #6c757d;
            font-size: 0.95rem;
        }

        /* 卡片样式优化 - 更紧凑 */
        .package-card {
            border: none;
            border-radius: 12px;
            overflow: hidden;
            transition: all 0.3s ease;
            background-color: #fff;
            margin-bottom: 20px;
            box-shadow: var(--card-shadow);
            height: 100%;
        }

        .package-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--card-hover-shadow);
        }

        .package-img-container {
            position: relative;
            overflow: hidden;
            height: 160px; /* 减小图片高度 */
        }

        .package-img {
            height: 100%;
            width: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .package-card:hover .package-img {
            transform: scale(1.05);
        }

        .favorite-btn {
            position: absolute;
            top: 10px;
            right: 10px;
            background: rgba(255, 255, 255, 0.9);
            border: none;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            font-size: 1rem;
            z-index: 10;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
        }

        .favorite-btn:hover {
            background: white;
            transform: scale(1.1);
        }

        .package-content {
            padding: 1rem; /* 减小内边距 */
        }

        .package-title {
            font-weight: 700;
            color: var(--dark-color);
            margin-bottom: 0.5rem;
            font-size: 1.1rem; /* 减小字体大小 */
            line-height: 1.3;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .merchant-info {
            font-size: 0.8rem; /* 减小字体大小 */
            color: #6c757d;
            margin-bottom: 0.5rem;
        }

        .merchant-info i {
            width: 14px;
            margin-right: 4px;
        }

        .price-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 0.8rem;
        }

        .price {
            font-size: 1.3rem; /* 减小字体大小 */
            font-weight: bold;
            color: var(--primary-color);
        }

        .status-badge {
            font-size: 0.7rem;
            padding: 0.25em 0.5em;
            border-radius: 15px;
        }

        .package-details {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 0.4rem;
            margin-bottom: 1rem;
        }

        .detail-item {
            display: flex;
            align-items: center;
            font-size: 0.75rem; /* 减小字体大小 */
            color: #6c757d;
        }

        .detail-item i {
            margin-right: 4px;
            color: var(--secondary-color);
            width: 14px;
        }

        .action-btn {
            border-radius: 6px;
            font-weight: 600;
            padding: 0.4rem 0.8rem; /* 减小内边距 */
            font-size: 0.85rem;
            transition: all 0.3s ease;
            width: 100%;
        }

        /* 空状态样式 */
        .empty-state {
            text-align: center;
            padding: 2.5rem 1rem;
            background: white;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            margin: 1.5rem 0;
        }

        .empty-state-icon {
            font-size: 3rem;
            color: #dee2e6;
            margin-bottom: 1rem;
        }

        .empty-state h5 {
            color: #6c757d;
            margin-bottom: 0.8rem;
            font-size: 1.2rem;
        }

        .empty-state p {
            color: #adb5bd;
            margin-bottom: 1.2rem;
            font-size: 0.9rem;
        }

        /* 响应式调整 */
        @media (max-width: 768px) {
            .page-title {
                font-size: 1.5rem;
            }

            .package-details {
                grid-template-columns: 1fr;
            }

            .package-img-container {
                height: 140px;
            }

            .package-content {
                padding: 0.8rem;
            }
        }

        /* 在大屏幕上显示更多列 */
        @media (min-width: 1400px) {
            .col-xxl-3 {
                flex: 0 0 auto;
                width: 25%;
            }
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
    </style>
</head>
<body>
<!-- 引入导航栏片段 -->
<%@ include file="UserNavbar.jsp" %>
<!-- 主要内容区域 -->
<div class="container py-4">
    <!-- 页面标题区域 -->
    <div class="page-header">
        <h1 class="page-title">我的收藏</h1>
        <p class="page-subtitle">您喜爱的摄影套餐都在这里</p>
    </div>

    <c:choose>
        <c:when test="${empty favorites}">
            <!-- 空状态 -->
            <div class="empty-state">
                <div class="empty-state-icon">
                    <i class="fas fa-heart-broken"></i>
                </div>
                <h5>暂无收藏内容</h5>
                <p>快去浏览套餐，收藏你喜欢的摄影服务吧！</p>
                <a href="${pageContext.request.contextPath}/user/userMain" class="btn btn-primary">
                    <i class="fas fa-search me-2"></i>浏览套餐
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <!-- 优化网格布局，在大屏幕上显示更多列 -->
            <div class="row">
                <c:forEach items="${favorites}" var="fav">
                    <c:set var="pkg" value="${null}" />
                    <c:forEach items="${merchants}" var="merchant">
                        <c:if test="${merchant.merchantId_zjp == pkg.merchantId_zjp}">
                            <c:set var="matchedMerchant" value="${merchant}" />
                        </c:if>
                    </c:forEach>
                    <c:forEach items="${requestScope.packages}" var="p">
                        <c:if test="${p.packageId_zjp == fav.packageId_zjp}">
                            <c:set var="pkg" value="${p}" />
                            <c:set var="matchedMerchant" value="${null}" />
                            <c:forEach items="${merchants}" var="merchant">
                                <c:if test="${merchant.merchantId_zjp == p.merchantId_zjp}">
                                    <c:set var="matchedMerchant" value="${merchant}" />
                                </c:if>
                            </c:forEach>
                        </c:if>
                    </c:forEach>

                    <c:if test="${pkg != null && pkg.status_zjp == '上架'}">
                        <div class="col-12 col-sm-6 col-lg-4 col-xxl-3"> <!-- 在大屏幕上显示4列 -->
                            <div class="package-card">
                                <div class="package-img-container">
                                    <!-- 收藏按钮 -->
                                    <button class="favorite-btn"
                                            data-package-id="${pkg.packageId_zjp}"
                                            onclick="toggleFavorite(this)">
                                        <i class="fas fa-heart"
                                           style="color: #e74c3c;"
                                           data-original-color="#e74c3c"></i>
                                    </button>

                                    <!-- 样片图片 -->
                                    <c:set var="firstImage" value="${fn:split(pkg.sampleImages_zjp, ',')[0]}" />
                                    <img src="/${firstImage}" class="package-img" alt="${pkg.packageName_zjp}">
                                </div>

                                <div class="package-content">
                                    <!-- 套餐名称 -->
                                    <h5 class="package-title">${pkg.packageName_zjp}</h5>

                                    <!-- 商家信息 -->
                                    <div class="merchant-info">
                                        <div><i class="fas fa-store"></i> ${matchedMerchant.shopName_zjp}</div>
                                        <div><i class="fas fa-map-marker-alt"></i> ${matchedMerchant.city_zjp} ${matchedMerchant.district_zjp}</div>
                                    </div>

                                    <!-- 价格和状态 -->
                                    <div class="price-section">
                                        <span class="price">¥${pkg.price_zjp}</span>
                                        <span class="badge bg-success status-badge">${pkg.status_zjp}</span>
                                    </div>

                                    <!-- 套餐详情 -->
                                    <div class="package-details">
                                        <div class="detail-item">
                                            <i class="fas fa-clock"></i> ${pkg.shootingDuration_zjp}分钟
                                        </div>
                                        <div class="detail-item">
                                            <i class="fas fa-user"></i> 适合${pkg.personCount_zjp}人
                                        </div>
                                        <div class="detail-item">
                                            <i class="fas fa-camera"></i> 精修${pkg.retouched_zjp}张
                                        </div>
                                        <div class="detail-item">
                                            <i class="fas fa-images"></i> 底片${pkg.originalcount_zjp}张
                                        </div>
                                    </div>

                                    <!-- 操作按钮 -->
                                    <a href="${pageContext.request.contextPath}/package/toDetail?id=${pkg.packageId_zjp}&merchantId=${pkg.merchantId_zjp}"
                                       class="btn btn-outline-primary action-btn">
                                        <i class="fas fa-eye me-2"></i>查看详情
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:if>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<!-- 通用提示模态框 -->
<div class="modal fade" id="messageModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-body text-center p-5">
                <i class="fas fa-info-circle text-primary mb-4" style="font-size: 3rem;"></i>
                <h4 class="mb-3" id="messageModalTitle">操作成功</h4>
                <p id="messageModalBody">收藏成功！</p>
                <button type="button" class="btn btn-primary" data-bs-dismiss="modal">确定</button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.min.js"></script>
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

    function toggleFavorite(button) {
        const icon = button.querySelector('i');
        const packageId = button.getAttribute('data-package-id');
        const isCurrentlyFavorite = icon.style.color === 'rgb(231, 76, 60)' ||
            getComputedStyle(icon).color === 'rgb(231, 76, 60)';
        const action = isCurrentlyFavorite ? 'remove' : 'add';

        button.disabled = true;
        const originalColor = getComputedStyle(icon).color;

        // 视觉反馈：缩放动画
        icon.style.transform = 'scale(1.2)';
        setTimeout(() => {
            icon.style.transform = 'scale(1)';
        }, 200);

        const formData = new URLSearchParams();
        formData.append('packageId', packageId);
        formData.append('action', action);

        fetch('${pageContext.request.contextPath}/package/toggleFavorite', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                if (data && data.success) {
                    // 成功：更新颜色
                    const newColor = action === 'add' ? '#e74c3c' : '#95a5a6';
                    icon.style.color = newColor;
                    icon.setAttribute('data-original-color', newColor);

                    const title = action === 'add' ? '收藏成功' : '已取消收藏';
                    const message = action === 'add' ? '已加入收藏夹' : '已从收藏中移除';

                    if (action === 'remove') {
                        // 取消收藏后显示提示并刷新页面
                        showMessageModal(title, message, 'success', 'fa-check-circle');
                        // 模态框关闭后刷新页面
                        const modal = document.getElementById('messageModal');
                        modal.addEventListener('hidden.bs.modal', function () {
                            location.reload();
                        });
                    } else {
                        // 添加收藏只显示提示，不刷新
                        showMessageModal(title, message);
                    }
                } else {
                    throw new Error(data?.message || '操作失败');
                }
            })
            .catch(error => {
                // 失败：恢复颜色
                icon.style.color = originalColor;
                showMessageModal('操作失败', error.message, 'danger', 'fa-exclamation-circle');
            })
            .finally(() => {
                button.disabled = false;
            });
    }

    /**
     * 显示通用提示模态框
     */
    function showMessageModal(title, message, type = 'primary', icon = 'fa-info-circle') {
        const modalTitle = document.getElementById('messageModalTitle');
        const modalBody = document.getElementById('messageModalBody');
        const iconElement = document.querySelector('#messageModal .fas');

        if (!modalTitle || !modalBody || !iconElement) {
            console.error('Modal elements not found!');
            return;
        }

        modalTitle.textContent = title;
        modalBody.textContent = message;

        // 设置图标和颜色
        const color = type === 'danger' ? '#dc3545' :
            type === 'success' ? '#28a745' : '#007bff';
        iconElement.className = `fas ${icon} mb-4`;
        iconElement.style.color = color;

        const modal = new bootstrap.Modal(document.getElementById('messageModal'));
        modal.show();
    }

    // 页面加载完成后，同步所有收藏按钮的颜色（可选增强）
    document.addEventListener('DOMContentLoaded', function () {
        console.log("页面加载完成，收藏按钮已就绪。");
    });
</script>
</body>
</html>