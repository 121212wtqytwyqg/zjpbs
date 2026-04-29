<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html>
<head>
    <title>商家管理</title>
    <style>
        :root {
            --primary: #6A67CE;
            --secondary: #FF6B8B;
            --accent1: #4ECDC4;
            --accent2: #FFD166;
            --accent3: #9D4EDD;
            --light: #F8F9FA;
            --dark: #212529;
            --gray: #6C757D;
            --light-gray: #E9ECEF;
            --success: #4ECDC4;
            --warning: #FFD166;
            --danger: #FF6B8B;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #F5F7FB;
            color: var(--dark);
            line-height: 1.6;
            height: 100vh;
            overflow: hidden;
        }

        .container {
            display: flex;
            height: 100vh;
        }

        /* 侧边栏样式 - 固定 */
        .sidebar {
            width: 280px;
            background: linear-gradient(135deg, var(--primary), var(--accent3));
            color: white;
            padding: 20px 0;
            box-shadow: 2px 0 15px rgba(0, 0, 0, 0.1);
            z-index: 100;
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            overflow-y: auto;
        }

        .sidebar::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(255,255,255,0.05)"/></svg>');
            background-size: cover;
        }

        .sidebar-header {
            padding: 0 25px 25px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 20px;
            position: relative;
            z-index: 1;
        }

        .sidebar-header h2 {
            font-size: 1.5rem;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .sidebar-header h2 i {
            font-size: 1.8rem;
            color: var(--accent2);
        }

        .nav-links {
            list-style: none;
            position: relative;
            z-index: 1;
        }

        .nav-links li {
            margin-bottom: 8px;
        }

        .nav-links a {
            display: flex;
            align-items: center;
            gap: 15px;
            color: white;
            text-decoration: none;
            padding: 14px 25px;
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .nav-links a::before {
            content: "";
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.1), transparent);
            transition: left 0.5s;
        }

        .nav-links a:hover::before {
            left: 100%;
        }

        .nav-links a:hover, .nav-links a.active {
            background-color: rgba(255, 255, 255, 0.1);
            border-left: 4px solid var(--accent2);
        }

        .nav-links i {
            font-size: 1.2rem;
            width: 20px;
            text-align: center;
        }

        /* 主内容区样式 */
        .main-content {
            flex: 1;
            padding: 0;
            margin-left: 280px;
            display: flex;
            flex-direction: column;
            height: 100vh;
        }

        /* 顶部标题栏 - 固定 */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 25px;
            background-color: white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            z-index: 99;
            position: sticky;
            top: 0;
        }

        .header h1 {
            color: var(--primary);
            font-size: 1.8rem;
            font-weight: 700;
        }

        .logout-btn {
            background-color: var(--secondary);
            color: white;
            border: none;
            padding: 10px 18px;
            border-radius: 8px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s;
            font-weight: 500;
            box-shadow: 0 4px 6px rgba(255, 107, 139, 0.2);
            text-decoration: none;
        }

        .logout-btn:hover {
            background-color: #FF4D7A;
            transform: translateY(-2px);
            box-shadow: 0 6px 8px rgba(255, 107, 139, 0.3);
        }

        /* 内容区域 - 可滚动 */
        .content-area {
            flex: 1;
            padding: 25px;
            overflow-y: auto;
            background-color: #F5F7FB;
        }

        /* 卡片样式 */
        .card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.05);
            padding: 25px;
            margin-bottom: 25px;
            border: 1px solid rgba(0, 0, 0, 0.03);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.08);
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--light-gray);
        }

        .card-header h2 {
            color: var(--primary);
            font-size: 1.5rem;
            font-weight: 600;
        }

        /* 搜索和过滤栏 */
        .filter-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            gap: 15px;
            flex-wrap: wrap;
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
            width: 100%;
            padding: 12px 15px 12px 45px;
            border: 1px solid var(--light-gray);
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s;
            background-color: white;
        }

        .search-box input:focus {
            border-color: var(--primary);
            outline: none;
            box-shadow: 0 0 0 3px rgba(106, 103, 206, 0.1);
        }

        .filter-options {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 10px 18px;
            border: none;
            border-radius: 8px;
            background-color: var(--light);
            color: var(--dark);
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 500;
        }

        .filter-btn:hover {
            background-color: var(--primary);
            color: white;
        }

        .filter-btn.active {
            background-color: var(--primary);
            color: white;
            box-shadow: 0 4px 6px rgba(106, 103, 206, 0.2);
        }

        .results-count {
            color: var(--gray);
            font-weight: 500;
            white-space: nowrap;
        }

        /* 表格样式 */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 14px 16px;
            text-align: left;
            border-bottom: 1px solid var(--light-gray);
        }

        th {
            background-color: var(--light);
            color: var(--primary);
            font-weight: 600;
            position: sticky;
            top: 0;
        }

        tr:hover {
            background-color: rgba(106, 103, 206, 0.03);
        }

        /* 状态标签样式 */
        .status-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
        }

        .status-pending {
            background-color: rgba(255, 209, 102, 0.2);
            color: #B38B00;
        }

        .status-approved {
            background-color: rgba(78, 205, 196, 0.2);
            color: #007A74;
        }

        .status-rejected {
            background-color: rgba(255, 107, 139, 0.2);
            color: #C2185B;
        }

        /* 操作按钮样式 */
        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .action-btn {
            padding: 8px 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.85rem;
            font-weight: 500;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .approve-btn {
            background-color: rgba(78, 205, 196, 0.15);
            color: #007A74;
        }

        .approve-btn:hover {
            background-color: var(--success);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 6px rgba(78, 205, 196, 0.3);
        }

        .reject-btn {
            background-color: rgba(255, 107, 139, 0.15);
            color: #C2185B;
        }

        .reject-btn:hover {
            background-color: var(--danger);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 6px rgba(255, 107, 139, 0.3);
        }

        /* 模态框样式 */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.5);
            backdrop-filter: blur(5px);
        }

        .modal-content {
            background-color: #fefefe;
            margin: 10% auto;
            padding: 0;
            width: 500px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            overflow: hidden;
            animation: modalAppear 0.3s ease-out;
        }

        @keyframes modalAppear {
            from {
                opacity: 0;
                transform: translateY(-50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .modal-header {
            padding: 18px 25px;
            background: linear-gradient(135deg, var(--primary), var(--accent3));
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .modal-header h3 {
            margin: 0;
            font-size: 1.3rem;
        }

        .close {
            color: white;
            font-size: 24px;
            font-weight: bold;
            cursor: pointer;
            transition: color 0.3s;
        }

        .close:hover {
            color: var(--accent2);
        }

        .modal-body {
            padding: 25px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s;
        }

        .form-control:focus {
            border-color: var(--primary);
            outline: none;
            box-shadow: 0 0 0 3px rgba(106, 103, 206, 0.1);
        }

        .modal-footer {
            padding: 18px 25px;
            background-color: #f8f9fa;
            display: flex;
            justify-content: flex-end;
            gap: 12px;
        }

        .btn {
            padding: 10px 18px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s;
        }

        .btn-primary {
            background-color: var(--primary);
            color: white;
        }

        .btn-primary:hover {
            background-color: #5A57C2;
            transform: translateY(-2px);
            box-shadow: 0 4px 6px rgba(106, 103, 206, 0.3);
        }

        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
        }

        /* 营业执照查看按钮 */
        .view-license {
            background-color: var(--accent1);
            color: white;
            text-decoration: none;
            padding: 8px 14px;
            border-radius: 6px;
            display: inline-block;
            transition: all 0.3s;
            font-weight: 500;
        }

        .view-license:hover {
            background-color: #3DBBB4;
            transform: translateY(-2px);
            box-shadow: 0 4px 6px rgba(78, 205, 196, 0.3);
        }

        /* 成功提示模态框 */
        .success-modal-content {
            background-color: #fefefe;
            margin: 15% auto;
            padding: 30px;
            width: 30%;
            text-align: center;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            animation: modalAppear 0.3s ease-out;
        }

        .success-modal-content button {
            background-color: var(--primary);
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            margin-top: 20px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .success-modal-content button:hover {
            background-color: #5A57C2;
            transform: translateY(-2px);
            box-shadow: 0 4px 6px rgba(106, 103, 206, 0.3);
        }

        /* 响应式设计 */
        @media (max-width: 1200px) {
            .sidebar {
                width: 240px;
            }

            .main-content {
                margin-left: 240px;
            }
        }

        @media (max-width: 992px) {
            .container {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }

            .nav-links {
                display: flex;
                overflow-x: auto;
            }

            .nav-links li {
                flex: 1;
                min-width: 140px;
            }

            .main-content {
                margin-left: 0;
            }
        }

        @media (max-width: 768px) {
            table {
                display: block;
                overflow-x: auto;
            }

            .card {
                padding: 20px;
            }

            .success-modal-content {
                width: 80%;
            }

            .modal-content {
                width: 90%;
            }

            .action-buttons {
                flex-direction: column;
            }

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

        /* 图标样式 */
        .icon {
            display: inline-block;
            width: 24px;
            height: 24px;
            text-align: center;
        }

        /* 空数据提示 */
        .empty-data {
            text-align: center;
            padding: 40px;
            color: var(--gray);
        }

        .empty-data i {
            font-size: 3.5rem;
            margin-bottom: 20px;
            color: var(--light-gray);
        }

        /* 表格响应式 */
        .table-responsive {
            overflow-x: auto;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        /* 动画效果 */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .fade-in {
            animation: fadeIn 0.5s ease-in;
        }
    </style>
    <!-- 使用Font Awesome图标 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="container">
    <!-- 侧边导航栏 - 固定 -->
    <div class="sidebar">
        <div class="sidebar-header">
            <h2><i class="fas fa-cogs"></i> 管理员控制台</h2>
        </div>
        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/admin/toMain" class="active" onclick="showSection('user-management')"><i class="fas fa-users"></i> 商家管理</a></li>
            <li><a href="${pageContext.request.contextPath}/style/styleList"><i class="fas fa-palette"></i> 风格管理</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/logout"><i class="fas fa-sign-out-alt"></i> 退出登录</a></li>
        </ul>
    </div>

    <!-- 主内容区 -->
    <div class="main-content">
        <!-- 顶部标题栏 - 固定 -->
        <div class="header">
            <h1 id="section-title">用户管理</h1>
            <a href="${pageContext.request.contextPath}/admin/logout" class="logout-btn">
                <i class="fas fa-sign-out-alt"></i> 退出登录
            </a>
        </div>

        <!-- 内容区域 - 可滚动 -->
        <div class="content-area">
            <!-- 用户管理部分 -->
            <div id="user-management" class="content-section">
                <div class="card">
                    <div class="card-header">
                        <h2>商家信息列表</h2>
                    </div>

                    <!-- 搜索和过滤栏 -->
                    <div class="filter-bar">
                        <div class="search-box">
                            <i class="fas fa-search"></i>
                            <input type="text" class="form-control" placeholder="搜索商家名称、店铺名称或地址..." id="searchInput">
                        </div>

                        <div class="filter-options">
                            <button class="filter-btn active" data-filter="all">全部</button>
                            <button class="filter-btn" data-filter="pending">待处理</button>
                            <button class="filter-btn" data-filter="approved">审核通过</button>
                            <button class="filter-btn" data-filter="rejected">审核不通过</button>
                        </div>

                        <div class="results-count">
                            共 <span id="totalCount">${fn:length(m)}</span> 个商家
                        </div>
                    </div>

                    <c:if test="${empty m}">
                        <div class="empty-data">
                            <i class="fas fa-inbox"></i>
                            <p>没有获取到商家数据！</p>
                        </div>
                    </c:if>

                    <c:if test="${not empty m}">
                        <div class="table-responsive">
                            <table id="merchantTable">
                                <thead>
                                <tr>
                                    <th>商家名称</th>
                                    <th>电话</th>
                                    <th>性别</th>
                                    <th>店铺名称</th>
                                    <th>店铺简介</th>
                                    <th>地址</th>
                                    <th>营业执照</th>
                                    <th>状态</th>
                                    <th>创建时间</th>
                                    <th>操作</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach items="${m}" var="merchant_zjp">
                                    <tr data-status="${merchant_zjp.status_zjp}"
                                        data-merchantname="${merchant_zjp.merchantName_zjp}"
                                        data-shopname="${merchant_zjp.shopName_zjp}"
                                        data-address="${merchant_zjp.province_zjp}${merchant_zjp.city_zjp}${merchant_zjp.district_zjp}${merchant_zjp.address_zjp}">
                                        <td>${merchant_zjp.merchantName_zjp}</td>
                                        <td>${merchant_zjp.phone_zjp}</td>
                                        <td>${merchant_zjp.gender_zjp}</td>
                                        <td>${merchant_zjp.shopName_zjp}</td>
                                        <td>${merchant_zjp.description_zjp}</td>
                                        <td>${merchant_zjp.province_zjp} ${merchant_zjp.city_zjp} ${merchant_zjp.district_zjp}${merchant_zjp.address_zjp}</td>
                                        <td>
                                            <c:if test="${not empty merchant_zjp.businessLicense_zjp}">
                                                <a href="#" class="view-license"
                                                   onclick="showLicense('${pageContext.request.contextPath}/${merchant_zjp.businessLicense_zjp}')">
                                                    <i class="fas fa-eye"></i> 查看
                                                </a>
                                            </c:if>
                                            <c:if test="${empty merchant_zjp.businessLicense_zjp}">
                                                无
                                            </c:if>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${merchant_zjp.status_zjp == '待处理'}">
                                                    <span class="status-badge status-pending">待处理</span>
                                                </c:when>
                                                <c:when test="${merchant_zjp.status_zjp == '审核通过'}">
                                                    <span class="status-badge status-approved">审核通过</span>
                                                </c:when>
                                                <c:when test="${merchant_zjp.status_zjp == '未通过'}">
                                                    <span class="status-badge status-rejected">审核不通过</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-badge">${merchant_zjp.status_zjp}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>${merchant_zjp.createdTime_zjp}</td>
                                        <td>
                                            <div class="action-buttons">
                                                <button class="action-btn approve-btn" onclick="approveMerchant('${merchant_zjp.merchantId_zjp}')">
                                                    <i class="fas fa-check"></i> 通过
                                                </button>
                                                <button class="action-btn reject-btn" onclick="openRejectModal('${merchant_zjp.merchantId_zjp}')">
                                                    <i class="fas fa-times"></i> 不通过
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 营业执照查看模态框 -->
<div id="licenseModal" class="modal">
    <div class="modal-content" style="width: 70%; max-width: 800px;">
        <div class="modal-header">
            <h3>营业执照</h3>
            <span class="close" onclick="document.getElementById('licenseModal').style.display='none'">&times;</span>
        </div>
        <div class="modal-body" style="text-align: center;">
            <img id="licenseImage" style="max-width: 100%; max-height: 500px; border-radius: 8px;">
        </div>
    </div>
</div>

<!-- 审核不通过原因输入模态框 -->
<div id="rejectModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>审核不通过原因</h3>
            <span class="close" onclick="closeRejectModal()">&times;</span>
        </div>
        <div class="modal-body">
            <div class="form-group">
                <label for="rejectReason">请填写审核不通过的原因：</label>
                <textarea id="rejectReason" class="form-control" rows="4" placeholder="请输入审核不通过的具体原因..."></textarea>
            </div>
        </div>
        <div class="modal-footer">
            <button type="button" class="btn btn-secondary" onclick="closeRejectModal()">取消</button>
            <button type="button" class="btn btn-primary" onclick="submitRejection()">提交</button>
        </div>
    </div>
</div>

<!-- 操作成功提示模态框 -->
<div id="successModal" class="modal">
    <div class="success-modal-content">
        <h3><i class="fas fa-check-circle" style="color: var(--success); font-size: 3rem;"></i></h3>
        <h3 style="margin: 15px 0;">操作成功</h3>
        <p id="successMessage">商家状态已更新成功！</p>
        <button onclick="document.getElementById('successModal').style.display='none'">确定</button>
    </div>
</div>

<script>
    let currentMerchantId = null;

    // 显示/隐藏内容区域
    function showSection(sectionId) {
        // 隐藏所有内容区域
        document.querySelectorAll('.content-section').forEach(section => {
            section.style.display = 'none';
        });

        // 显示选中的内容区域
        document.getElementById(sectionId).style.display = 'block';

        // 更新导航激活状态
        document.querySelectorAll('.nav-links a').forEach(link => {
            link.classList.remove('active');
        });
        event.currentTarget.classList.add('active');

        // 更新标题
        const titles = {
            'user-management': '用户管理',
            'style-management': '风格管理'
        };
        document.getElementById('section-title').textContent = titles[sectionId];
    }

    // 搜索和过滤功能
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.getElementById('searchInput');
        const filterButtons = document.querySelectorAll('.filter-btn');
        const merchantRows = document.querySelectorAll('#merchantTable tbody tr');

        updateVisibleCount();

        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();
            filterRows(searchTerm);
        });

        filterButtons.forEach(button => {
            button.addEventListener('click', function() {
                const filter = this.dataset.filter;
                filterButtons.forEach(btn => btn.classList.remove('active'));
                this.classList.add('active');

                const searchTerm = searchInput.value.toLowerCase();
                filterRows(searchTerm, filter);
            });
        });

        function filterRows(searchTerm = '', filter = 'all') {
            merchantRows.forEach(row => {
                const merchantName = row.dataset.merchantname.toLowerCase();
                const shopName = row.dataset.shopname.toLowerCase();
                const address = row.dataset.address.toLowerCase();
                const status = row.dataset.status;

                const matchesSearch = merchantName.includes(searchTerm) ||
                    shopName.includes(searchTerm) ||
                    address.includes(searchTerm);

                let matchesFilter = true;
                if (filter !== 'all') {
                    if (filter === 'pending') {
                        matchesFilter = status === '待处理';
                    } else if (filter === 'approved') {
                        matchesFilter = status === '审核通过';
                    } else if (filter === 'rejected') {
                        matchesFilter = status === '未通过';
                    }
                }

                row.style.display = (matchesSearch && matchesFilter) ? '' : 'none';
            });
            updateVisibleCount();
        }

        function updateVisibleCount() {
            const visibleItems = document.querySelectorAll('#merchantTable tbody tr:not([style*="display: none"])').length;
            document.getElementById('totalCount').textContent = visibleItems;
        }
    });

    // 显示营业执照
    function showLicense(imageUrl) {
        var modal = document.getElementById('licenseModal');
        var modalImg = document.getElementById("licenseImage");
        modal.style.display = "block";
        modalImg.src = imageUrl;

        // 点击模态框外部关闭
        window.onclick = function(event) {
            if (event.target == modal) {
                modal.style.display = "none";
            }
        }
    }

    // 审核通过商家
    function approveMerchant(merchantId) {
        const reason = "审核通过";
        updateMerchantStatus(merchantId, "审核通过", reason);
    }

    // 打开审核不通过模态框
    function openRejectModal(merchantId) {
        currentMerchantId = merchantId;
        document.getElementById('rejectReason').value = '';
        document.getElementById('rejectModal').style.display = 'block';
    }

    // 关闭审核不通过模态框
    function closeRejectModal() {
        document.getElementById('rejectModal').style.display = 'none';
        currentMerchantId = null;
    }

    // 提交审核不通过原因
    function submitRejection() {
        const reason = document.getElementById('rejectReason').value.trim();
        if (!reason) {
            alert('请填写审核不通过的原因');
            return;
        }

        updateMerchantStatus(currentMerchantId, "未通过", reason);
        closeRejectModal();
    }

    // 更新商家状态
    function updateMerchantStatus(merchantId, status, reason) {
        const formData = new FormData();
        formData.append('merchantId', merchantId);
        formData.append('status', status);
        formData.append('reason', reason);

        fetch('${pageContext.request.contextPath}/admin/updateStatus', {
            method: 'POST',
            body: formData
        })
            .then(response => {
                if (response.ok) {
                    // 显示成功弹窗
                    document.getElementById('successMessage').textContent = '商家状态已更新成功！';
                    document.getElementById('successModal').style.display = 'block';
                    // 3秒后自动关闭弹窗并刷新页面
                    setTimeout(() => {
                        document.getElementById('successModal').style.display = 'none';
                        window.location.reload();
                    }, 1500);
                } else {
                    alert('操作失败，请重试');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('操作失败，请重试');
            });
    }

    // 检查URL参数，如果有success参数则显示成功弹窗
    window.onload = function() {
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.has('success')) {
            document.getElementById('successModal').style.display = 'block';
        }
    };
</script>
</body>
</html>