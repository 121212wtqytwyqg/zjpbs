<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- 导航栏 -->
<nav class="navbar navbar-expand-lg navbar-dark sticky-top">
    <div class="container">
        <a class="navbar-brand" href="#">浮光艺约</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/user/userMain"><i class="fas fa-home me-1"></i>首页</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/appointment/showUserAappointment"><i class="fas fa-calendar-alt me-1"></i>我的预约</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/photos/SelectPhotos"><i class="fas fa-images me-1"></i>在线选片</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/messages/userChatList/"><i class="fas fa-comments me-1"></i>线上沟通</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/photos/toUserFinalPhotos">
                        <i class="fas fa-images me-1"></i> 我的成片
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/package/toFavorites">
                        <i class="fas fa-heart me-1"></i> 收藏套餐</a>
                </li>
            </ul>
            <div class="d-flex align-items-center">
                <c:if test="${not empty u}">
                    <div class="dropdown">
                        <a href="#" class="d-flex align-items-center text-white text-decoration-none dropdown-toggle" id="dropdownUser" data-bs-toggle="dropdown" aria-expanded="false">
                            <img src="${u.avatarUrl_zjp != null && u.avatarUrl_zjp ne '' ? u.avatarUrl_zjp : '/img/photo53.jpg'}"
                                    onerror="this.src='/img/default-avatar.png'"
                                    alt="用户头像"
                                    width="32"
                                    height="32"
                                    class="rounded-circle me-2"
                                    id="userAvatar"
                            />
                            <span class="navbar-username">${u.userName_zjp}</span>
                            <p class="navbar-credit mb-0 ms-2">积分：${u.credit_zjp}</p>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-dark text-small shadow" aria-labelledby="dropdownUser">
                            <li>
                                <a class="dropdown-item" href="#" data-bs-toggle="modal" data-bs-target="#avatarUploadModal">
                                    <i class="fas fa-camera me-2"></i> 更改头像
                                </a>
                            </li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/user/toUserCreditManagement">
                                    <i class="fas fa-user me-2"></i> 我的积分管理
                                </a>
                            </li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/user/profile">
                                    <i class="fas fa-user me-2"></i> 个人中心
                                </a>
                            </li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/user/logout">
                                    <i class="fas fa-sign-out-alt me-2"></i> 退出登录
                                </a>
                            </li>
                        </ul>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</nav>

<!-- 个人中心模态框 -->
<div class="modal fade profile-modal" id="profileModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">个人中心</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="profile-header">
                    <img src="${not empty u.avatarUrl_zjp ? u.avatarUrl_zjp : '/img/photo53.jpg'}"
                         alt="用户头像"
                         class="profile-avatar"
                         id="profileAvatar">
                    <h4 class="mt-2">${u.userName_zjp}</h4>
                    <div class="credit-badge">
                        <i class="fas fa-coins"></i>
                        <span id="profileCredit">${u.credit_zjp}</span> 积分
                    </div>
                </div>

                <form id="profileForm" class="profile-form">
                    <input type="hidden" id="userId" name="userId_zjp" value="${u.userId_zjp}">

                    <div class="form-section">
                        <h6><i class="fas fa-user me-2"></i>基本信息</h6>
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="userName">用户名</label>
                                    <input type="text" class="form-control" id="userName" name="userName_zjp"
                                           value="${u.userName_zjp}" required>
                                    <div class="invalid-feedback">请输入用户名</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="phone">手机号</label>
                                        <input type="tel" class="form-control" id="phone" name="phone_zjp"
                                               value="${u.phone_zjp}" required>
                                        <div class="invalid-feedback">请输入有效的手机号</div>
                                        <small class="form-text text-muted">请输入中国大陆手机号</small>
                                    </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="gender">性别</label>
                                    <select class="form-control" id="gender" name="gender_zjp">
                                        <option value="男" ${u.gender_zjp eq '男' ? 'selected' : ''}>男</option>
                                        <option value="女" ${u.gender_zjp eq '女' ? 'selected' : ''}>女</option>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="createdTime">注册时间</label>
                                    <input type="text" class="form-control readonly-field" id="createdTime"
                                           value="${u.createdTime_zjp}" readonly>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="form-section">
                        <h6><i class="fas fa-lock me-2"></i>安全设置</h6>
                        <div class="form-group">
                            <label for="currentPassword">当前密码</label>
                            <input type="password" class="form-control" id="currentPassword"
                                   placeholder="输入当前密码以验证身份">
                        </div>
                        <div class="form-group">
                            <label for="newPassword">新密码</label>
                            <input type="password" class="form-control" id="newPassword"
                                   placeholder="如不需修改请留空">
                        </div>
                        <div class="form-group">
                            <label for="confirmPassword">确认新密码</label>
                            <input type="password" class="form-control" id="confirmPassword"
                                   placeholder="再次输入新密码">
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary" id="saveProfileBtn">
                    <i class="fas fa-save me-2"></i>保存修改
                </button>
            </div>
        </div>
    </div>
</div>

<!-- 操作结果提示 -->
<div class="toast-container position-fixed top-50 start-50 translate-middle p-3">
    <div id="profileToast" class="toast" role="alert" aria-live="assertive" aria-atomic="true">
        <div class="toast-header">
            <i class="fas fa-bell text-primary me-2"></i>
            <strong class="me-auto">系统提示</strong>
            <button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close"></button>
        </div>
        <div class="toast-body" id="toastMessage"></div>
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
                         src="${not empty u.avatarUrl_zjp ? u.avatarUrl_zjp : '/img/photo53.jpg'}"
                         alt="头像预览"
                         class="avatar-preview">
                    <label for="avatarInput" class="avatar-upload-btn">
                        <i class="fas fa-upload me-2"></i>选择图片
                    </label>
                    <input type="file" id="avatarInput" accept="image/*">
                    <div class="upload-status" id="uploadStatus"></div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary" id="uploadAvatarBtn">上传头像</button>
            </div>
        </div>
    </div>
</div>

<!-- 头像上传成功提示 -->
<div class="modal fade" id="avatarSuccessModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-body text-center p-5">
                <i class="fas fa-check-circle text-success mb-4" style="font-size: 3rem;"></i>
                <h4 class="mb-3">头像更新成功!</h4>
                <p>您的头像已成功更新</p>
                <button type="button" class="btn btn-primary" data-bs-dismiss="modal">确定</button>
            </div>
        </div>
    </div>
</div>
