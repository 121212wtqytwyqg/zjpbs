<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html>
<head>
    <title>我的预约</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* 原有样式保持不变 */
        :root {
            --primary-color: #FF6B6B;
            --secondary-color: #4ECDC4;
            --accent-color: #FFE66D;
            --dark-color: #292F36;
            --light-color: #F7FFF7;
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
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
        }

        .appointment-card {
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            transition: transform 0.3s;
            margin-bottom: 20px;
            border: none;
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .appointment-card:hover {
            transform: translateY(-5px);
        }

        .appointment-card .card-body {
            flex: 1;
        }

        .cancel-reason-textarea {
            min-height: 100px;
        }

        .package-img-container {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 10px;
        }

        .package-img {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 5px;
            cursor: pointer;
            transition: transform 0.3s;
        }

        .package-img:hover {
            transform: scale(1.05);
        }

        .appointment-img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 8px;
        }

        /* 二维码样式 */
        .qr-code-container {
            text-align: center;
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 8px;
            margin-top: 15px;
        }

        .qr-code-image {
            max-width: 150px;
            max-height: 150px;
            margin-bottom: 10px;
            border: 1px solid #dee2e6;
            border-radius: 5px;
            padding: 5px;
            background-color: white;
        }

        .qr-code-actions {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 10px;
        }

        @media (max-width: 768px) {
            .appointment-img {
                width: 80px;
                height: 80px;
            }

            .qr-code-image {
                max-width: 120px;
                max-height: 120px;
            }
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

        /* Toast样式 */
        .toast-container {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 1055;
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
    <h2 class="section-title">我的预约记录</h2>
    <!-- 搜索和状态过滤栏 -->
    <div class="row mb-4">
        <div class="col-md-6">
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-search"></i></span>
                <input type="text" class="form-control" id="searchInput" placeholder="搜索预约编号、商家或套餐...">
            </div>
        </div>
        <div class="col-md-6 d-flex flex-wrap gap-2 align-items-center justify-content-md-end mt-2 mt-md-0">
            <small class="me-2">状态筛选：</small>
            <button class="btn btn-outline-secondary btn-sm filter-status active" data-status="all">全部</button>
            <button class="btn btn-outline-warning btn-sm filter-status" data-status="待确认">待确认</button>
            <button class="btn btn-outline-info btn-sm filter-status" data-status="待到达">待到达</button>
            <button class="btn btn-outline-info btn-sm filter-status" data-status="待完成">待完成</button>
            <button class="btn btn-outline-success btn-sm filter-status" data-status="已完成">已完成</button>
            <button class="btn btn-outline-secondary btn-sm filter-status" data-status="未到达">未到达</button>
            <button class="btn btn-outline-danger btn-sm filter-status" data-status="已取消">已取消</button>
        </div>
    </div>

    <c:if test="${empty appointments}">
        <div class="text-center py-5">
            <i class="fas fa-calendar-times fa-4x mb-3" style="color: #6c757d;"></i>
            <h4 class="mb-3">暂无预约记录</h4>
            <p class="text-muted">您还没有预约任何写真套餐，快去首页看看吧~</p>
            <a href="${pageContext.request.contextPath}/user/userMain" class="btn btn-primary mt-3">去预约</a>
        </div>
    </c:if>

    <c:if test="${not empty appointments}">
        <div class="row row-cols-1 row-cols-md-2 g-4">
            <c:forEach items="${appointments}" var="appointment">
                <div class="col">
                    <div class="card appointment-card"
                         data-appointment-id="${appointment.appointmentId_zjp}"
                         data-status="${appointment.status_zjp}"
                         data-merchant="<c:if test="${not empty merchant}">${merchant.shopName_zjp}</c:if>"
                         data-package="<c:if test="${not empty pkg}">${pkg.packageName_zjp}</c:if>"
                         data-appointment-time="${appointment.appointmentTime_zjp}">

                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">预约编号: ${appointment.appointmentId_zjp}</h5>
                            <span class="badge
                                <c:choose>
                                     <c:when test="${appointment.status_zjp == '待确认'}">bg-warning text-dark</c:when>
                                            <c:when test="${appointment.status_zjp == '待完成'}">bg-success</c:when>
                                            <c:when test="${appointment.status_zjp == '已完成'}">bg-success</c:when>
                                            <c:when test="${appointment.status_zjp == '已取消'}">bg-danger</c:when>
                                            <c:when test="${appointment.status_zjp == '待到达'}">bg-success</c:when>
                                            <c:when test="${appointment.status_zjp == '未到达'}">bg-danger</c:when>
                                    <c:otherwise>bg-secondary</c:otherwise>
                                </c:choose>">
                                    ${appointment.status_zjp}
                            </span>
                        </div>
                        <div class="card-body">
                            <div class="d-flex mb-3">
                                <div class="flex-shrink-0">
                                    <c:set var="pkg" value="${null}"/>
                                    <c:forEach items="${pkgList}" var="p">
                                        <c:if test="${p.packageId_zjp == appointment.packageId_zjp}">
                                            <c:set var="pkg" value="${p}"/>
                                        </c:if>
                                    </c:forEach>
                                    <c:if test="${not empty pkg}">
                                        <c:set var="firstImage" value="${fn:split(pkg.sampleImages_zjp, ',')[0]}" />
                                        <img src="/${firstImage}" class="appointment-img rounded" alt="${pkg.packageName_zjp}">
                                    </c:if>
                                </div>
                                <div class="flex-grow-1 ms-3">
                                    <h5>
                                        <c:if test="${not empty pkg}">
                                            ${pkg.packageName_zjp}
                                        </c:if>
                                    </h5>
                                    <p class="text-muted mb-1">
                                        <i class="fas fa-store me-2"></i>
                                        <c:set var="merchant" value="${null}"/>
                                        <c:forEach items="${merchantList}" var="m">
                                            <c:if test="${m.merchantId_zjp == appointment.merchantId_zjp}">
                                                <c:set var="merchant" value="${m}"/>
                                            </c:if>
                                        </c:forEach>
                                        <c:if test="${not empty merchant}">
                                            ${merchant.shopName_zjp}
                                        </c:if>
                                    </p>
                                    <p class="text-muted mb-1">
                                        <i class="fas fa-map-marker-alt me-2"></i>
                                            ${appointment.address_zjp}
                                    </p>
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>预约时间:</strong>
                                            ${appointment.appointmentTime_zjp}
                                    </p>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>拍摄地点:</strong> ${appointment.address_zjp}</p>
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>创建时间:</strong>
                                            ${appointment.createdTime_zjp}
                                    </p>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-1"><strong>支付状态:</strong>
                                        <c:choose>
                                            <c:when test="${appointment.paymentStatus_zjp == '部分支付'}">
                                                <span class="text-warning">已押积分 ¥${appointment.depositAmount_zjp}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-success">已全款支付</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </p>
                                </div>
                            </div>

                            <!-- 二维码展示区域 - 仅对已确认的预约显示 -->
                            <c:if test="${appointment.status_zjp == '待到达' and not empty appointment.QRcode_zjp}">
                                <div class="qr-code-container">
                                    <h6><i class="fas fa-qrcode me-2"></i>预约二维码</h6>
                                    <img src="${pageContext.request.contextPath}${appointment.QRcode_zjp}"
                                         class="qr-code-image"
                                         alt="预约二维码">
                                    <p class="small text-muted">请向商家出示此二维码进行核销</p>
                                    <div class="qr-code-actions">
                                        <button class="btn btn-outline-primary btn-sm view-qr-btn"
                                                data-qr-url="${pageContext.request.contextPath}${appointment.QRcode_zjp}">
                                            <i class="fas fa-expand me-1"></i>查看大图
                                        </button>
                                        <button class="btn btn-outline-success btn-sm download-qr-btn"
                                                data-qr-url="${pageContext.request.contextPath}${appointment.QRcode_zjp}"
                                                data-appointment-id="${appointment.appointmentId_zjp}">
                                            <i class="fas fa-download me-1"></i>下载
                                        </button>
                                    </div>
                                </div>
                            </c:if>

                            <c:if test="${appointment.status_zjp == '已取消' and not empty appointment.reason_zjp}">
                                <div class="alert alert-danger mt-3">
                                    <h6><i class="fas fa-exclamation-circle me-2"></i>取消原因</h6>
                                    <p class="mb-0">${appointment.reason_zjp}</p>
                                </div>
                            </c:if>

                            <c:if test="${not empty appointment.specialRequests_zjp}">
                                <div class="alert alert-light">
                                    <h6><i class="fas fa-comment-dots me-2"></i>特殊要求</h6>
                                    <p class="mb-0">${appointment.specialRequests_zjp}</p>
                                </div>
                            </c:if>

                            <div class="d-flex justify-content-between mt-3">
                                <button class="btn btn-outline-primary btn-sm" data-bs-toggle="modal" data-bs-target="#detailModal${appointment.appointmentId_zjp}">
                                    <i class="fas fa-info-circle me-1"></i>详情
                                </button>
                                <div>
                                    <c:if test="${appointment.status_zjp == '待确认' or appointment.status_zjp == '待到达'}">
                                        <button class="btn btn-outline-danger btn-sm me-2 cancel-btn"
                                                data-appointment-id="${appointment.appointmentId_zjp}"
                                                data-appointment-time="${appointment.appointmentTime_zjp}">
                                            <i class="fas fa-times me-1"></i>取消
                                        </button>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        <!-- 无结果提示 -->
        <div id="noResultsMessage" class="text-center py-5" style="display: none;">
            <i class="fas fa-calendar-times fa-4x mb-3" style="color: #6c757d;"></i>
            <h4 class="mb-3">暂无该状态的预约</h4>
            <p class="text-muted">当前筛选条件下没有找到任何预约记录。</p>
        </div>
    </c:if>
</div>

<!-- 取消预约模态框 -->
<div class="modal fade" id="cancelModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">取消预约</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="cancelForm">
                    <input type="hidden" id="cancelAppointmentId" name="appointmentId">
                    <div class="mb-3">
                        <label for="cancelReason" class="form-label">取消原因</label>
                        <textarea class="form-control cancel-reason-textarea" id="cancelReason" name="cancelReason"
                                  placeholder="请简要说明取消原因..." required></textarea>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">关闭</button>
                <button type="button" class="btn btn-danger" id="confirmCancelBtn">确认取消</button>
            </div>
        </div>
    </div>
</div>

<!-- 二维码大图查看模态框 -->
<div class="modal fade" id="qrCodeModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">预约二维码</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body text-center">
                <img id="qrCodeLargeImage" src="" alt="预约二维码" class="img-fluid">
                <p class="mt-3 text-muted">请向商家出示此二维码进行核销</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">关闭</button>
                <button type="button" class="btn btn-primary" id="downloadLargeQrBtn">下载二维码</button>
            </div>
        </div>
    </div>
</div>

<!-- 为每个预约创建详情模态框 -->
<c:if test="${not empty appointments}">
    <c:forEach items="${appointments}" var="appointment">
        <div class="modal fade" id="detailModal${appointment.appointmentId_zjp}" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">预约详情 - ${appointment.appointmentId_zjp}</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row mb-4">
                            <div class="col-md-6">
                                <h6>套餐信息</h6>
                                <c:set var="pkg" value="${null}"/>
                                <c:forEach items="${pkgList}" var="p">
                                    <c:if test="${p.packageId_zjp == appointment.packageId_zjp}">
                                        <c:set var="pkg" value="${p}"/>
                                    </c:if>
                                </c:forEach>
                                <c:if test="${not empty pkg}">
                                    <p class="mb-1"><strong>套餐名称:</strong> ${pkg.packageName_zjp}</p>
                                    <p class="mb-1"><strong>价格:</strong> ${pkg.price_zjp}</p>
                                    <p class="mb-1"><strong>拍摄时长:</strong> ${pkg.shootingDuration_zjp}分钟</p>
                                    <p class="mb-1"><strong>适用人数:</strong> ${pkg.personCount_zjp}人</p>
                                    <p class="mb-1"><strong>原片数量:</strong> ${pkg.originalcount_zjp}张</p>
                                    <p class="mb-1"><strong>精修数量:</strong> ${pkg.retouched_zjp}张</p>
                                    <p class="mb-1"><strong>包含内容:</strong> ${pkg.containsContent_zjp}</p>
                                    <p class="mb-1"><strong>超额底片费用:</strong> ${pkg.extraOriginal_zjp}元/张</p>
                                    <p class="mb-1"><strong>超额精修费用:</strong> ${pkg.extraRetouched_zjp}元/张</p>
                                </c:if>
                            </div>
                            <div class="col-md-6">
                                <h6>商家信息</h6>
                                <c:set var="merchant" value="${null}"/>
                                <c:forEach items="${merchantList}" var="m">
                                    <c:if test="${m.merchantId_zjp == appointment.merchantId_zjp}">
                                        <c:set var="merchant" value="${m}"/>
                                    </c:if>
                                </c:forEach>
                                <c:if test="${not empty merchant}">
                                    <p class="mb-1"><strong>商家名称:</strong> ${merchant.shopName_zjp}</p>
                                    <p class="mb-1"><strong>营业时间:</strong> ${merchant.businessHours_zjp}</p>
                                    <p class="mb-1"><strong>联系电话:</strong> ${merchant.phone_zjp}</p>
                                    <p class="mb-1"><strong>商家地址:</strong>
                                            ${merchant.province_zjp}${merchant.city_zjp}${merchant.district_zjp}${merchant.address_zjp}
                                    </p>
                                </c:if>
                            </div>
                        </div>

                        <div class="row mb-4">
                            <div class="col-md-6">
                                <h6>预约信息</h6>
                                <p class="mb-1"><strong>预约时间:</strong>
                                        ${appointment.appointmentTime_zjp}
                                </p>
                                <p class="mb-1"><strong>创建时间:</strong>
                                        ${appointment.createdTime_zjp}
                                </p>
                                <p class="mb-1"><strong>拍摄场景:</strong> ${appointment.scene_zjp}</p>
                                <p class="mb-1"><strong>拍摄地址:</strong> ${appointment.address_zjp}</p>
                            </div>
                            <div class="col-md-6">
                                <h6>支付信息</h6>
                                <p class="mb-1"><strong>预约总金额:</strong>
                                    <span class="text-danger fw-bold">¥${appointment.totalAmount_zjp}</span>
                                </p>
                                <p class="mb-1"><strong>扣押积分:</strong>
                                    ¥${appointment.depositAmount_zjp}
                                </p>
                                <p class="mb-1"><strong>支付状态:</strong>
                                    <c:choose>
                                        <c:when test="${appointment.paymentStatus_zjp == '部分支付'}">
                                            <span class="badge bg-warning text-dark">部分支付</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-success">已支付</span>
                                        </c:otherwise>
                                    </c:choose>
                                </p>
                                <p class="mb-1"><strong>预约状态:</strong>
                                    <span class="badge
                                        <c:choose>
                                            <c:when test="${appointment.status_zjp == '待确认'}">bg-warning text-dark</c:when>
                                            <c:when test="${appointment.status_zjp == '待完成'}">bg-success</c:when>
                                            <c:when test="${appointment.status_zjp == '已完成'}">bg-danger</c:when>
                                            <c:when test="${appointment.status_zjp == '已取消'}">bg-danger</c:when>
                                            <c:when test="${appointment.status_zjp == '待到达'}">bg-danger</c:when>
                                            <c:when test="${appointment.status_zjp == '未到达'}">bg-danger</c:when>

                                            <c:otherwise>bg-secondary</c:otherwise>
                                        </c:choose>">
                                            ${appointment.status_zjp}
                                    </span>
                                </p>
                            </div>
                        </div>

                        <!-- 二维码展示区域 - 仅对已确认的预约显示 -->
                        <c:if test="${appointment.status_zjp == '已确认' and not empty appointment.QRcode_zjp}">
                            <div class="mb-4">
                                <h6>预约二维码</h6>
                                <div class="qr-code-container">
                                    <img src="${pageContext.request.contextPath}${appointment.QRcode_zjp}"
                                         class="qr-code-image"
                                         alt="预约二维码">
                                    <p class="small text-muted">请向商家出示此二维码进行核销</p>
                                    <div class="qr-code-actions">
                                        <button class="btn btn-outline-primary btn-sm view-qr-btn"
                                                data-qr-url="${pageContext.request.contextPath}${appointment.QRcode_zjp}">
                                            <i class="fas fa-expand me-1"></i>查看大图
                                        </button>
                                        <button class="btn btn-outline-success btn-sm download-qr-btn"
                                                data-qr-url="${pageContext.request.contextPath}${appointment.QRcode_zjp}"
                                                data-appointment-id="${appointment.appointmentId_zjp}">
                                            <i class="fas fa-download me-1"></i>下载
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </c:if>

                        <c:if test="${appointment.status_zjp == '已取消' and not empty appointment.reason_zjp}">
                            <div class="mb-3">
                                <h6>取消原因</h6>
                                <div class="p-3 bg-light rounded">
                                        ${appointment.reason_zjp}
                                </div>
                            </div>
                        </c:if>

                        <c:if test="${not empty appointment.specialRequests_zjp}">
                            <div class="mb-3">
                                <h6>特殊要求</h6>
                                <div class="p-3 bg-light rounded">
                                        ${appointment.specialRequests_zjp}
                                </div>
                            </div>
                        </c:if>

                        <c:if test="${not empty pkg}">
                            <div class="mb-3">
                                <h6>套餐样片</h6>
                                <div class="package-img-container">
                                    <c:forTokens items="${pkg.sampleImages_zjp}" delims="," var="imagePath" varStatus="status">
                                        <img src="/${imagePath}" class="package-img" alt="样片${status.index+1}">
                                    </c:forTokens>
                                </div>
                            </div>
                        </c:if>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">关闭</button>
                    </div>
                </div>
            </div>
        </div>
    </c:forEach>
</c:if>
<!-- Toast容器 -->
<div class="toast-container"></div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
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
    let selectedAvatarFile = null;
    let currentQrUrl = '';

    // 头像选择预览
    document.getElementById('avatarInput').addEventListener('change', function(e) {
        const file = e.target.files[0];
        if (file) {
            if (!file.type.startsWith('image/')) {
                document.getElementById('uploadStatus').textContent = '请选择图片文件';
                document.getElementById('uploadStatus').style.color = 'red';
                return;
            }
            if (file.size > 2 * 1024 * 1024) {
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
                if (!response.ok) throw new Error('上传失败: ' + response.statusText);
                return response.json();
            })
            .then(data => {
                if (data.success) {
                    document.getElementById('userAvatar').src = data.avatarUrl + '?t=' + new Date().getTime();
                    const modal = bootstrap.Modal.getInstance(document.getElementById('avatarUploadModal'));
                    modal.hide();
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

    $(document).ready(function() {
        // ========== 新增：前端过滤逻辑 ==========
        const appointmentCards = $('.appointment-card');

        $('#searchInput').on('input', applyFilters);

        $('.filter-status').on('click', function() {
            $('.filter-status').removeClass('active');
            $(this).addClass('active');
            applyFilters();
        });

        function applyFilters() {
            const searchTerm = $('#searchInput').val().toLowerCase().trim();
            const selectedStatus = $('.filter-status.active').data('status');
            let visibleCount = 0; // ←←← 在这里定义并初始化

            appointmentCards.each(function() {
                const $card = $(this);
                const status = $card.data('status');
                const merchant = ($card.data('merchant') || '').toLowerCase();
                const pkg = ($card.data('package') || '').toLowerCase();
                const id = ($card.data('appointment-id') || '').toString();

                const statusMatch = (selectedStatus === 'all') || (status === selectedStatus);
                const searchMatch = !searchTerm ||
                    id.includes(searchTerm) ||
                    merchant.includes(searchTerm) ||
                    pkg.includes(searchTerm);

                if (statusMatch && searchMatch) {
                    $card.closest('.col').show();
                    visibleCount++; // ←←← 匹配成功就计数
                } else {
                    $card.closest('.col').hide();
                }
            });

            // 显示或隐藏"暂无结果"提示
            if (visibleCount === 0) {
                $('#noResultsMessage').show();
            } else {
                $('#noResultsMessage').hide();
            }
        }

        // ========== 修改：取消预约逻辑，添加24小时判断 ==========
        $('.cancel-btn').on('click', function() {
            var appointmentId = $(this).data('appointment-id');
            var appointmentTime = $(this).data('appointment-time');

            // 检查预约时间是否在24小时内
            if (isWithin24Hours(appointmentTime)) {
                // 如果在24小时内，显示提示信息
                Swal.fire({
                    icon: 'warning',
                    title: '无法取消预约',
                    html: '距离预约时间不足24小时，无法在线取消。<br>如有急事，请联系商家协商处理。',
                    confirmButtonText: '知道了',
                    confirmButtonColor: '#FF6B6B'
                });
                return;
            }

            // 如果超过24小时，显示取消模态框
            $('#cancelAppointmentId').val(appointmentId);
            $('#cancelReason').val('');
            var cancelModal = new bootstrap.Modal(document.getElementById('cancelModal'));
            cancelModal.show();
        });

        // 判断时间是否在24小时内的函数
        function isWithin24Hours(appointmentTimeStr) {
            // 将字符串时间转换为Date对象
            // 注意：这里需要根据你的时间格式进行调整
            // 假设时间格式为：yyyy-MM-dd HH:mm:ss
            var appointmentTime = new Date(appointmentTimeStr.replace(/-/g, '/'));
            var currentTime = new Date();

            // 计算时间差（毫秒）
            var timeDiff = appointmentTime.getTime() - currentTime.getTime();

            // 24小时的毫秒数
            var twentyFourHours = 24 * 60 * 60 * 1000;

            // 如果时间差小于24小时且在将来，返回true
            return timeDiff > 0 && timeDiff <= twentyFourHours;
        }

        $('#confirmCancelBtn').on('click', function() {
            var appointmentId = $('#cancelAppointmentId').val();
            var cancelReason = $('#cancelReason').val().trim();

            if (!cancelReason) {
                showToast('请输入取消原因', 'danger');
                return;
            }

            $.ajax({
                url: '${pageContext.request.contextPath}/appointment/cancel',
                type: 'POST',
                contentType: 'application/x-www-form-urlencoded; charset=UTF-8',
                data: {
                    appointmentId: appointmentId,
                    cancelReason: cancelReason
                },
                success: function(response) {
                    if (response.success) {
                        var cancelModal = bootstrap.Modal.getInstance(document.getElementById('cancelModal'));
                        cancelModal.hide();
                        showToast(response.message, 'success');
                        setTimeout(function() {
                            location.reload();
                        }, 1500);
                    } else {
                        showToast(response.message, 'danger');
                    }
                },
                error: function(xhr) {
                    showToast('系统错误: ' + xhr.responseText, 'danger');
                }
            });
        });

        $(document).on('click', '.view-qr-btn', function() {
            var qrUrl = $(this).data('qr-url');
            currentQrUrl = qrUrl;
            $('#qrCodeLargeImage').attr('src', qrUrl);
            var qrModal = new bootstrap.Modal(document.getElementById('qrCodeModal'));
            qrModal.show();
        });

        $(document).on('click', '.download-qr-btn', function() {
            var qrUrl = $(this).data('qr-url');
            var appointmentId = $(this).data('appointment-id');
            downloadQRCode(qrUrl, appointmentId);
        });

        $('#downloadLargeQrBtn').on('click', function() {
            if (currentQrUrl) {
                var appointmentId = extractAppointmentIdFromUrl(currentQrUrl);
                downloadQRCode(currentQrUrl, appointmentId);
            }
        });

        function showToast(message, type) {
            var toastContainer = $('.toast-container');
            var toastId = 'toast-' + Date.now();

            var toastHtml = `
                <div id="${toastId}" class="toast align-items-center text-white bg-${type} border-0" role="alert" aria-live="assertive" aria-atomic="true">
                    <div class="d-flex">
                        <div class="toast-body">
                            ${message}
                        </div>
                        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                    </div>
                </div>
            `;

            toastContainer.append(toastHtml);

            var toastElement = document.getElementById(toastId);
            if (toastElement) {
                var toast = new bootstrap.Toast(toastElement);
                toast.show();
                setTimeout(function() {
                    $('#' + toastId).remove();
                }, 5000);
            }
        }

        function downloadQRCode(qrUrl, appointmentId) {
            var link = document.createElement('a');
            link.href = qrUrl;
            link.download = '预约二维码_' + appointmentId + '.svg';
            document.body.appendChild(link);
            link.click();
            document.body.removeChild(link);
            showToast('二维码下载成功', 'success');
        }

        function extractAppointmentIdFromUrl(url) {
            var match = url.match(/qr_code_(\d+)_/);
            return match && match[1] ? match[1] : 'unknown';
        }
    });
</script>
</body>
</html>