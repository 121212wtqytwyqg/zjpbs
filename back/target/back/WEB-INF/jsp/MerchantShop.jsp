<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${merchant.shopName_zjp} - 店铺首页</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #FF6B8B; /* 粉色 */
            --secondary-color: #36D1DC; /* 青色 */
            --accent-color: #FFD166; /* 黄色 */
            --light-pink: #FFE9F0;
            --light-cyan: #E8FDFF;
            --light-yellow: #FFF9E6;
            --light-purple: #F0E6FF;
            --light-bg: #FAF9FF;
            --gray: #6c757d;
        }

        body {
            background: linear-gradient(135deg, var(--light-bg) 0%, #F5F7FA 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
        }

        /* 返回按钮 */
        .back-nav-btn {
            position: fixed;
            top: 20px;
            left: 20px;
            background: white;
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
            padding: 0.5rem 1rem;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 500;
            z-index: 1000;
            box-shadow: 0 2px 10px rgba(255, 107, 139, 0.2);
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .back-nav-btn:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(255, 107, 139, 0.3);
        }

        /* 顶部店铺信息栏 */
        .shop-header {
            background: linear-gradient(135deg, var(--primary-color), #FF8E9E);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
            border-radius: 0 0 20px 20px;
            position: relative;
            overflow: hidden;
        }

        .shop-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(255,255,255,0.1)"/></svg>');
            background-size: cover;
        }

        .shop-avatar {
            width: 120px;
            height: 120px;
            border-radius: 20px;
            border: 4px solid white;
            object-fit: cover;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .shop-info {
            flex: 1;
            padding-left: 2rem;
            position: relative;
            z-index: 1;
        }

        .shop-name {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            text-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .shop-description {
            font-size: 1rem;
            opacity: 0.95;
            margin-bottom: 1rem;
            max-width: 600px;
        }

        .shop-details {
            display: flex;
            gap: 2rem;
            flex-wrap: wrap;
        }

        .shop-detail-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            background: rgba(255,255,255,0.2);
            padding: 0.5rem 1rem;
            border-radius: 10px;
            backdrop-filter: blur(5px);
        }

        .shop-detail-item i {
            font-size: 1.2rem;
        }

        /* 筛选栏 */
        .filter-section {
            background: white;
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 4px 20px rgba(255, 107, 139, 0.1);
            border: 2px solid var(--light-pink);
        }

        .filter-title {
            font-size: 1.2rem;
            font-weight: 600;
            margin-bottom: 1rem;
            color: var(--primary-color);
            display: flex;
            align-items: center;
        }

        .filter-title i {
            background: var(--light-pink);
            padding: 0.5rem;
            border-radius: 10px;
            margin-right: 0.75rem;
        }

        .filter-btn-group {
            display: flex;
            gap: 0.5rem;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 0.5rem 1rem;
            border: 2px solid var(--light-pink);
            border-radius: 50px;
            background: white;
            color: var(--gray);
            font-weight: 500;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .filter-btn:hover, .filter-btn.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
            transform: translateY(-2px);
        }

        /* 套餐卡片 */
        .package-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(54, 209, 220, 0.1);
            transition: all 0.3s ease;
            margin-bottom: 1.5rem;
            height: 100%;
            border: 2px solid var(--light-cyan);
        }

        .package-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: 0 12px 30px rgba(54, 209, 220, 0.2);
            border-color: var(--secondary-color);
        }

        .package-img-container {
            height: 200px;
            overflow: hidden;
            background: linear-gradient(135deg, var(--light-cyan), var(--light-pink));
        }

        .package-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .package-card:hover .package-img {
            transform: scale(1.1);
        }

        .package-info {
            padding: 1.5rem;
        }

        .package-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }

        .package-name {
            font-size: 1.25rem;
            font-weight: 700;
            color: #333;
            margin: 0;
            flex: 1;
        }

        .package-price {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-left: 1rem;
            background: var(--light-pink);
            padding: 0.25rem 0.75rem;
            border-radius: 10px;
        }

        .package-tags {
            display: flex;
            gap: 0.5rem;
            flex-wrap: wrap;
            margin-bottom: 1rem;
        }

        .tag {
            padding: 0.25rem 0.75rem;
            background: var(--light-yellow);
            border-radius: 50px;
            font-size: 0.85rem;
            color: #E6A800;
            border: 1px solid #FFE599;
        }

        .tag i {
            margin-right: 0.25rem;
            color: var(--accent-color);
        }

        .package-description {
            color: #666;
            font-size: 0.95rem;
            line-height: 1.5;
            margin-bottom: 1rem;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .package-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 1rem;
        }

        .package-status {
            padding: 0.25rem 0.75rem;
            border-radius: 50px;
            font-size: 0.85rem;
            font-weight: 500;
        }

        .status-available {
            background: #D4FFE0;
            color: #0A6B2D;
            border: 1px solid #8CFFB3;
        }

        .status-unavailable {
            background: #FFE6E6;
            color: #D32F2F;
            border: 1px solid #FFB3B3;
        }

        .view-detail-btn {
            background: linear-gradient(135deg, var(--secondary-color), #5B86E5);
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 50px;
            font-weight: 500;
            text-decoration: none;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .view-detail-btn:hover {
            background: linear-gradient(135deg, #2BC4D9, #4A74D4);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(54, 209, 220, 0.3);
        }

        /* 空状态 */
        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(255, 214, 102, 0.1);
            border: 2px solid var(--light-yellow);
        }

        .empty-icon {
            font-size: 4rem;
            color: var(--accent-color);
            margin-bottom: 1.5rem;
        }

        .empty-title {
            font-size: 1.5rem;
            color: var(--gray);
            margin-bottom: 0.5rem;
        }

        .empty-description {
            color: #999;
            max-width: 500px;
            margin: 0 auto 2rem;
        }

        /* 统计信息 */
        .stats-container {
            display: flex;
            gap: 1rem;
            margin-bottom: 2rem;
            flex-wrap: wrap;
        }

        .stat-card {
            flex: 1;
            min-width: 200px;
            background: white;
            border-radius: 15px;
            padding: 1.5rem;
            box-shadow: 0 4px 15px rgba(54, 209, 220, 0.1);
            display: flex;
            align-items: center;
            gap: 1rem;
            border: 2px solid var(--light-cyan);
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(54, 209, 220, 0.15);
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--primary-color), #FF8E9E);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }

        .stat-info h3 {
            font-size: 1.8rem;
            font-weight: 700;
            margin: 0;
            color: #333;
        }

        .stat-info p {
            margin: 0;
            color: var(--gray);
            font-size: 0.9rem;
        }

        /* 结果计数 */
        #resultsCount {
            background: white;
            padding: 1rem;
            border-radius: 10px;
            margin-top: 2rem;
            color: var(--primary-color);
            font-weight: 500;
            border: 2px solid var(--light-pink);
        }

        /* 返回顶部按钮 */
        .back-to-top-btn {
            position: fixed;
            bottom: 2rem;
            right: 2rem;
            background: linear-gradient(135deg, var(--secondary-color), #5B86E5);
            color: white;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            box-shadow: 0 4px 15px rgba(54, 209, 220, 0.3);
            z-index: 100;
            transition: all 0.3s ease;
        }

        .back-to-top-btn:hover {
            transform: translateY(-5px) scale(1.1);
            color: white;
            box-shadow: 0 8px 25px rgba(54, 209, 220, 0.4);
        }

        /* 输入框样式 */
        .form-control {
            border: 2px solid var(--light-pink);
            border-radius: 10px;
            padding: 0.75rem;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 107, 139, 0.25);
        }

        .form-select {
            border: 2px solid var(--light-pink);
            border-radius: 10px;
            padding: 0.75rem;
        }

        .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 107, 139, 0.25);
        }

        /* 响应式调整 */
        @media (max-width: 768px) {
            .shop-header {
                text-align: center;
            }

            .shop-info {
                padding-left: 0;
                margin-top: 1rem;
            }

            .shop-details {
                justify-content: center;
            }

            .shop-detail-item {
                padding: 0.4rem 0.8rem;
                font-size: 0.9rem;
            }

            .package-header {
                flex-direction: column;
                align-items: flex-start;
            }

            .package-price {
                margin-left: 0;
                margin-top: 0.5rem;
            }

            .back-nav-btn {
                top: 10px;
                left: 10px;
                font-size: 0.9rem;
                padding: 0.4rem 0.8rem;
            }
        }
    </style>
</head>
<body>
<!-- 返回导航按钮 -->
<a href="javascript:history.back()" class="back-nav-btn">
    <i class="fas fa-arrow-left"></i> 返回
</a>

<!-- 顶部店铺信息 -->
<div class="shop-header">
    <div class="container">
        <div class="d-flex flex-column flex-md-row align-items-center">
            <img src="${empty merchant.avatarUrl_zjp ? '/img/photo119.jpg' : merchant.avatarUrl_zjp}"
                 alt="店铺头像"
                 class="shop-avatar">
            <div class="shop-info">
                <h1 class="shop-name">${merchant.shopName_zjp}</h1>
                <p class="shop-description">
                    ${empty merchant.description_zjp ? '该店铺暂无描述' : merchant.description_zjp}
                </p>
                <div class="shop-details">
                    <div class="shop-detail-item">
                        <i class="fas fa-user"></i>
                        <span>商家：${merchant.merchantName_zjp}</span>
                    </div>
                    <div class="shop-detail-item">
                        <i class="fas fa-phone"></i>
                        <span>电话：${merchant.phone_zjp}</span>
                    </div>
                    <div class="shop-detail-item">
                        <i class="fas fa-map-marker-alt"></i>
                        <span>地址：${merchant.province_zjp}${merchant.city_zjp}${merchant.district_zjp}${merchant.address_zjp}</span>
                    </div>
                    <div class="shop-detail-item">
                        <i class="fas fa-clock"></i>
                        <span>营业时间：${empty merchant.businessHours_zjp ? '未设置' : merchant.businessHours_zjp}</span>
                    </div>
                </div>
                <div class="mt-3">
                    <c:if test="${isMerchantOwner}">
                        <a href="${pageContext.request.contextPath}/merchant/toMerchantMain"
                           class="btn btn-outline-light"
                           style="border-color: white; color: white; border-width: 2px;">
                            <i class="fas fa-cog"></i> 管理店铺
                        </a>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="container">
    <!-- 统计信息 -->
    <div class="stats-container">
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-box-open"></i>
            </div>
            <div class="stat-info">
                <h3 id="totalPackageCount">0</h3>
                <p>套餐总数</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <div class="stat-info">
                <h3 id="availablePackageCount">0</h3>
                <p>上架套餐</p>
            </div>
        </div>
        <!-- 移除了信用积分统计 -->
    </div>

    <!-- 筛选区域 -->
    <div class="filter-section">
        <div class="row">
            <div class="col-lg-4 mb-3 mb-lg-0">
                <div class="filter-title">
                    <i class="fas fa-filter"></i>按风格筛选
                </div>
                <div class="filter-btn-group">
                    <button class="filter-btn active" data-style="all">全部风格</button>
                    <c:forEach items="${styles}" var="style">
                        <button class="filter-btn" data-style="${style.styleId_zjp}">
                                ${style.styleName_zjp}
                        </button>
                    </c:forEach>
                </div>
            </div>
            <div class="col-lg-4 mb-3 mb-lg-0">
                <div class="filter-title">
                    <i class="fas fa-search"></i>搜索套餐
                </div>
                <div class="input-group">
                        <span class="input-group-text" style="background: var(--light-pink); border: 2px solid var(--light-pink);">
                            <i class="fas fa-search" style="color: var(--primary-color);"></i>
                        </span>
                    <input type="text" class="form-control" id="searchInput" placeholder="输入套餐名称...">
                </div>
            </div>
            <div class="col-lg-4">
                <div class="filter-title">
                    <i class="fas fa-sort"></i>排序方式
                </div>
                <select class="form-select" id="sortSelect">
                    <option value="default">默认排序</option>
                    <option value="price_asc">价格从低到高</option>
                    <option value="price_desc">价格从高到低</option>
                    <option value="duration_asc">时长从短到长</option>
                    <option value="duration_desc">时长从长到短</option>
                </select>
            </div>
        </div>
    </div>

    <!-- 套餐展示区域 -->
    <div id="packagesContainer">
        <c:choose>
            <c:when test="${empty packages}">
                <div class="empty-state">
                    <div class="empty-icon">
                        <i class="fas fa-box-open"></i>
                    </div>
                    <h3 class="empty-title">暂无套餐</h3>
                    <p class="empty-description">
                        该商家还没有发布任何拍摄套餐，请稍后再来看看。
                    </p>
                    <c:if test="${isMerchantOwner}">
                        <a href="${pageContext.request.contextPath}/merchant/toAddPackage"
                           class="btn btn-lg"
                           style="background: linear-gradient(135deg, var(--primary-color), #FF8E9E); color: white; border: none;">
                            <i class="fas fa-plus-circle me-2"></i>创建第一个套餐
                        </a>
                    </c:if>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row" id="packagesGrid">
                    <c:forEach var="pkg" items="${packages}" varStatus="status">
                        <c:set var="firstImage" value="${fn:split(pkg.sampleImages_zjp, ',')[0]}" />
                        <div class="col-lg-4 col-md-6"
                             data-package-id="${pkg.packageId_zjp}"
                             data-package-name="${fn:toLowerCase(pkg.packageName_zjp)}"
                             data-style-id="${pkg.styleId_zjp}"
                             data-price="${pkg.price_zjp}"
                             data-duration="${pkg.shootingDuration_zjp}"
                             data-status="${pkg.status_zjp}">
                            <div class="package-card">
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
                                        <h3 class="package-name">${pkg.packageName_zjp}</h3>
                                        <div class="package-price">¥${pkg.price_zjp}</div>
                                    </div>

                                    <div class="package-tags">
                                            <span class="tag">
                                                <i class="fas fa-clock"></i>${pkg.shootingDuration_zjp}分钟
                                            </span>
                                        <span class="tag">
                                                <i class="fas fa-user"></i>${pkg.personCount_zjp}人
                                            </span>
                                        <span class="tag">
                                                <i class="fas fa-map-marker-alt"></i>${pkg.scene_zjp}
                                            </span>
                                    </div>

                                    <p class="package-description">
                                            ${pkg.containsContent_zjp}
                                    </p>

                                    <div class="package-footer">
                                            <span class="package-status ${pkg.status_zjp eq '上架' ? 'status-available' : 'status-unavailable'}">
                                                    ${pkg.status_zjp}
                                            </span>
                                        <a href="${pageContext.request.contextPath}/package/toDetail?id=${pkg.packageId_zjp}&merchantId=${pkg.merchantId_zjp}"
                                           class="view-detail-btn">
                                            查看详情 <i class="fas fa-arrow-right"></i>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- 结果计数 -->
    <div class="mt-4 text-center" id="resultsCount">
        共找到 <span id="visibleCount">0</span> 个套餐
    </div>
</div>

<!-- 返回顶部按钮 -->
<a href="#" class="back-to-top-btn" id="backToTop">
    <i class="fas fa-arrow-up"></i>
</a>

<!-- JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        // 初始化统计数据
        updateStats();
        updateVisibleCount();

        // 筛选按钮事件
        const filterButtons = document.querySelectorAll('.filter-btn');
        filterButtons.forEach(btn => {
            btn.addEventListener('click', function() {
                filterButtons.forEach(b => b.classList.remove('active'));
                this.classList.add('active');
                filterPackages();
            });
        });

        // 搜索输入事件
        const searchInput = document.getElementById('searchInput');
        searchInput.addEventListener('input', filterPackages);

        // 排序选择事件
        const sortSelect = document.getElementById('sortSelect');
        sortSelect.addEventListener('change', sortPackages);

        // 返回顶部按钮
        const backToTopBtn = document.getElementById('backToTop');
        window.addEventListener('scroll', function() {
            if (window.scrollY > 300) {
                backToTopBtn.style.display = 'flex';
            } else {
                backToTopBtn.style.display = 'none';
            }
        });

        backToTopBtn.addEventListener('click', function(e) {
            e.preventDefault();
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    });

    function filterPackages() {
        const activeFilter = document.querySelector('.filter-btn.active');
        const selectedStyle = activeFilter.dataset.style;
        const searchTerm = document.getElementById('searchInput').value.toLowerCase();

        const packageItems = document.querySelectorAll('#packagesGrid .col-lg-4');
        let visibleCount = 0;

        packageItems.forEach(item => {
            const packageName = item.dataset.packageName || '';
            const styleId = item.dataset.styleId || '';
            let show = true;

            // 按风格筛选
            if (selectedStyle !== 'all' && styleId !== selectedStyle) {
                show = false;
            }

            // 按搜索词筛选
            if (searchTerm && !packageName.includes(searchTerm)) {
                show = false;
            }

            // 显示/隐藏
            item.style.display = show ? '' : 'none';
            if (show) visibleCount++;
        });

        document.getElementById('visibleCount').textContent = visibleCount;
    }

    function sortPackages() {
        const sortValue = document.getElementById('sortSelect').value;
        const container = document.getElementById('packagesGrid');
        const items = Array.from(container.querySelectorAll('.col-lg-4'));

        items.sort((a, b) => {
            switch (sortValue) {
                case 'price_asc':
                    return parseFloat(a.dataset.price) - parseFloat(b.dataset.price);
                case 'price_desc':
                    return parseFloat(b.dataset.price) - parseFloat(a.dataset.price);
                case 'duration_asc':
                    return parseInt(a.dataset.duration) - parseInt(b.dataset.duration);
                case 'duration_desc':
                    return parseInt(b.dataset.duration) - parseInt(a.dataset.duration);
                default:
                    return 0; // 默认保持原顺序
            }
        });

        // 重新排序DOM元素
        items.forEach(item => container.appendChild(item));
    }

    function updateStats() {
        var totalPackages = ${not empty packages ? fn:length(packages) : 0};
        var availablePackages = document.querySelectorAll('[data-status="上架"]').length;

        document.getElementById('totalPackageCount').textContent = totalPackages;
        document.getElementById('availablePackageCount').textContent = availablePackages;
    }

    function updateVisibleCount() {
        const visibleItems = document.querySelectorAll('#packagesGrid .col-lg-4[style*="display: none"]');
        const totalItems = document.querySelectorAll('#packagesGrid .col-lg-4').length;
        const visibleCount = totalItems - visibleItems.length;
        document.getElementById('visibleCount').textContent = visibleCount || totalItems;
    }
</script>
</body>
</html>