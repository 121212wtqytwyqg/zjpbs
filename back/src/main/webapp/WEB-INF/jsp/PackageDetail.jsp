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

        .avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid white;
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
            gap: 12px; /* 增加图片间距 */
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

        /* 新增：咨询按钮样式 */
        .consult-btn {
            background: linear-gradient(135deg, var(--accent-color), #ff8e8e);
            border: none;
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(255, 107, 107, 0.3);
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .consult-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(255, 107, 107, 0.4);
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
        /* 聊天对话框样式 */
        /* 替换原有的 .chat-modal 样式 */
        .chat-modal {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 400px;
            height: 600px;
            max-width: 95vw;
            max-height: 90vh;
            background: white;
            border-radius: 12px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.2);
            z-index: 1050;
            display: none;
            flex-direction: column;
            overflow: hidden;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .chat-modal.active {
            display: flex;
            opacity: 1;
        }

        .chat-header {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            padding: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .chat-header h5 {
            margin: 0;
            font-weight: 600;
        }

        .close-chat {
            background: none;
            border: none;
            color: white;
            font-size: 1.2rem;
            cursor: pointer;
        }

        .chat-messages {
            flex: 1;
            padding: 15px;
            overflow-y: auto;
            background-color: #f8f9fa;
        }

        .message {
            max-width: 80%;
            margin-bottom: 15px;
            padding: 10px 15px;
            border-radius: 18px;
            position: relative;
            word-wrap: break-word;
        }

        .message-sent {
            background-color: #007bff;
            color: white;
            margin-left: auto;
            border-bottom-right-radius: 5px;
        }

        .message-received {
            background-color: #d9fdd3;
            color: #333;
            border: 1px solid #e0e0e0;
            margin-right: auto;
            border-bottom-left-radius: 5px;
        }

        .message-time {
            font-size: 0.7rem;
            opacity: 0.7;
            margin-top: 5px;
            text-align: right;
        }

        .message img, .message a {
            max-width: 200px;
            border-radius: 8px;
            margin-top: 5px;
        }

        .chat-input {
            padding: 15px;
            border-top: 1px solid #e0e0e0;
            background: white;
            display: flex;
            gap: 10px;
        }

        .chat-input input {
            flex: 1;
            border: 1px solid #ddd;
            border-radius: 20px;
            padding: 10px 15px;
            outline: none;
        }

        .chat-input button {
            background: var(--primary-color);
            border: none;
            color: white;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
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

        .upload-status {
            font-size: 0.8rem;
            padding: 0 15px 10px;
            color: var(--light-text);
        }

        /* 响应式调整 */
        @media (max-width: 768px) {
            .chat-modal {
                width: 100%;
                height: 100%;
                bottom: 0;
                right: 0;
                border-radius: 0;
            }
        }

        /* 商家回复卡片样式 */
        .merchant-reply-card {
            border-left: 4px solid var(--secondary-color);
            margin: 15px 0 15px 30px;
            padding: 15px;
            background: #f0f8ff;
            border-radius: var(--border-radius);
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
        }

        .merchant-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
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
                    <img id="avatarPreview" src="${empty m.avatarUrl_zjp ? '/img/photo119.jpg' : m.avatarUrl_zjp}" alt="头像预览">
                    <div class="flex-grow-1">
                        <h5 class="text-muted mb-1">商家：${m.shopName_zjp}</h5>
                        <p class="text-secondary mb-1">电话：${m.phone_zjp}</p>
                    </div>
                    <div class="d-flex gap-2">
                        <button class="consult-btn" onclick="openChat('${m.merchantId_zjp}', '${m.shopName_zjp}', '${m.avatarUrl_zjp}')">
                            <i class="fas fa-comments"></i> 联系
                        </button>
                        <a href="${pageContext.request.contextPath}/merchant/shop/${m.merchantId_zjp}" class="btn btn-outline-primary consult-btn">
                            <i class="fas fa-store"></i> 进店逛逛
                        </a>
                    </div>
                </div>
                <p class="text-secondary">地址：${m.province_zjp}·${m.city_zjp}·${m.district_zjp}·${m.address_zjp}</p>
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
                    <span class="tag tag-deposit"><i class="fas fa-money-bill-wave me-1"></i> 扣押积分￥${packages.depositAmount_zjp}</span>
                </c:if>
            </div>

            <!-- 包含内容 -->
            <div class="mb-4">
                <h5 class="section-title">包含内容</h5>
                <div class="p-3 bg-light rounded">
                    ${packages.containsContent_zjp}
                </div>
            </div>

            <!-- 购买按钮 -->
            <div class="d-grid gap-2">
                <button class="btn btn-primary btn-lg" onclick="showBookingModal(
                        '${packages.packageId_zjp}',
                        '${packages.packageName_zjp}',
                        '${m.merchantId_zjp}',
                        '${m.shopName_zjp}',
                        '${packages.depositAmount_zjp}',
                        '${packages.scene_zjp}'
                        )">
                    <i class="fas fa-shopping-cart me-2"></i> 立即预约
                </button>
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
                                        <!-- ✅ 新增：显示商家回复 -->
                                        <c:forEach items="${reviews}" var="reply">
                                            <c:if test="${reply.parentId_zjp == review.reviewId_zjp}">
                                                <div class="merchant-reply-card">
                                                    <div class="d-flex mb-2">
                                                        <img src="${empty m.avatarUrl_zjp ? '/img/photo119.jpg' :m.avatarUrl_zjp}"
                                                             class="merchant-avatar me-3" alt="商家头像">
                                                        <div>
                                                            <h6 class="mb-0">${m.shopName_zjp} <span class="badge bg-primary ms-2">商家</span></h6>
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

<!-- 全屏图片查看器 -->
<div class="image-viewer" id="imageViewer">
    <span class="close-viewer" onclick="hideImage()">&times;</span>
    <img id="fullImage" src="" alt="全屏图片">
    <div class="image-counter" id="imageCounter"></div>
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
<!-- 聊天对话框 -->
<div class="chat-modal" id="chatModal">
    <div class="chat-header">
        <h5 id="chatMerchantName">商家名称</h5>
        <button class="close-chat" onclick="closeChat()">
            <i class="fas fa-times"></i>
        </button>
    </div>
    <div class="chat-messages" id="chatMessages">
        <div class="text-center text-muted py-4">加载历史消息...</div>
    </div>
    <div class="upload-status" id="uploadStatus"></div>
    <div class="chat-input">
        <input type="text" id="messageInput" placeholder="输入消息..." onkeypress="handleKeyPress(event)">
        <div class="file-input-wrapper">
            <button type="button" class="btn btn-outline-secondary">
                <i class="fas fa-paperclip"></i>
            </button>
            <input type="file" id="fileInput" accept="image/*,.pdf,.doc,.docx,.zip" onchange="sendFile()">
        </div>
        <button onclick="sendMessage()">
            <i class="fas fa-paper-plane"></i>
        </button>
    </div>
</div>
<!-- Bootstrap JS Bundle with Popper -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
<script>
    let currentMerchantId = null;
    let userId = ${u.userId_zjp}; // 假设用户信息已存储在u对象中

    // 打开聊天对话框
    function openChat(merchantId, merchantName, avatarUrl) {
        currentMerchantId = merchantId;
        document.getElementById('chatMerchantName').textContent = merchantName;
        document.getElementById('chatModal').classList.add('active');

        // 加载历史消息
        loadChatHistory(merchantId);
    }

    // 关闭聊天对话框
    function closeChat() {
        document.getElementById('chatModal').classList.remove('active');
        currentMerchantId = null;
    }

    // 加载聊天历史
    function loadChatHistory(merchantId) {
        const messagesContainer = document.getElementById('chatMessages');

        // 使用AJAX获取历史消息
        fetch('${pageContext.request.contextPath}/messages/getMessageHistory2?' + new URLSearchParams({
            senderId: merchantId,
            receiverId: userId,
            senderType: 'merchant',
            receiverType: 'user'
        }))
            .then(response => response.json())
            .then(data => {
                renderMessages(data);
            })
            .catch(error => {
                console.error('加载消息失败:', error);
                messagesContainer.innerHTML = '<div class="text-center text-danger">加载消息失败</div>';
            });
    }

    // 渲染消息
    function renderMessages(msgList) {
        const messagesContainer = document.getElementById('chatMessages');
        messagesContainer.innerHTML = '';

        if (!msgList || msgList.length === 0) {
            messagesContainer.innerHTML = '<div class="text-center text-muted py-4">暂无消息记录</div>';
            return;
        }

        msgList.forEach(msg => {
            // ✅ 正确判断：当前用户是否是发送者
            const isCurrentUserSender = (msg.senderId_zjp == userId && msg.senderType_zjp === 'user');

            const messageDiv = document.createElement('div');
            // 用户发送的消息靠右，商家发送的消息靠左
            if (isCurrentUserSender) {
                messageDiv.className = 'message message-sent';
            } else {
                messageDiv.className = 'message message-received';
            }
            <%--messageDiv.className = `message ${isCurrentUserSender ? 'message-received':'message-sent'}`;--%>

            // 消息内容处理
            const messageText = msg.message_zjp || '';
            if (messageText.match(/\.(jpeg|jpg|png|gif|bmp|webp)$/i)) {
                const img = document.createElement('img');
                img.src = messageText;
                img.alt = '图片';
                img.style.maxWidth = '200px';
                img.style.cursor = 'pointer';
                img.onclick = () => window.open(messageText, '_blank');
                messageDiv.appendChild(img);
            } else if (messageText.match(/\.(pdf|doc|docx|zip|rar|txt|xls|xlsx)$/i)) {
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
            } else {
                messageDiv.textContent = messageText;
            }

            // 添加时间
            const timeDiv = document.createElement('div');
            timeDiv.className = 'message-time';
            timeDiv.textContent = formatTime(msg.createdTime_zjp);
            messageDiv.appendChild(timeDiv);

            messagesContainer.appendChild(messageDiv);
        });

        // 滚动到底部
        messagesContainer.scrollTop = messagesContainer.scrollHeight;
    }

    // 发送消息
    function sendMessage() {
        const input = document.getElementById('messageInput');
        const text = input.value.trim();

        if (!currentMerchantId || !text) return;

        fetch('${pageContext.request.contextPath}/messages/sendMessage2', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: new URLSearchParams({
                senderId: userId,
                senderType: 'user',
                receiverId: currentMerchantId,
                receiverType: 'merchant',
                message: text
            })
        })
            .then(response => {
                if (response.ok) {
                    input.value = '';
                    loadChatHistory(currentMerchantId);
                } else {
                    alert('发送消息失败');
                }
            })
            .catch(error => {
                console.error('发送消息失败:', error);
                alert('发送消息失败');
            });
    }

    // 发送文件
    function sendFile() {
        const fileInput = document.getElementById('fileInput');
        const file = fileInput.files[0];
        const statusDiv = document.getElementById('uploadStatus');

        if (!file || !currentMerchantId) return;

        statusDiv.textContent = '上传中...';

        const formData = new FormData();
        formData.append('file', file);
        formData.append('senderId', userId);
        formData.append('senderType', 'user');
        formData.append('receiverId', currentMerchantId);
        formData.append('receiverType', 'merchant');

        fetch('${pageContext.request.contextPath}/messages/uploadMessageFile', {
            method: 'POST',
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    statusDiv.textContent = '上传成功';
                    loadChatHistory(currentMerchantId);
                    setTimeout(() => statusDiv.textContent = '', 2000);
                } else {
                    statusDiv.textContent = '上传失败: ' + (data.message || '未知错误');
                }
            })
            .catch(error => {
                console.error('上传文件失败:', error);
                statusDiv.textContent = '上传失败';
            });

        fileInput.value = '';
    }

    // 辅助函数
    function formatTime(timestamp) {
        const date = new Date(timestamp);
        return date.toLocaleDateString() + ' ' + date.toLocaleTimeString([], {hour: '2-digit', minute:'2-digit'});
    }

    function getFileName(url) {
        return url.substring(url.lastIndexOf('/') + 1);
    }

    function handleKeyPress(event) {
        if (event.key === 'Enter' && !event.shiftKey) {
            event.preventDefault();
            sendMessage();
        }
    }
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

    // 显示预约弹窗
    function showBookingModal(packageId, packageName, merchantId, merchantName, deposit, scene) {
        try {
            const modalEl = document.getElementById('bookingModal');
            if (!modalEl) {
                console.error('Modal element not found');
                return;
            }

            const modal = new bootstrap.Modal(modalEl);

            // 设置表单值
            document.getElementById('packageId').value = packageId;
            document.getElementById('packageName').value = packageName;
            document.getElementById('merchantId').value = merchantId;
            document.getElementById('merchantName').value = merchantName;
            document.getElementById('deposit').value = deposit;
            document.getElementById('depositAmountValue').value = deposit.replace('¥', '');
            document.getElementById('scene').value = scene;

            // 设置时间输入框的最小值为当前时间
            const now = new Date();
            // 将时间调整为本地时间，并格式化为datetime-local所需的格式
            const timezoneOffset = now.getTimezoneOffset() * 60000; // 时区偏移毫秒数
            const localISOTime = new Date(now - timezoneOffset).toISOString().slice(0, 16);
            document.getElementById('appointmentTime').min = localISOTime;

            // 地址字段显示逻辑
            const addressField = document.getElementById('addressField');
            const addressInput = document.querySelector('input[name="address_zjp"]');

            if (scene === '室内') {
                addressField.style.display = 'none';
                // 如果是室内，可以在这里设置商家地址（可选）
                // addressInput.value = '商家地址将自动填充';
            } else {
                addressField.style.display = 'block';
                addressInput.value = ''; // 清空地址输入框
            }

            modal.show();
        } catch (e) {
            console.error('Error showing booking modal:', e);
            alert('无法打开预约窗口，请刷新页面重试');
        }
    }

    // 预约表单提交处理
    document.addEventListener('DOMContentLoaded', function() {
        const bookingForm = document.getElementById('bookingForm');
        if (bookingForm) {
            bookingForm.addEventListener('submit', function(e) {
                e.preventDefault();

                // 验证预约时间是否在未来
                const appointmentTimeInput = document.getElementById('appointmentTime');
                const selectedTime = new Date(appointmentTimeInput.value);
                const now = new Date();

                if (selectedTime <= now) {
                    alert('请选择未来的时间进行预约');
                    return;
                }

                // 如果是室外拍摄，验证地址是否填写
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
                            // 关闭预约弹窗
                            const modal = bootstrap.Modal.getInstance(document.getElementById('bookingModal'));
                            modal.hide();

                            // 显示成功弹窗
                            const successModal = new bootstrap.Modal(document.getElementById('successModal'));
                            successModal.show();

                            // 重置表单
                            bookingForm.reset();

                            // 3秒后自动关闭成功弹窗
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
                        // 无论成功失败都恢复按钮状态
                        submitBtn.disabled = false;
                        submitBtn.textContent = originalText;
                    });
            });
        }
    });
</script>
</body>
</html>