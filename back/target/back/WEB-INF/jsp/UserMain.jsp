<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html>
<head>
    <title>首页</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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

        /* 套餐卡片样式 - 更新 */
        .package-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            transition: all 0.3s;
            margin-bottom: 25px;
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
            color: #4CD97B;
        }

        .merchant-name {
            color: var(--dark-color);
            font-weight: 600;
            margin-bottom: 10px;
        }

        .section-title {
            position: relative;
            margin-bottom: 30px;
            color: var(--dark-color);
        }

        .section-title:after {
            content: "";
            position: absolute;
            left: 0;
            bottom: -10px;
            width: 60px;
            height: 4px;
            background: linear-gradient(to right, var(--primary-color), var(--secondary-color));
            border-radius: 2px;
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

        .style-item.active {
            background: linear-gradient(to right, var(--primary-color), var(--secondary-color));
            color: white;
        }

        .style-item.active .style-icon {
            color: white;
        }

        .btn-book {
            background-color: var(--primary-color);
            color: white;
            border: none;
            border-radius: 8px;
            padding: 8px 20px;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-book:hover {
            background-color: #ff5252;
            transform: translateY(-2px);
        }

        .favorite-btn-simple {
            transition: transform 0.2s ease;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: none;
            border: none;
            padding: 0;
            font-size: 1.5rem;
        }

        .favorite-btn-simple:hover i {
            transform: scale(1.2);
        }

        .favorite-btn-simple:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            pointer-events: none;
        }

        @media (max-width: 768px) {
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
        .package-card {
            cursor: pointer;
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
<!-- 主要内容 -->
<div class="container my-5">
    <!-- 风格分类 -->
    <h2 class="section-title">写真风格</h2>
    <!-- 搜索和过滤栏 -->
    <div class="filter-bar">
        <div class="search-box">
            <i class="fas fa-search"></i>
            <input type="text" class="form-control" placeholder="搜索套餐、商家或地址..." id="searchInput">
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

    <!-- 套餐展示 -->
    <div class="package-section mt-5">
        <h2 class="section-title">推荐套餐</h2>
        <div class="row" id="packageGrid">
            <c:forEach items="${packageList}" var="pkg">
                <div class="col-lg-4 col-md-6 package-item"
                     data-style-id="${pkg.styleId_zjp}">
                    <div class="package-card"
                         data-href="${pageContext.request.contextPath}/package/toDetail?id=${pkg.packageId_zjp}&merchantId=${pkg.merchantId_zjp}"
                         style="position: relative;">
                        <div class="package-img-container">
                            <c:set var="firstImage" value="${fn:split(pkg.sampleImages_zjp, ',')[0]}" />
                            <img src="/${firstImage}" class="package-img" alt="${pkg.packageName_zjp}">
                        </div>
                        <div class="package-info">
                            <div class="package-header">
                                <div>
                                    <h4 class="package-name">${pkg.packageName_zjp}</h4>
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
                            <c:set var="merchant" value="${null}" />
                            <c:forEach items="${merchantList}" var="m">
                                <c:if test="${m.merchantId_zjp eq pkg.merchantId_zjp}">
                                    <c:set var="merchant" value="${m}" />
                                </c:if>
                            </c:forEach>
                            <p class="merchant-name">
                                <i class="fas fa-store me-2"></i>${merchant.merchantName_zjp}--${merchant.city_zjp}${merchant.district_zjp ne '' ? ' · ' : ''}${merchant.district_zjp}
                            </p>
                            <p class="package-description">
                                    ${pkg.containsContent_zjp}
                            </p>
                            <div class="package-footer">
                                <span class="package-status status-available">
                                    可预约
                                </span>
                                <div class="d-flex">
                                    <button class="btn btn-book me-2" onclick="showBookingModal(
                                            '${pkg.packageId_zjp}',
                                            '${pkg.packageName_zjp}',
                                            '${merchant.merchantId_zjp}',
                                            '${merchant.merchantName_zjp}',
                                            '${pkg.depositAmount_zjp}',
                                            '${pkg.scene_zjp}'
                                            )">立即预约</button>
                                    <button class="btn favorite-btn-simple"
                                            data-package-id="${pkg.packageId_zjp}"
                                            onclick="toggleFavoriteSimple(this)">
                                        <c:set var="isFavorite" value="false" />
                                        <c:forEach items="${favorites}" var="fav">
                                            <c:if test="${fav.packageId_zjp eq pkg.packageId_zjp and fav.status_zjp eq 1}">
                                                <c:set var="isFavorite" value="true" />
                                            </c:if>
                                        </c:forEach>
                                        <i class="fas fa-heart"
                                           style="color: ${isFavorite eq 'true' ? '#e74c3c' : '#95a5a6'};"
                                           data-original-color="${isFavorite eq 'true' ? '#e74c3c' : '#95a5a6'}"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>

<!-- 预约弹窗 -->
<div class="modal fade" id="bookingModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">预约套餐</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form id="bookingForm" action="${pageContext.request.contextPath}/appointment/addAppointment" method="post">
                <input type="hidden" id="packageId" name="packageId_zjp" value="">
                <input type="hidden" id="merchantId" name="merchantId_zjp" value="">
                <input type="hidden" id="scene" name="scene_zjp" value="">
                <input type="hidden" id="depositAmountValue" name="depositAmount_zjp" value="">
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">套餐名称</label>
                        <input type="text" class="form-control" id="packageName" readonly>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">商家名称</label>
                        <input type="text" class="form-control" id="merchantName" readonly>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">扣押积分</label>
                        <input type="text" class="form-control" id="deposit" readonly>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">预约时间</label>
                        <input type="datetime-local" class="form-control" name="appointmentTime_zjp" id="appointmentTime" required>
                        <small class="text-muted">请选择未来的时间</small>
                    </div>
                    <div class="mb-3" id="addressField" style="display: none;">
                        <label class="form-label">拍摄地址</label>
                        <input type="text" class="form-control" name="address_zjp">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">特殊需求</label>
                        <textarea class="form-control" name="specialRequests_zjp" rows="3"></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="submit" class="btn btn-primary">提交预约</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- 成功提示弹窗 -->
<div class="modal fade" id="successModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-body text-center p-5">
                <i class="fas fa-check-circle text-success mb-4" style="font-size: 3rem;"></i>
                <h4 class="mb-3">预约成功!</h4>
                <p>您的预约已提交，商家会尽快确认</p>
                <button type="button" class="btn btn-primary" data-bs-dismiss="modal">确定</button>
            </div>
        </div>
    </div>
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

    // 收藏功能
    function toggleFavoriteSimple(button) {
        const icon = button.querySelector('i');
        const packageId = button.getAttribute('data-package-id');
        const isCurrentlyFavorite = icon.style.color === 'rgb(231, 76, 60)' ||
            getComputedStyle(icon).color === 'rgb(231, 76, 60)';
        const action = isCurrentlyFavorite ? 'remove' : 'add';

        button.disabled = true;
        const originalColor = getComputedStyle(icon).color;

        icon.style.transform = 'scale(1.2)';
        setTimeout(() => { icon.style.transform = 'scale(1)' }, 200);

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
                    const newColor = action === 'add' ? '#e74c3c' : '#95a5a6';
                    icon.style.color = newColor;
                    icon.setAttribute('data-original-color', newColor);

                    const title = action === 'add' ? '收藏成功' : '已取消收藏';
                    const message = action === 'add' ? '已加入收藏夹' : '已从收藏中移除';
                    showMessageModal(title, message);
                } else {
                    throw new Error(data?.message || '操作失败');
                }
            })
            .catch(error => {
                icon.style.color = originalColor;
                showMessageModal('操作失败', error.message, 'danger', 'fa-exclamation-circle');
            })
            .finally(() => {
                button.disabled = false;
            });
    }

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

        const color = type === 'danger' ? '#dc3545' :
            type === 'success' ? '#28a745' : '#007bff';
        iconElement.className = `fas ${icon} mb-4`;
        iconElement.style.color = color;

        const modal = new bootstrap.Modal(document.getElementById('messageModal'));
        modal.show();
    }

    document.addEventListener('DOMContentLoaded', function () {
        document.querySelectorAll('.favorite-btn-simple').forEach(btn => {
            const icon = btn.querySelector('i');
            const currentColor = window.getComputedStyle(icon).color;
            const isRed = currentColor === 'rgb(231, 76, 60)';
            icon.style.color = isRed ? '#e74c3c' : '#95a5a6';
        });
    });

    function showBookingModal(packageId, packageName, merchantId, merchantName, deposit, scene) {
        try {
            const modalEl = document.getElementById('bookingModal');
            if (!modalEl) {
                console.error('Modal element not found');
                return;
            }

            const modal = new bootstrap.Modal(modalEl);

            document.getElementById('packageId').value = packageId;
            document.getElementById('packageName').value = packageName;
            document.getElementById('merchantId').value = merchantId;
            document.getElementById('merchantName').value = merchantName;
            document.getElementById('deposit').value = deposit;
            document.getElementById('depositAmountValue').value = deposit.replace('¥', '');
            document.getElementById('scene').value = scene;

            const now = new Date();
            const timezoneOffset = now.getTimezoneOffset() * 60000;
            const localISOTime = new Date(now - timezoneOffset).toISOString().slice(0, 16);
            document.getElementById('appointmentTime').min = localISOTime;

            const addressField = document.getElementById('addressField');
            const addressInput = document.querySelector('input[name="address_zjp"]');

            if (scene === '室内') {
                addressField.style.display = 'none';
            } else {
                addressField.style.display = 'block';
                addressInput.value = '';
            }

            modal.show();
        } catch (e) {
            console.error('Error showing booking modal:', e);
            alert('无法打开预约窗口，请刷新页面重试');
        }
    }

    document.addEventListener('DOMContentLoaded', function() {
        const bookingForm = document.getElementById('bookingForm');
        document.querySelectorAll('.package-card').forEach(card => {
            card.addEventListener('click', function (e) {
                // 如果点击的是按钮（预约/收藏），不跳转
                if (e.target.closest('.btn-book') || e.target.closest('.favorite-btn-simple')) {
                    return;
                }
                const href = this.getAttribute('data-href');
                if (href) {
                    window.location.href = href;
                }
            });
        });
        if (bookingForm) {
            bookingForm.addEventListener('submit', function(e) {
                e.preventDefault();

                const appointmentTimeInput = document.getElementById('appointmentTime');
                const selectedTime = new Date(appointmentTimeInput.value);
                const now = new Date();

                if (selectedTime <= now) {
                    alert('请选择未来的时间进行预约');
                    return;
                }

                const scene = document.getElementById('scene').value;
                if (scene === '室外') {
                    const address = document.querySelector('input[name="address_zjp"]').value;
                    if (!address || address.trim() === '') {
                        alert('请填写拍摄地址');
                        return;
                    }
                }

                const submitBtn = this.querySelector('button[type="submit"]');
                const originalText = submitBtn.textContent;
                submitBtn.disabled = true;
                submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> 提交中...';

                fetch(this.action, {
                    method: 'POST',
                    body: new FormData(this)
                })
                    .then(response => {
                        if (!response.ok) {
                            return response.text().then(text => {
                                throw new Error(text || '网络响应不正常');
                            });
                        }
                        return response.json();
                    })
                    .then(data => {
                        if(data.success) {
                            const modal = bootstrap.Modal.getInstance(document.getElementById('bookingModal'));
                            modal.hide();

                            const successModal = new bootstrap.Modal(document.getElementById('successModal'));
                            successModal.show();

                            bookingForm.reset();

                            setTimeout(() => {
                                successModal.hide();
                            }, 3000);
                        } else {
                            alert('预约失败: ' + (data.message || '未知错误'));
                        }
                    })
                    .catch(error => {
                        console.error('Error:', error);
                        alert('发生错误，请重试: ' + error.message);
                    })
                    .finally(() => {
                        submitBtn.disabled = false;
                        submitBtn.textContent = originalText;
                    });
            });
        }

        const searchInput = document.getElementById('searchInput');
        const filterButtons = document.querySelectorAll('.filter-btn');
        const packageItems = document.querySelectorAll('.package-item');

        updateVisibleCount();

        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();
            packageItems.forEach(item => {
                const packageName = item.querySelector('.package-name')?.textContent.toLowerCase() || '';
                const merchantName = item.querySelector('.merchant-name')?.textContent.toLowerCase() || '';
                // 添加地址搜索
                const merchantCity = item.querySelector('.merchant-name')?.textContent.toLowerCase() || '';
                const matchesSearch = packageName.includes(searchTerm) ||
                    merchantName.includes(searchTerm) ||
                    merchantCity.includes(searchTerm);
                const currentFilter = document.querySelector('.filter-btn.active')?.dataset.filter;
                const styleMatch = currentFilter === 'all' || item.dataset.styleId === currentFilter;
                item.style.display = (matchesSearch && styleMatch) ? '' : 'none';
            });
            updateVisibleCount();
        });

        filterButtons.forEach(button => {
            button.addEventListener('click', function() {
                const filter = this.dataset.filter;
                filterButtons.forEach(btn => btn.classList.remove('active'));
                this.classList.add('active');

                packageItems.forEach(item => {
                    if (filter === 'all') {
                        item.style.display = '';
                    } else {
                        item.style.display = item.dataset.styleId === filter ? '' : 'none';
                    }
                });

                const searchTerm = searchInput.value.toLowerCase();
                if (searchTerm) {
                    packageItems.forEach(item => {
                        if (item.style.display !== 'none') {
                            const packageName = item.querySelector('.package-name')?.textContent.toLowerCase() || '';
                            const merchantName = item.querySelector('.merchant-name')?.textContent.toLowerCase() || '';
                            const matchesSearch = packageName.includes(searchTerm) || merchantName.includes(searchTerm);
                            item.style.display = matchesSearch ? '' : 'none';
                        }
                    });
                }

                updateVisibleCount();
            });
        });

        function updateVisibleCount() {
            const visibleItems = document.querySelectorAll('.package-item:not([style*="display: none"])').length;
            document.getElementById('totalCount').textContent = visibleItems;
        }
    });
</script>
</body>
</html>