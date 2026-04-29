<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${packages.packageName_zjp} - 套餐详情</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        /* 保持原有的所有CSS样式不变 */
        :root {
            --primary-color: #4e54c8;
            --secondary-color: #8f94fb;
            --accent-color: #ff6b6b;
            --light-bg: #f8f9fa;
            --dark-text: #333;
            --light-text: #6c757d;
            --border-radius: 12px;
            --box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        }

        body {
            background-color: #f8f9fa;
            font-family: 'Microsoft YaHei', sans-serif;
            color: var(--dark-text);
            line-height: 1.6;
        }

        .package-container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 25px;
            background: white;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
        }

        .carousel-item img {
            height: 700px;
            object-fit: cover;
            border-radius: 10px;
            cursor: pointer;
            transition: transform 0.3s ease;
        }

        .carousel-item img:hover {
            transform: scale(1.02);
        }

        .price-tag {
            background: linear-gradient(135deg, var(--secondary-color), var(--primary-color));
            color: white;
            padding: 15px 25px;
            border-radius: 50px;
            font-weight: bold;
            font-size: 1.5rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
        }

        .feature-card {
            border: none;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 15px;
            background: var(--light-bg);
            transition: all 0.3s ease;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
        }

        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 20px rgba(0,0,0,0.1);
        }

        .rating {
            color: #ffc107;
            font-size: 1.2rem;
        }

        .review-card {
            border-left: 4px solid var(--primary-color);
            margin-bottom: 25px;
            padding: 20px;
            background: var(--light-bg);
            border-radius: var(--border-radius);
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }

        .merchant-reply-card {
            border-left: 4px solid var(--secondary-color);
            margin: 15px 0 15px 30px;
            padding: 15px;
            background: #f0f8ff;
            border-radius: var(--border-radius);
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
        }

        .avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .merchant-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border: none;
            padding: 12px 30px;
            border-radius: 50px;
            font-weight: bold;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(78, 84, 200, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(78, 84, 200, 0.4);
        }

        .section-title {
            position: relative;
            padding-bottom: 15px;
            margin-bottom: 30px;
            color: var(--dark-text);
            font-weight: 700;
        }

        .section-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 4px;
            background: linear-gradient(135deg, var(--secondary-color), var(--primary-color));
            border-radius: 3px;
        }

        .tag {
            display: inline-block;
            padding: 7px 15px;
            border-radius: 20px;
            font-size: 0.85rem;
            margin: 5px;
            font-weight: 500;
        }

        .tag-scene {
            background-color: #e3f2fd;
            color: #1565c0;
        }

        .tag-give {
            background-color: #e8f5e9;
            color: #2e7d32;
        }

        .tag-deposit {
            background-color: #fff8e1;
            color: #f57c00;
        }

        /* 评价图片样式 */
        .review-images {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 15px;
        }

        .review-image {
            width: 110px;
            height: 110px;
            object-fit: cover;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 3px 6px rgba(0,0,0,0.1);
            border: 2px solid transparent;
        }

        .review-image:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
            border-color: var(--primary-color);
        }

        /* 全屏图片查看样式 */
        .image-viewer {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.9);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 9999;
            opacity: 0;
            visibility: hidden;
            transition: opacity 0.3s ease;
        }

        .image-viewer.active {
            opacity: 1;
            visibility: visible;
        }

        .image-viewer img {
            max-width: 90%;
            max-height: 90%;
            object-fit: contain;
            border-radius: 8px;
            box-shadow: 0 0 30px rgba(255, 255, 255, 0.1);
        }

        .close-viewer {
            position: absolute;
            top: 20px;
            right: 20px;
            color: white;
            font-size: 2rem;
            cursor: pointer;
            background: rgba(0, 0, 0, 0.5);
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            transition: all 0.3s ease;
        }

        .close-viewer:hover {
            background: rgba(0, 0, 0, 0.7);
            transform: rotate(90deg);
        }

        .image-counter {
            position: absolute;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
            color: white;
            font-size: 1.2rem;
            background: rgba(0, 0, 0, 0.5);
            padding: 5px 15px;
            border-radius: 20px;
        }

        /* 返回按钮样式 */
        .back-button {
            position: fixed;
            top: 100px;
            left: 20px;
            z-index: 1000;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 15px rgba(78, 84, 200, 0.4);
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .back-button:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(78, 84, 200, 0.6);
            color: white;
        }

        /* 回复相关样式 */
        .reply-btn {
            background: none;
            border: none;
            color: #4e54c8;
            cursor: pointer;
            font-size: 0.9rem;
            padding: 5px 10px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }

        .reply-btn:hover {
            background-color: #e9ecef;
        }

        .merchant-reply {
            background-color: #f0f8ff;
            padding: 12px;
            border-radius: 6px;
            margin-top: 10px;
            border-left: 3px solid #4e54c8;
        }

        .reply-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 8px;
        }

        .reply-merchant-name {
            font-weight: bold;
            color: #4e54c8;
        }

        .reply-time {
            font-size: 0.8rem;
            color: #6c757d;
        }

        /* 回复模态框样式 */
        .reply-modal .modal-header {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
        }

        .reply-modal .modal-title {
            font-weight: 600;
        }

        .reply-modal .review-content {
            background-color: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 15px;
        }

        .reply-modal .review-author {
            font-weight: 600;
            color: var(--primary-color);
        }

        .reply-modal .review-time {
            font-size: 0.85rem;
            color: var(--light-text);
        }

        .reply-modal .form-label {
            font-weight: 600;
            color: var(--dark-text);
        }

        .reply-modal .form-control {
            border-radius: 8px;
            border: 1px solid #dee2e6;
            padding: 12px;
            resize: vertical;
        }

        .reply-modal .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(78, 84, 200, 0.25);
        }

        /* 成功模态框样式 */
        .success-modal .modal-header {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
        }

        .success-modal .modal-body {
            text-align: center;
            padding: 30px;
        }

        .success-modal .success-icon {
            font-size: 4rem;
            color: #28a745;
            margin-bottom: 20px;
        }

        /* 响应式调整 */
        @media (max-width: 992px) {
            .package-container {
                padding: 20px;
            }

            .carousel-item img {
                height: 400px;
            }
        }

        @media (max-width: 768px) {
            .carousel-item img {
                height: 350px;
            }

            .review-image {
                width: 90px;
                height: 90px;
            }

            .price-tag {
                font-size: 1.2rem;
                padding: 12px 20px;
            }

            .back-button {
                top: 80px;
                left: 15px;
                width: 45px;
                height: 45px;
            }

            .merchant-reply-card {
                margin-left: 15px;
            }
        }
        /* 商家信息区头像样式 */
        #avatarPreview {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid white;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
            margin-right: 15px;
            flex-shrink: 0; /* 防止在小屏被压缩 */
        }
        @media (max-width: 576px) {
            .review-image {
                width: 80px;
                height: 80px;
            }

            .carousel-item img {
                height: 300px;
            }

            .feature-card {
                padding: 12px;
            }

            .back-button {
                top: 70px;
                left: 10px;
                width: 40px;
                height: 40px;
            }
        }
    </style>
</head>
<body>
<!-- 返回按钮 -->
<a href="javascript:history.back()" class="back-button">
    <i class="fas fa-arrow-left"></i>
</a>

<div class="container package-container">
    <div class="row">
        <!-- 左侧：图片轮播 -->
        <div class="col-lg-6 mb-4">
            <div id="packageCarousel" class="carousel slide" data-bs-ride="carousel">
                <div class="carousel-inner rounded-4 overflow-hidden">
                    <c:set var="images" value="${packages.sampleImages_zjp}"/>
                    <c:choose>
                        <c:when test="${not empty images}">
                            <c:forTokens items="${images}" delims="," var="image" varStatus="status">
                                <div class="carousel-item ${status.index == 0 ? 'active' : ''}">
                                    <img src="/${image}" class="d-block w-100" alt="套餐样片 ${status.index + 1}"
                                         onclick="showImage('/${image}')">
                                </div>
                            </c:forTokens>
                        </c:when>
                        <c:otherwise>
                            <div class="carousel-item active">
                                <img src="https://via.placeholder.com/600x400?text=暂无样片" class="d-block w-100" alt="无样片"
                                     onclick="showImage('https://via.placeholder.com/600x400?text=暂无样片')">
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
                <button class="carousel-control-prev" type="button" data-bs-target="#packageCarousel" data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">上一张</span>
                </button>
                <button class="carousel-control-next" type="button" data-bs-target="#packageCarousel" data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">下一张</span>
                </button>
                <div class="carousel-indicators">
                    <c:choose>
                        <c:when test="${not empty images}">
                            <c:forTokens items="${images}" delims="," var="image" varStatus="status">
                                <button type="button" data-bs-target="#packageCarousel" data-bs-slide-to="${status.index}"
                                        class="${status.index == 0 ? 'active' : ''}" aria-current="${status.index == 0 ? 'true' : 'false'}"
                                        aria-label="幻灯片 ${status.index + 1}"></button>
                            </c:forTokens>
                        </c:when>
                        <c:otherwise>
                            <button type="button" data-bs-target="#packageCarousel" data-bs-slide-to="0" class="active"
                                    aria-current="true" aria-label="幻灯片 1"></button>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- 右侧：套餐信息 -->
        <div class="col-lg-6">
            <div class="d-flex justify-content-between align-items-start mb-3">
                <h1 class="fw-bold text-dark">${packages.packageName_zjp}</h1>
                <div class="price-tag">
                    ￥${packages.price_zjp}
                </div>
            </div>

            <div class="mb-4">
                <div class="d-flex align-items-center mb-2">
                    <img id="avatarPreview"
                         src="${empty merchant.avatarUrl_zjp ? '/img/photo119.jpg' : merchant.avatarUrl_zjp}"
                         alt="商家头像">
                    <div class="flex-grow-1">
                        <h5 class="text-muted mb-1">商家：${merchant.shopName_zjp}</h5>
                        <p class="text-secondary mb-1">电话：${merchant.phone_zjp}</p>
                    </div>
                </div>
                <p class="text-secondary">
                    地址：${merchant.province_zjp}${merchant.city_zjp}${merchant.district_zjp}${merchant.address_zjp}
                </p>
            </div>

            <!-- 套餐特色 -->
            <div class="mb-4">
                <h5 class="section-title">套餐特色</h5>
                <div class="row">
                    <div class="col-md-6">
                        <div class="feature-card">
                            <i class="fas fa-clock text-primary me-2"></i>
                            <strong>拍摄时长：</strong>${packages.shootingDuration_zjp}分钟
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="feature-card">
                            <i class="fas fa-users text-success me-2"></i>
                            <strong>适用人数：</strong>${packages.personCount_zjp}人
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="feature-card">
                            <i class="fas fa-images text-info me-2"></i>
                            <strong>原片数量：</strong>${packages.originalcount_zjp}张
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="feature-card">
                            <i class="fas fa-edit text-warning me-2"></i>
                            <strong>精修数量：</strong>${packages.retouched_zjp}张
                        </div>
                    </div>
                </div>
            </div>

            <!-- 标签 -->
            <div class="mb-4">
                <c:if test="${not empty packages.scene_zjp}">
                    <span class="tag tag-scene"><i class="fas fa-map-marker-alt me-1"></i> ${packages.scene_zjp}</span>
                </c:if>
                <c:if test="${not empty packages.depositAmount_zjp}">
                    <span class="tag tag-deposit"><i class="fas fa-money-bill-wave me-1"></i> 需扣押积分￥${packages.depositAmount_zjp}</span>
                </c:if>
            </div>

            <!-- 包含内容 -->
            <div class="mb-4">
                <h5 class="section-title">包含内容</h5>
                <div class="p-3 bg-light rounded">
                    ${packages.containsContent_zjp}
                </div>
            </div>
        </div>
    </div>

    <!-- 评论区域 -->
    <div class="row mt-5">
        <div class="col-12">
            <h3 class="section-title">用户评价</h3>

            <c:choose>
                <c:when test="${empty reviews or reviews.size() == 0}">
                    <div class="text-center py-5">
                        <i class="fas fa-comments fa-3x text-muted mb-3"></i>
                        <h5 class="text-muted">暂无评论</h5>
                        <p class="text-secondary">还没有用户评价，快来成为第一个评价的人吧！</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="row">
                        <c:forEach items="${reviews}" var="review">
                            <c:if test="${review.parentId_zjp == null || review.parentId_zjp == 0}">
                                <div class="col-12">
                                    <div class="review-card">
                                        <div class="d-flex mb-3">
                                            <img src="${not empty review.userAvatar ? review.userAvatar : '/img/photo53.jpg'}"
                                                 class="avatar me-3" alt="用户头像">
                                            <div>
                                                <h6 class="mb-0">${review.userName_zjp}</h6>
                                                <div class="rating">
                                                    <c:forEach begin="1" end="5" var="i">
                                                        <c:choose>
                                                            <c:when test="${i <= review.rating_zjp}">
                                                                <i class="fas fa-star"></i>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <i class="far fa-star"></i>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </c:forEach>
                                                    <span class="ms-2 text-muted">${review.rating_zjp}分</span>
                                                </div>
                                                <small class="text-muted"><i class="far fa-clock me-1"></i> ${review.createdTime_zjp}</small>
                                            </div>
                                        </div>

                                        <p class="mb-3">${review.content_zjp}</p>

                                        <c:if test="${not empty review.photos_zjp}">
                                            <div class="review-images">
                                                <c:forTokens items="${review.photos_zjp}" delims="," var="photo">
                                                    <img src="${photo}" class="review-image" alt="评价图片"
                                                         onclick="showImage('${photo}')">
                                                </c:forTokens>
                                            </div>
                                        </c:if>

                                        <!-- 商家回复按钮 -->
                                        <c:if test="${not empty sessionScope.m and sessionScope.m.merchantId_zjp == packages.merchantId_zjp}">
                                            <div class="mt-3">
                                                <button class="reply-btn" onclick="openReplyModal(${review.reviewId_zjp}, ${packages.packageId_zjp}, '${review.userName_zjp}', '${review.content_zjp}', '${review.createdTime_zjp}')">
                                                    <i class="fas fa-reply me-1"></i> 回复
                                                </button>
                                            </div>
                                        </c:if>

                                        <!-- 显示商家回复 -->
                                        <c:forEach items="${reviews}" var="reply">
                                            <c:if test="${reply.parentId_zjp == review.reviewId_zjp}">
                                                <div class="merchant-reply-card">
                                                    <div class="d-flex mb-2">
                                                        <img src="${empty merchant.avatarUrl_zjp ? '/img/photo119.jpg' : merchant.avatarUrl_zjp}"
                                                             class="merchant-avatar me-3" alt="商家头像">
                                                        <div>
                                                            <h6 class="mb-0">${merchant.shopName_zjp} <span class="badge bg-primary ms-2">商家</span></h6>
                                                            <small class="text-muted"><i class="far fa-clock me-1"></i> ${reply.createdTime_zjp}</small>
                                                        </div>
                                                    </div>
                                                    <p class="mb-0">${reply.content_zjp}</p>
                                                </div>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<!-- 回复模态框 -->
<div class="modal fade reply-modal" id="replyModal" tabindex="-1" aria-labelledby="replyModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="replyModalLabel">回复评论</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <!-- 原评论内容 -->
                <div class="review-content">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="review-author" id="originalReviewAuthor"></span>
                        <span class="review-time" id="originalReviewTime"></span>
                    </div>
                    <p id="originalReviewContent"></p>
                </div>

                <!-- 回复表单 -->
                <form id="replyForm">
                    <input type="hidden" id="replyParentId" name="parentId">
                    <input type="hidden" id="replyPackageId" name="packageId">
                    <div class="mb-3">
                        <label for="replyContent" class="form-label">您的回复</label>
                        <textarea class="form-control" id="replyContent" name="content" rows="5" placeholder="请输入您的回复内容..."></textarea>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary" id="submitReplyBtn">提交回复</button>
            </div>
        </div>
    </div>
</div>

<!-- 成功模态框 -->
<div class="modal fade success-modal" id="successModal" tabindex="-1" aria-labelledby="successModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-sm">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="successModalLabel">操作成功</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="success-icon">
                    <i class="fas fa-check-circle"></i>
                </div>
                <h5 id="successMessage">回复成功！</h5>
            </div>
            <div class="modal-footer justify-content-center">
                <button type="button" class="btn btn-primary" data-bs-dismiss="modal">确定</button>
            </div>
        </div>
    </div>
</div>

<!-- 全屏图片查看器 -->
<div class="image-viewer" id="imageViewer">
    <span class="close-viewer" onclick="hideImage()">&times;</span>
    <img id="fullImage" src="" alt="全屏图片">
    <div class="image-counter" id="imageCounter"></div>
</div>

<!-- Bootstrap JS Bundle with Popper -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 初始化轮播图
    document.addEventListener('DOMContentLoaded', function() {
        const carousel = new bootstrap.Carousel(document.getElementById('packageCarousel'), {
            interval: 5000,
            ride: 'carousel'
        });
    });

    // 显示全屏图片
    function showImage(imageUrl) {
        const viewer = document.getElementById('imageViewer');
        const fullImage = document.getElementById('fullImage');

        fullImage.src = imageUrl;
        viewer.classList.add('active');

        // 禁用页面滚动
        document.body.style.overflow = 'hidden';
    }

    // 隐藏全屏图片
    function hideImage() {
        const viewer = document.getElementById('imageViewer');
        viewer.classList.remove('active');

        // 启用页面滚动
        document.body.style.overflow = 'auto';
    }

    // 点击图片查看器背景也可以关闭
    document.getElementById('imageViewer').addEventListener('click', function(e) {
        if (e.target === this) {
            hideImage();
        }
    });

    // 支持ESC键关闭图片查看器
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            hideImage();
        }
    });

    // 打开回复模态框
    function openReplyModal(reviewId, packageId, userName, content, createdTime) {
        // 设置模态框内容
        document.getElementById('originalReviewAuthor').textContent = userName;
        document.getElementById('originalReviewContent').textContent = content;
        document.getElementById('originalReviewTime').textContent = createdTime;

        // 设置隐藏字段
        document.getElementById('replyParentId').value = reviewId;
        document.getElementById('replyPackageId').value = packageId;

        // 清空回复内容
        document.getElementById('replyContent').value = '';

        // 显示模态框
        const replyModal = new bootstrap.Modal(document.getElementById('replyModal'));
        replyModal.show();
    }

    // 提交回复
    document.getElementById('submitReplyBtn').addEventListener('click', function() {
        const parentId = document.getElementById('replyParentId').value;
        const packageId = document.getElementById('replyPackageId').value;
        const content = document.getElementById('replyContent').value.trim();

        if (!content) {
            alert('请输入回复内容');
            return;
        }

        // 显示加载状态
        const submitBtn = document.getElementById('submitReplyBtn');
        const originalText = submitBtn.textContent;
        submitBtn.textContent = '提交中...';
        submitBtn.disabled = true;

        const formData = new FormData();
        formData.append('parentId', parentId);
        formData.append('packageId', packageId);
        formData.append('content', content);

        fetch('${pageContext.request.contextPath}/reviews/submitReply', {
            method: 'POST',
            body: formData
        })
            .then(response => {
                if (!response.ok) {
                    throw new Error('网络响应异常，状态码: ' + response.status);
                }
                return response.json();
            })
            .then(data => {
                if (data.success) {
                    // 回复成功，关闭回复模态框
                    const replyModal = bootstrap.Modal.getInstance(document.getElementById('replyModal'));
                    replyModal.hide();

                    // 显示成功模态框
                    const successModal = new bootstrap.Modal(document.getElementById('successModal'));
                    successModal.show();

                    // 刷新页面以显示最新回复
                    setTimeout(() => {
                        location.reload();
                    }, 1500);
                } else {
                    alert('回复失败：' + (data.message || '未知错误'));
                }
            })
            .catch(error => {
                console.error('提交回复时发生错误:', error);
                alert('提交回复时发生错误，请稍后重试');
            })
            .finally(() => {
                // 恢复按钮状态
                submitBtn.textContent = originalText;
                submitBtn.disabled = false;
            });
    });

</script>
</body>
</html>