<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>在线选片</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #FF6B6B;
            --secondary-color: #4ECDC4;
            --accent-color: #FFE66D;
            --dark-color: #292F36;
            --light-color: #F7FFF7;
        }

        body {
            font-family: 'Microsoft YaHei', sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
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

        .container-fluid {
            max-width: 1300px;
            margin: 0 auto;
            padding: 20px;
        }

        /* 搜索和过滤栏 */
        .filter-bar {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            align-items: center;
        }

        .search-box {
            position: relative;
            flex: 1;
            min-width: 350px;
        }

        .search-box i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #666;
        }

        .search-box input {
            width: 100%;
            padding: 10px 10px 10px 35px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }

        .filter-options {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .filter-btn {
            padding: 8px 16px;
            border: 1px solid #ddd;
            background: white;
            border-radius: 20px;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 14px;
        }

        .filter-btn.active {
            background: #007bff;
            color: white;
            border-color: #007bff;
        }

        .results-count {
            color: #666;
            font-size: 14px;
        }

        /* 卡片布局 */
        .appointments-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .appointment-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .appointment-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
        }

        .card-image {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-bottom: 1px solid #eee;
        }

        .card-content {
            padding: 15px;
        }

        .card-title {
            font-size: 16px;
            font-weight: bold;
            margin-bottom: 8px;
            color: #333;
        }

        .card-info {
            font-size: 13px;
            color: #666;
            margin-bottom: 5px;
        }

        .status-badge {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 12px;
            font-size: 12px;
            margin-top: 8px;
        }

        .status-pending { background: #fff3cd; color: #856404; }
        .status-completed { background: #d1ecf1; color: #0c5460; }
        .status-uploading { background: #d4edda; color: #155724; }
        .status-selecting { background: #cce7ff; color: #004085; }
        .status-selected { background: #e2e3e5; color: #383d41; }

        .view-btn {
            display: block;
            width: 100%;
            padding: 10px;
            background: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 10px;
            text-align: center;
            text-decoration: none;
            font-size: 14px;
            transition: background 0.3s;
        }

        .view-btn:hover {
            background: #0056b3;
        }

        /* 空状态 */
        .empty-state {
            text-align: center;
            padding: 50px 20px;
            color: #666;
        }

        .empty-state i {
            font-size: 48px;
            margin-bottom: 15px;
            color: #ccc;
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

        /* 响应式设计 */
        @media (max-width: 1200px) {
            .appointments-grid {
                grid-template-columns: repeat(3, 1fr);
            }
        }

        @media (max-width: 768px) {
            .appointments-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .filter-bar {
                flex-direction: column;
                align-items: stretch;
            }
        }

        @media (max-width: 480px) {
            .appointments-grid {
                grid-template-columns: 1fr;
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
    </style>
</head>
<body>
<!-- 引入导航栏片段 -->
<%@ include file="UserNavbar.jsp" %>

<div class="container-fluid">
    <!-- 搜索和过滤栏 -->
    <div class="filter-bar">
        <div class="search-box">
            <i class="fas fa-search"></i>
            <input type="text" class="form-control" placeholder="搜索商家或套餐..." id="searchInput">
        </div>

        <div class="filter-options">
            <button class="filter-btn active" data-filter="all">全部</button>
            <button class="filter-btn" data-filter="待上传">待上传</button>
            <button class="filter-btn" data-filter="待选片">待选片</button>
            <button class="filter-btn" data-filter="已选片">已选片</button>
        </div>

        <div class="results-count">
            共 <span id="totalCount">${fn:length(appointments)}</span> 个预约
        </div>
    </div>

    <!-- 预约卡片区域 -->
    <c:if test="${empty appointments}">
        <div class="empty-state">
            <i class="fas fa-images"></i>
            <h3>暂无预约记录</h3>
            <p>您还没有可以选片的预约记录</p>
        </div>
    </c:if>

    <div class="appointments-grid" id="appointmentsContainer">
        <c:forEach items="${appointments}" var="appointment">
            <c:set var="merchant" value="${null}"/>
            <c:set var="pkg" value="${null}"/>

            <!-- 查找对应的商家和套餐信息 -->
            <c:forEach items="${m}" var="merchantItem">
                <c:if test="${merchantItem.merchantId_zjp == appointment.merchantId_zjp}">
                    <c:set var="merchant" value="${merchantItem}"/>
                </c:if>
            </c:forEach>

            <c:forEach items="${packages}" var="packageItem">
                <c:if test="${packageItem.packageId_zjp == appointment.packageId_zjp}">
                    <c:set var="pkg" value="${packageItem}"/>
                </c:if>
            </c:forEach>

            <!-- 获取样片第一张图片 -->
            <c:set var="sampleImage" value=""/>
            <c:if test="${not empty pkg.sampleImages_zjp}">
                <c:set var="imageArray" value="${fn:split(pkg.sampleImages_zjp, ',')}"/>
                <c:if test="${fn:length(imageArray) > 0}">
                    <c:set var="sampleImage" value="${imageArray[0]}"/>
                </c:if>
            </c:if>

            <!-- 确定显示状态 -->
            <c:set var="displayStatus" value=""/>
            <c:choose>
                <c:when test="${appointment.status_zjp == '已完成'}">
                    <c:set var="displayStatus" value="已选片"/>
                </c:when>
                <c:when test="${appointment.status_zjp == '待完成'}">
                    <c:set var="hasOriginalPhotos" value="false"/>
                    <c:forEach items="${originalPhotos}" var="photo">
                        <c:if test="${photo.appointmentId_zjp == appointment.appointmentId_zjp}">
                            <c:set var="hasOriginalPhotos" value="true"/>
                            <c:set var="displayStatus" value="${photo.status_zjp}"/>
                        </c:if>
                    </c:forEach>
                    <c:if test="${not hasOriginalPhotos}">
                        <c:set var="displayStatus" value="待上传"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set var="displayStatus" value="${appointment.status_zjp}"/>
                </c:otherwise>
            </c:choose>
            <div class="appointment-card"
                 data-merchant="${merchant.shopName_zjp}"
                 data-package="${pkg.packageName_zjp}"
                 data-status="${displayStatus}">

                <!-- 样片图片 -->
                <c:choose>
                    <c:when test="${not empty sampleImage}">
                        <img src="${pageContext.request.contextPath}/${sampleImage}"
                             alt="样片展示" class="card-image">
                    </c:when>
                    <c:otherwise>
                        <div style="width: 100%; height: 200px; background: #eee; display: flex; align-items: center; justify-content: center; color: #999;">
                            <i class="fas fa-image fa-3x"></i>
                        </div>
                    </c:otherwise>
                </c:choose>

                <div class="card-content">
                    <div class="card-title">${pkg.packageName_zjp}</div>
                    <div class="card-info">
                        <strong>商家:</strong> ${merchant.shopName_zjp}
                    </div>
                    <div class="card-info">
                        <strong>预约时间:</strong>
                            ${appointment.appointmentTime_zjp}
                    </div>
                    <div class="card-info">
                        <strong>场景:</strong> ${appointment.scene_zjp}
                    </div>
                    <div class="card-info">
                        <strong>地址:</strong> ${appointment.address_zjp}
                    </div>

                    <!-- 状态徽章 -->
                    <c:choose>
                        <c:when test="${displayStatus == '待上传'}">
                            <span class="status-badge status-uploading">待上传</span>
                        </c:when>
                        <c:when test="${displayStatus == '待选片'}">
                            <span class="status-badge status-selecting">待选片</span>
                        </c:when>
                        <c:when test="${displayStatus == '已选片'}">
                            <span class="status-badge status-selected">已选片</span>
                        </c:when>
                    </c:choose>

                    <!-- 查看按钮 -->
                    <a href="javascript:void(0);"
                       onclick="viewAppointment(${appointment.appointmentId_zjp})"
                       class="view-btn">
                        <c:choose>
                            <c:when test="${displayStatus == '待上传' or displayStatus == '待选片'}">
                                开始选片
                            </c:when>
                            <c:when test="${displayStatus == '已选片'}">
                                查看选片
                            </c:when>
                            <c:otherwise>
                                查看详情
                            </c:otherwise>
                        </c:choose>
                    </a>
                </div>
            </div>
        </c:forEach>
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
    // 搜索和过滤功能
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.getElementById('searchInput');
        const filterButtons = document.querySelectorAll('.filter-btn');
        const appointmentCards = document.querySelectorAll('.appointment-card');
        const totalCount = document.getElementById('totalCount');

        // 初始化计数
        updateVisibleCount();

        // 搜索功能
        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();
            filterCards(searchTerm, getActiveFilter());
        });

        // 过滤按钮功能
        filterButtons.forEach(button => {
            button.addEventListener('click', function() {
                // 更新按钮激活状态
                filterButtons.forEach(btn => btn.classList.remove('active'));
                this.classList.add('active');

                const searchTerm = searchInput.value.toLowerCase();
                filterCards(searchTerm, this.dataset.filter);
            });
        });

        function filterCards(searchTerm, statusFilter) {
            let visibleCount = 0;

            appointmentCards.forEach(card => {
                const merchant = card.dataset.merchant.toLowerCase();
                const packageName = card.dataset.package.toLowerCase();
                const status = card.dataset.status;

                const matchesSearch = merchant.includes(searchTerm) || packageName.includes(searchTerm);
                const matchesStatus = statusFilter === 'all' || status === statusFilter;

                if (matchesSearch && matchesStatus) {
                    card.style.display = '';
                    visibleCount++;
                } else {
                    card.style.display = 'none';
                }
            });

            updateVisibleCount(visibleCount);
        }

        function getActiveFilter() {
            const activeButton = document.querySelector('.filter-btn.active');
            return activeButton ? activeButton.dataset.filter : 'all';
        }

        function updateVisibleCount(count) {
            if (count !== undefined) {
                totalCount.textContent = count;
            } else {
                const visibleCards = document.querySelectorAll('.appointment-card:not([style*="display: none"])').length;
                totalCount.textContent = visibleCards;
            }
        }
    });

    // 查看预约详情/选片
    function viewAppointment(appointmentId) {
        // 保存appointmentId到session或localStorage
        sessionStorage.setItem('currentAppointmentId', appointmentId);

        // 跳转到选片页面
        window.location.href = '${pageContext.request.contextPath}/photos/toSelectPhotosDetail?appointmentId=' + appointmentId;
    }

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
</script>
</body>
</html>