<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>在线选片详情 </title>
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
            user-select: none;
            -webkit-user-select: none;
            -moz-user-select: none;
            -ms-user-select: none;
            overflow-x: hidden;
        }

        .nav-link {
            color: white !important;
            font-weight: 500;
            margin: 0 8px;
            transition: all 0.3s;
        }

        .nav-link:hover {
            color: white !important;
            transform: translateY(-2px);
        }

        /* 预约选项卡 */
        .appointment-tab .nav-link {
            border-radius: 8px 8px 0 0;
            margin-right: 5px;
            background-color: #ccf2fa;
        }

        .appointment-tab .nav-link.active {
            background-color: #38e1ff;
            border-bottom-color: #a9fffc;
        }

        .step.active .step-number {
            background-color: var(--primary-color);
            color: white;
        }

        .step.completed .step-number {
            background-color: var(--secondary-color);
            color: white;
        }

        .step-title {
            font-weight: 500;
            color: #6c757d;
        }

        .step.active .step-title {
            color: var(--dark-color);
            font-weight: 600;
        }

        .step.completed .step-title {
            color: var(--secondary-color);
        }
        /* 内容区域 */
        .photo-container {
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            padding: 20px;
            margin-bottom: 30px;
        }

        .section-title {
            color: var(--dark-color);
            margin-bottom: 20px;
            font-weight: 600;
            position: relative;
            padding-bottom: 10px;
        }

        .section-title::after {
            content: '';
            position: absolute;
            left: 0;
            bottom: 0;
            width: 50px;
            height: 3px;
            background: linear-gradient(to right, var(--primary-color), var(--secondary-color));
            border-radius: 3px;
        }

        /* 图片缩略图 - 安全模式 */
        .photo-thumbnail {
            position: relative;
            height: 200px;
            margin-bottom: 15px;
            border-radius: 10px;
            overflow: hidden;
            transition: all 0.3s;
            cursor: pointer;
            background-color: #f0f0f0;
            /* 防止截图 */
            background-image: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="100" height="100" opacity="0.05"><text x="10" y="50" font-family="Arial" font-size="14" fill="%23000">版权保护</text></svg>');
        }

        .photo-thumbnail:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }

        .photo-thumbnail img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            pointer-events: none;
            -webkit-user-drag: none;
            /* 防止截图 */
            filter: contrast(1.1) brightness(1.05);
            -webkit-filter: contrast(1.1) brightness(1.05);
        }

        .form-check-input {
            appearance: none;
            -webkit-appearance: none;
            width: 20px;
            height: 20px;
            border: 2px solid #ccc;
            border-radius: 4px;
            background-color: white;
            cursor: pointer;
            position: absolute;
            top: 10px;
            right: 10px;
            z-index: 10;
            margin: 0;
            padding: 0;
            background-clip: content-box;
            transition: background-color 0.2s, border-color 0.2s;
        }

        .form-check-input:checked {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }

        .form-check-input:checked::after {
            color: white;
            font-weight: bold;
            position: absolute;
            left: 50%;
            top: 50%;
            transform: translate(-50%, -50%);
            pointer-events: none;
            font-size: 14px;
            line-height: 1;
        }

        .photo-thumbnail .badge {
            position: absolute;
            bottom: 10px;
            left: 10px;
            font-size: 0.8rem;
        }

        /* 已选照片展示区 */
        .selected-photos-container {
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            padding: 30px;
            text-align: center;
        }

        .selected-photos-container h3 {
            color: var(--dark-color);
            margin-bottom: 20px;
        }

        .selected-photos-container .alert {
            font-size: 1.1rem;
            margin-bottom: 20px;
        }

        .selected-photos-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 20px;
        }

        .selected-photo-item {
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            position: relative;
        }

        .selected-photo-item img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .photo-type-badge {
            position: absolute;
            top: 10px;
            left: 10px;
            background-color: rgba(0,0,0,0.6);
            color: white;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.8rem;
        }

        /* 布局 */
        .main-layout {
            max-width: 1200px;
            margin: 0 auto;
        }

        /* 提交按钮 */
        .button-container {
            text-align: center;
            margin-top: 30px;
        }

        .btn-next {
            min-width: 150px;
            padding: 10px 20px;
        }

        /* 防止图片拖拽 */
        img {
            pointer-events: none;
        }

        * {
            -webkit-user-drag: none;
            -khtml-user-drag: none;
            -moz-user-drag: none;
            -o-user-drag: none;
            user-drag: none;
        }

        /* 提示框样式 */
        #global-toast {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            z-index: 1060;
            min-width: 300px;
            box-shadow: 0 0.5rem 1rem rgba(0,0,0,0.15);
            border-radius: 12px;
        }

        #global-toast .toast-body {
            color: #000 !important;
            font-weight: bold;
            text-align: center;
        }

        .toast-success .toast-body,
        .toast-warning .toast-body,
        .toast-danger .toast-body,
        .toast-info .toast-body {
            color: #000 !important;
        }

        #global-toast .toast-header {
            color: #000 !important;
        }
        .toast-success {
            background-color: #28a745 !important;
            border: 2px solid #218838;
        }

        .toast-warning {
            background-color: #ffc107 !important;
            border: 2px solid #e0a800;
            color: #212529 !important;
        }

        .toast-warning .btn-close {
            filter: invert(1);
        }

        .selected-photos-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 10px;
        }

        .selected-photo-item {
            position: relative;
            border-radius: 8px;
            overflow: hidden;
            width: 150px;
            height: 150px;
        }

        .selected-photo-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .photo-type-badge {
            position: absolute;
            top: 8px;
            right: 8px;
            padding: 4px 8px;
            font-size: 0.75rem;
            font-weight: bold;
            color: white;
            border-radius: 4px;
        }

        /* 返回按钮样式 */
        .back-button {
            margin-bottom: 20px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            border-radius: 8px;
            background-color: #f8f9fa;
            border: 1px solid #dee2e6;
            transition: all 0.3s;
            text-decoration: none;
            color: #495057;
        }

        .back-button:hover {
            background-color: #e9ecef;
            color: #212529;
            text-decoration: none;
        }

        .no-photos {
            text-align: center;
            padding: 40px 20px;
            color: #6c757d;
        }

        .no-photos i {
            font-size: 3rem;
            margin-bottom: 15px;
            color: #adb5bd;
        }

        /* 安全模式样式 */
        .security-notice {
            background-color: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 20px;
            text-align: center;
            color: #856404;
        }

        .security-notice i {
            color: #f39c12;
            margin-right: 8px;
        }

        /* 图片放大模态框 - 安全模式 */
        .image-modal-security {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.95);
            z-index: 9999;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            backdrop-filter: blur(5px);
        }

        .image-modal-security img {
            max-width: 90%;
            max-height: 80%;
            object-fit: contain;
            border-radius: 8px;
            /* 防止截图 */
            box-shadow: 0 0 50px rgba(255, 255, 255, 0.1);
            filter: contrast(1.1) brightness(1.05);
            -webkit-filter: contrast(1.1) brightness(1.05);
            position: relative;
        }

        .image-modal-security::before {
            content: "版权保护 - 禁止下载和截图";
            position: absolute;
            top: 20px;
            left: 0;
            width: 100%;
            text-align: center;
            color: rgba(255, 255, 255, 0.7);
            font-size: 16px;
            font-weight: bold;
            z-index: 10000;
        }

        .image-modal-security::after {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: repeating-linear-gradient(
                    0deg,
                    transparent,
                    transparent 2px,
                    rgba(255, 255, 255, 0.03) 2px,
                    rgba(255, 255, 255, 0.03) 4px
            );
            pointer-events: none;
            z-index: 10001;
        }
        /* 图片容器 - 用于承载平铺水印 */
        .modal-image-wrapper {
            position: relative;
            display: inline-block;
            max-width: 90%;
            max-height: 80%;
        }

        /* 平铺水印背景 */
        .modal-image-wrapper::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='200' height='200'><text x='50%' y='50%' fill='rgba(255,255,255,0.15)' font-size='24' font-family='Arial' text-anchor='middle' transform='rotate(30 100 100)'>浮光艺约</text></svg>");
            background-repeat: repeat;
            pointer-events: none;
            z-index: 10003;
        }

        .modal-image-wrapper img {
            display: block;
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
            border-radius: 8px;
            filter: contrast(1.1) brightness(1.05);
            -webkit-filter: contrast(1.1) brightness(1.05);
            z-index: 1;
            position: relative;
        }
        .modal-close-btn {
            position: absolute;
            top: 20px;
            right: 20px;
            background: rgba(0, 0, 0, 0.5);
            color: white;
            border: none;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            font-size: 20px;
            cursor: pointer;
            z-index: 10002;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* 防止打印 */
        @media print {
            body * {
                visibility: hidden;
            }
            .no-print {
                display: none !important;
            }
        }

        /* 安全防护层 */
        .security-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.95);
            z-index: 99999;
            display: none;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            color: white;
            font-size: 24px;
            text-align: center;
            cursor: pointer;
        }

        .security-overlay i {
            font-size: 64px;
            margin-bottom: 20px;
            color: #ff6b6b;
        }

        .security-overlay p {
            margin-bottom: 10px;
        }

        .security-overlay .small {
            font-size: 16px;
            margin-top: 20px;
        }

        .security-overlay .click-hint {
            font-size: 18px;
            margin-top: 30px;
            padding: 10px 20px;
            background-color: rgba(255, 255, 255, 0.2);
            border-radius: 8px;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { opacity: 0.7; }
            50% { opacity: 1; }
            100% { opacity: 0.7; }
        }

        /* 全选/取消按钮样式 */
        .selection-controls {
            display: flex;
            gap: 10px;
        }

        .selection-controls .btn {
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s;
            font-size: 0.875rem;
            padding: 6px 12px;
        }

        .selection-controls .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        #selectAllBtn:hover {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            color: white;
        }

        #deselectAllBtn:hover {
            background-color: var(--secondary-color);
            border-color: var(--secondary-color);
            color: white;
        }
        /* 选片结果卡片样式 */
        .selection-summary-card {
            background-color: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            height: 100%;
        }

        .selection-summary-card h3 {
            color: var(--dark-color);
            margin-bottom: 20px;
            font-weight: 600;
            text-align: center;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }

        .summary-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px dashed #eee;
        }

        .summary-item.total {
            border-bottom: none;
            border-top: 2px solid #eee;
            margin-top: 10px;
            padding-top: 15px;
            font-weight: 600;
            font-size: 1.1rem;
        }

        .summary-item .label {
            color: #6c757d;
        }

        .summary-item .value {
            color: var(--dark-color);
            font-weight: 500;
        }

        .summary-item.total .value {
            color: var(--primary-color);
            font-weight: 700;
        }

        /* 照片展示区域 */
        .photos-display-area {
            background-color: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            height: 100%;
        }

        .section-subtitle {
            color: var(--dark-color);
            font-weight: 600;
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 2px solid var(--secondary-color);
        }

        /* 优化照片网格布局 */
        .selected-photos-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
            gap: 15px;
            margin-top: 10px;
        }

        .selected-photo-item {
            position: relative;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            aspect-ratio: 1/1;
        }

        .selected-photo-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.15);
        }

        .selected-photo-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .photo-type-badge {
            position: absolute;
            top: 8px;
            right: 8px;
            padding: 4px 10px;
            font-size: 0.75rem;
            font-weight: bold;
            color: white;
            border-radius: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }

        /* 响应式调整 */
        @media (max-width: 992px) {
            .selected-photos-grid {
                grid-template-columns: repeat(auto-fill, minmax(140px, 1fr));
            }
        }

        @media (max-width: 768px) {
            .selected-photos-grid {
                grid-template-columns: repeat(auto-fill, minmax(120px, 1fr));
                gap: 12px;
            }

            .photos-display-area {
                padding: 20px;
            }

            .selection-summary-card {
                padding: 15px;
            }
        }
        .selection-summary-sticky {
            position: sticky;
            top: 10px;
            background: white;
            padding: 10px 15px;
            border-radius: 8px;
            z-index: 1000;
            margin-bottom: 15px;
            border: 1px solid #e9ecef;
        }

    </style>
</head>
<body>

<!-- 安全提示 -->
<div class="security-notice">
    <i class="fas fa-shield-alt"></i>
    <strong>安全模式已启用：</strong> 为防止盗图，本页面已启用版权保护技术，禁止截图和下载
</div>

<!-- 安全防护层 -->
<div id="securityOverlay" class="security-overlay">
    <i class="fas fa-ban"></i>
    <p>检测到不安全操作</p>
    <p>为了保护版权，已阻止此操作</p>
    <p class="small">检测到您切换了窗口或使用了快捷键</p>
    <div class="click-hint">点击此处继续浏览</div>
</div>

<!-- 主内容 -->
<div class="container py-5 main-layout">
    <!-- 返回按钮 -->
<%--    <a href="javascript:history.back();" class="back-button">--%>
<%--        <i class="fas fa-arrow-left"></i> 返回--%>
<%--    </a>--%>
    <a href="${pageContext.request.contextPath}/photos/SelectPhotos" class="back-button">
    <i class="fas fa-arrow-left"></i> 返回
</a>

    <!-- 内容区 -->
    <div class="tab-content" id="appointmentContent">
        <c:set var="appointment" value="${appointments}" />
        <c:set var="pkg" value="${packages}" />

        <c:if test="${pkg != null}">
        <div class="appointment-info mb-4"
             data-appointment-id="${appointment.appointmentId_zjp}"
             data-original-limit="${pkg.originalcount_zjp}"
             data-retouched-limit="${pkg.retouched_zjp}"
             data-extra-original-price="${pkg.extraOriginal_zjp}"
             data-extra-retouched-price="${pkg.extraRetouched_zjp}">
            <h3 class="section-title">预约信息</h3>
            <!-- 预约信息 -->
            <div class="row">
                <div class="col-md-6">
                    <p><strong>套餐名称：</strong>${pkg.packageName_zjp}</p>
                    <p><strong>拍摄时长：</strong>${pkg.shootingDuration_zjp}分钟</p>
                    <p><strong>适用人数：</strong>${pkg.personCount_zjp}人</p>
                    <p><strong>应选原片数：</strong>${pkg.originalcount_zjp}张</p>
                    <p><strong>超额原片费用：</strong>${pkg.extraOriginal_zjp}元/张</p>
                    <p><strong>包含内容：</strong>${pkg.containsContent_zjp}</p>
                </div>
                <div class="col-md-6">
                    <p><strong>预约时间：</strong>${appointment.appointmentTime_zjp}</p>
                    <p><strong>拍摄地点：</strong>${appointment.address_zjp}</p>
                    <p><strong>总金额：</strong>¥${appointment.totalAmount_zjp}</p>
                    <p><strong>应选精修数：</strong>${pkg.retouched_zjp}张</p>
                    <p><strong>超额精修费用：</strong>${pkg.extraRetouched_zjp}元/张</p>
                </div>
            </div>
        </div>

        <!-- 选片或已选结果展示 -->
        <div id="selection-area-${appointment.appointmentId_zjp}">
            <!-- 默认显示选片界面 -->
            <c:set var="selectionResult" value="${selectionResults}" />

            <c:choose>
                <c:when test="${not empty selectionResult}">
                    <!-- 已提交选片，分开展示原片与精修 -->
                    <div class="selected-photos-container">
                        <div class="row">
                            <!-- 左侧：选片结果信息 -->
                            <div class="col-lg-4 mb-4">
                                <div class="selection-summary-card">
                                    <h3><i class="fas fa-check-circle text-success me-2"></i>选片成功！</h3>
                                    <div class="alert alert-success">
                                        <div class="summary-item">
                                            <span class="label">已选原片：</span>
                                            <span class="value">${fn:length(fn:split(selectionResult.originalPhotos_zjp, ','))} 张</span>
                                        </div>
                                        <div class="summary-item">
                                            <span class="label">已选精修：</span>
                                            <span class="value">${fn:length(fn:split(selectionResult.retouchedPhotos_zjp, ','))} 张</span>
                                        </div>
                                        <div class="summary-item">
                                            <span class="label">额外费用：</span>
                                            <span class="value">¥${selectionResult.extraFee_zjp}</span>
                                        </div>
                                        <div class="summary-item total">
                                            <span class="label">实际应付金额：</span>
                                            <span class="value">¥${appointment.totalAmount_zjp + selectionResult.extraFee_zjp}</span>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- 右侧：照片展示区 -->
                            <div class="col-lg-8">
                                <div class="photos-display-area">
                                    <!-- 原片展示 -->
                                    <div class="photo-section mb-4">
                                        <div class="d-flex justify-content-between align-items-center mb-3">
                                            <h5 class="section-subtitle">已选原片（共 ${fn:length(fn:split(selectionResult.originalPhotos_zjp, ','))} 张）</h5>
                                            <div>
                                                <c:if test="${appointment.paymentStatus_zjp == '已支付'}">
                                                    <form action="${pageContext.request.contextPath}/photos/downloadOriginalPhotos" method="post" style="display:inline;">
                                                        <input type="hidden" name="appointmentId" value="${appointment.appointmentId_zjp}">
                                                        <input type="hidden" name="userId" value="${appointment.userId_zjp}">
                                                        <button type="submit" class="btn btn-success btn-sm">
                                                            <i class="fas fa-download me-1"></i>下载原片压缩包
                                                        </button>
                                                    </form>
                                                </c:if>
                                                <c:if test="${appointment.paymentStatus_zjp != '已支付'}">
                                                    <button type="button" class="btn btn-danger btn-sm" id="goToPayBtn"
                                                            data-appointment-id="${appointment.appointmentId_zjp}"
                                                            data-user-id="${appointment.userId_zjp}">
                                                        <i class="fas fa-wallet me-1"></i>去支付
                                                    </button>
                                                </c:if>
                                            </div>
                                        </div>
                                        <div class="selected-photos-grid">
                                            <c:forTokens items="${selectionResult.originalPhotos_zjp}" delims="," var="photoUrl">
                                                <c:if test="${not empty photoUrl}">
                                                    <div class="selected-photo-item" data-image-url="${pageContext.request.contextPath}/${photoUrl}">
                                                        <img src="${pageContext.request.contextPath}/${photoUrl}" alt="原片">
                                                        <div class="photo-type-badge bg-primary">原片</div>
                                                    </div>
                                                </c:if>
                                            </c:forTokens>
                                        </div>
                                    </div>

                                    <!-- 精修照片展示 -->
                                    <c:set var="retouchedList" value="${selectionResult.retouchedPhotos_zjp}" />
                                    <c:if test="${not empty retouchedList}">
                                        <div class="photo-section">
                                            <h5 class="section-subtitle">精修照片（共 ${fn:length(fn:split(retouchedList, ','))} 张）</h5>
                                            <div class="selected-photos-grid">
                                                <c:forTokens items="${retouchedList}" delims="," var="retouchedUrl">
                                                    <c:if test="${not empty retouchedUrl}">
                                                        <div class="selected-photo-item" data-image-url="${pageContext.request.contextPath}/${retouchedUrl}">
                                                            <img src="${pageContext.request.contextPath}/${retouchedUrl}" alt="精修照片">
                                                            <div class="photo-type-badge bg-warning text-dark">精修</div>
                                                        </div>
                                                    </c:if>
                                                </c:forTokens>
                                            </div>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <!-- 未提交，显示选片界面 -->
                    <div class="photo-container" data-appointment-id="${appointment.appointmentId_zjp}">
                        <h3 class="section-title">照片选择</h3>
                        <!-- 实时选片统计悬浮框 -->
                        <div id="selection-summary-sticky" class="selection-summary-sticky shadow-sm">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <span class="badge bg-primary me-2">原片：<span id="selected-original-count">0</span> / ${pkg.originalcount_zjp}</span>
                                    <span class="badge bg-warning text-dark me-2">精修：<span id="selected-retouch-count">0</span> / ${pkg.retouched_zjp}</span>
                                    <!-- 添加额外费用显示 -->
                                    <span class="badge bg-danger me-2" id="extra-fee-badge">额外费用：¥<span id="selected-extra-fee">0</span></span>
                                </div>
                                <div>
                                    <strong>应付金额：<span id="real-total-amount">¥${appointment.totalAmount_zjp}</span></strong>
                                </div>
                            </div>
                        </div>
                        <!-- 添加全选/取消按钮 -->
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <p class="text-muted mb-0">请选择至少 ${pkg.originalcount_zjp} 张原片和 ${pkg.retouched_zjp} 张精修</p>
                            <div class="selection-controls">
                                <button type="button" class="btn btn-outline-primary btn-sm" id="selectAllBtn">
                                    <i class="fas fa-check-double me-1"></i>一键全选原片
                                </button>
                                <button type="button" class="btn btn-outline-secondary btn-sm" id="deselectAllBtn">
                                    <i class="fas fa-times me-1"></i>全部取消原片
                                </button>
                            </div>
                        </div>

                        <c:set var="hasPhotos" value="false" />
                        <c:if test="${not empty originalPhotos}">
                            <c:set var="hasPhotos" value="true" />
                        </c:if>

                        <c:if test="${not hasPhotos}">
                            <div class="no-photos">
                                <i class="far fa-images"></i>
                                <h4>暂无原片</h4>
                                <p>摄影师尚未上传照片，请耐心等待</p>
                            </div>
                        </c:if>

                        <div class="row photo-grid">
                            <c:if test="${not empty originalPhotos}">
                                <c:forTokens items="${originalPhotos.fileUrl_zjp}" delims="," var="photoUrl" varStatus="imgStatus">
                                    <c:if test="${not empty photoUrl}">
                                        <div class="col-md-4 col-sm-6 col-lg-3 mb-4">
                                            <div class="photo-thumbnail" data-photo-id="${originalPhotos.photoId_zjp}-${imgStatus.index}" data-image-url="${pageContext.request.contextPath}/${photoUrl}">
                                                <img src="${pageContext.request.contextPath}/${photoUrl}" alt="原片">
                                                <input type="checkbox" class="form-check-input original-check"
                                                       data-photo-url="${photoUrl}"
                                                       data-appointment-id="${appointment.appointmentId_zjp}">
                                                <input type="checkbox" class="form-check-input retouch-check"
                                                       data-photo-url="${photoUrl}"
                                                       data-appointment-id="${appointment.appointmentId_zjp}"
                                                       style="display:none;top:40px;">
                                                <span class="badge bg-secondary">${imgStatus.index + 1}</span>
                                            </div>
                                        </div>
                                    </c:if>
                                </c:forTokens>
                            </c:if>
                        </div>
                    </div>

                    <!-- 提交按钮 -->
                    <div class="button-container">
                        <button type="button"
                                class="btn btn-primary btn-next"
                                data-merchant-id="${appointment.merchantId_zjp}"
                                data-appointment-id="${appointment.appointmentId_zjp}">
                            提交选片
                        </button>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    </c:if>
</div>
</div>

<!-- 图片放大模态框 - 安全模式 -->
<div id="imageModalSecurity" class="image-modal-security" style="display: none;">
    <button class="modal-close-btn" id="closeImageModal">
        <i class="fas fa-times"></i>
    </button>
    <div class="modal-image-wrapper">
        <img id="modalImage" src="" alt="放大图片">
    </div>
</div>

<!-- 修图要求模态框 -->
<div class="modal fade" id="retouchRequirementsModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">修图要求</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">请详细描述您的修图要求</label>
                    <textarea id="retouchRequirements" class="form-control" rows="5"
                              placeholder="例如：调整光线、去除背景人物、肤色调整等..."></textarea>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary" id="confirmRequirements">确定</button>
            </div>
        </div>
    </div>
</div>

<!-- 成功提示模态框 -->
<div class="modal fade" id="successModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-body text-center p-5">
                <div class="mb-4">
                    <i class="fas fa-check-circle text-success" style="font-size: 5rem;"></i>
                </div>
                <h4 class="mb-3">选片成功！</h4>
                <p>您的照片选择已提交，我们将尽快为您处理。</p>
                <button type="button" class="btn btn-primary" data-bs-dismiss="modal" onclick="location.reload()">确定</button>
            </div>
        </div>
    </div>
</div>

<!-- 支付确认模态框 -->
<div class="modal fade" id="payConfirmModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-wallet me-2"></i>支付确认</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="text-center mb-4">
                    <i class="fas fa-credit-card text-primary" style="font-size: 3rem;"></i>
                </div>
                <h5 class="text-center mb-4">确认使用积分支付？</h5>
                <div class="payment-details p-3" style="background-color: #f8f9fa; border-radius: 8px;">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="text-muted">基础费用：</span>
                        <span class="fw-bold" id="payBaseAmount">¥0.00</span>
                    </div>
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="text-muted">额外费用：</span>
                        <span class="fw-bold" id="payExtraFee">¥0.00</span>
                    </div>
                    <hr>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="fw-bold" style="font-size: 1.1rem;">实际应付金额：</span>
                        <span class="fw-bold text-danger" style="font-size: 1.3rem;" id="payTotalAmount">¥0.00</span>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary" id="confirmPayBtn">
                    <i class="fas fa-check me-1"></i>确认支付
                </button>
            </div>
        </div>
    </div>
</div>

<!-- 提示框 -->
<div id="global-toast" class="toast align-items-center text-white border-0" role="alert" data-bs-autohide="true" data-bs-delay="3000">
    <div class="d-flex">
        <div class="toast-body text-center fw-bold" id="toast-body"></div>
        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    const selectionData = {};
    let screenshotDetectionActive = true;
    // 全局状态：是否因离开页面而触发覆盖层
    let isOverlayActiveDueToBlur = false;
    // 安全防护初始化
    function initSecurity() {
        // 禁用右键菜单
        document.addEventListener('contextmenu', function(e) {
            e.preventDefault();
            showSecurityOverlay('为了保护版权，右键菜单已被禁用');
            return false;
        });

        // 禁用拖拽
        document.addEventListener('dragstart', function(e) {
            if (e.target.tagName === 'IMG') {
                e.preventDefault();
                showSecurityOverlay('为了保护版权，图片拖拽已被禁用');
                return false;
            }
        });

        // 禁用选择文本
        document.addEventListener('selectstart', function(e) {
            if (e.target.tagName === 'IMG') {
                e.preventDefault();
                return false;
            }
        });

        // 禁用F12开发者工具
        document.addEventListener('keydown', function(e) {
            if (e.key === 'F12' ||
                (e.ctrlKey && e.shiftKey && e.key === 'I') ||
                (e.ctrlKey && e.shiftKey && e.key === 'C') ||
                (e.ctrlKey && e.key === 'u')) {
                e.preventDefault();
                showSecurityOverlay('为了保护版权，开发者工具已被禁用');
                return false;
            }
        });

        // 检测窗口失去焦点（用户切换软件）
        window.addEventListener('blur', function() {
            if (screenshotDetectionActive && !isOverlayActiveDueToBlur) {
                isOverlayActiveDueToBlur = true;
                showSecurityOverlay('检测到您切换了窗口，请注意版权保护');
            }
        });

        // 防止打印
        window.addEventListener('beforeprint', function(e) {
            e.preventDefault();
            showSecurityOverlay('为了保护版权，打印功能已被禁用');
        });
        // === 新增：检测 Ctrl + Alt 组合键 ===
        let ctrlPressed = false;
        let altPressed = false;

        document.addEventListener('keydown', function(e) {
            if (e.ctrlKey) ctrlPressed = true;
            if (e.altKey) altPressed = true;

            // 检测 Ctrl + Alt 同时按下（无论顺序）
            if (ctrlPressed && altPressed) {
                e.preventDefault();
                showSecurityOverlay('截图快捷键已被禁用，请勿截图');
                return false;
            }

            // 检测截图快捷键（Windows / Mac）
            if (
                e.key === 'PrintScreen' ||
                (e.ctrlKey && e.key === 's') ||
                (e.altKey && e.key === 'PrintScreen') ||
                (e.metaKey && e.shiftKey && ['3', '4', '5'].includes(e.key))
            ) {
                e.preventDefault();
                showSecurityOverlay('截图快捷键已被禁用，请勿截图');
                return false;
            }
        });

        document.addEventListener('keyup', function(e) {
            if (e.key === 'Control') ctrlPressed = false;
            if (e.key === 'Alt') altPressed = false;
        });

        // === 新增：检测窗口失去焦点（可能正在截图）===
        window.addEventListener('blur', function() {
            if (screenshotDetectionActive && document.hidden) {
                setTimeout(() => {
                    if (document.hidden) {
                        showSecurityOverlay('检测到可能正在截图，请注意版权保护');
                    }
                }, 300);
            }
        });

        // 检测全屏截图
        detectScreenshotTools();

        // 检测截图快捷键
        detectScreenshotShortcuts();

        // 检测外部截图软件
        detectExternalScreenshot();

        // 为安全覆盖层添加点击关闭事件
        $('#securityOverlay').on('click', function() {
            hideSecurityOverlay();
        });
    }

    // 检测截图工具
    function detectScreenshotTools() {
        // 检测常见截图工具窗口
        const screenshotWindowNames = [
            '截图', 'Screenshot', 'Snip', 'Snagit', 'Lightshot',
            'Greenshot', 'PicPick', 'FastStone', 'ShareX'
        ];

        // 定期检查窗口标题
        setInterval(() => {
            if (document.hidden) {
                showSecurityOverlay('检测到可能正在截图，请注意版权保护');
            }
        }, 1000);
    }

    // 检测截图快捷键
    function detectScreenshotShortcuts() {
        document.addEventListener('keydown', function(e) {
            // 检测Windows截图快捷键
            if (e.key === 'PrintScreen' ||
                (e.ctrlKey && e.key === 's') ||
                (e.altKey && e.key === 'PrintScreen')) {
                e.preventDefault();
                showSecurityOverlay('截图快捷键已被禁用，请勿截图');
                return false;
            }

            // 检测Mac截图快捷键
            if ((e.metaKey && e.shiftKey && (e.key === '3' || e.key === '4' || e.key === '5'))) {
                e.preventDefault();
                showSecurityOverlay('截图快捷键已被禁用，请勿截图');
                return false;
            }
        });
    }

    // 检测外部截图软件
    function detectExternalScreenshot() {
        // 检测窗口大小变化（可能表示截图工具激活）
        let lastWidth = window.innerWidth;
        let lastHeight = window.innerHeight;

        window.addEventListener('resize', function() {
            const newWidth = window.innerWidth;
            const newHeight = window.innerHeight;

            // 如果窗口大小突然变小，可能是截图工具激活
            if ((lastWidth - newWidth > 100) || (lastHeight - newHeight > 100)) {
                showSecurityOverlay('检测到截图工具活动，请注意版权保护');
            }

            lastWidth = newWidth;
            lastHeight = newHeight;
        });

        // 检测鼠标离开窗口（可能表示切换到截图工具）
        document.addEventListener('mouseleave', function(e) {
            if (e.clientY < 0) {
                showSecurityOverlay('检测到可能正在使用截图工具');
            }
        });
    }

    // 显示安全防护层
    function showSecurityOverlay(message) {
        // 禁用 body 内容交互
        document.body.style.pointerEvents = 'none';
        document.body.style.userSelect = 'none';

        if (message) {
            $('#securityOverlay p').first().text(message);
        }

        // 显示覆盖层，并确保它自己可以点击
        const overlay = document.getElementById('securityOverlay');
        overlay.style.display = 'flex';
        overlay.style.pointerEvents = 'auto'; // 👈 关键：允许覆盖层接收点击

        screenshotDetectionActive = false;
    }

    // 隐藏安全防护层
    function hideSecurityOverlay() {
        $('#securityOverlay').hide();
        screenshotDetectionActive = true;
        document.body.style.pointerEvents = '';   // 恢复
        document.body.style.userSelect = '';
        isOverlayActiveDueToBlur = false;
    }

    // 图片点击放大功能
    function initImageModal() {
        // 为所有图片容器添加点击事件
        $('.photo-thumbnail, .selected-photo-item').on('click', function(e) {
            // 防止在复选框上点击时触发
            if ($(e.target).is('input') || $(e.target).hasClass('form-check-input')) {
                return;
            }

            const imageUrl = $(this).data('image-url');
            if (imageUrl) {
                showImageModal(imageUrl);
            }
        });

        // 关闭模态框
        $('#closeImageModal').on('click', function() {
            $('#imageModalSecurity').hide();
        });

        // 点击模态框背景关闭
        $('#imageModalSecurity').on('click', function(e) {
            if (e.target === this) {
                $(this).hide();
            }
        });

        // ESC键关闭
        $(document).on('keydown', function(e) {
            if (e.key === 'Escape') {
                $('#imageModalSecurity').hide();
            }
        });
    }

    // 显示图片模态框
    function showImageModal(imageUrl) {
        $('#modalImage').attr('src', imageUrl);
        $('#imageModalSecurity').show();

        // 防止通过开发者工具获取图片URL
        setTimeout(function() {
            $('#modalImage').attr('src', imageUrl + '?t=' + new Date().getTime());
        }, 100);
    }

    function initSelectionData() {
        $('.appointment-info.mb-4[data-appointment-id]').each(function () {
            const $appointmentDiv = $(this);
            const appointmentId = $appointmentDiv.data('appointment-id');

            if (!selectionData[appointmentId]) {
                selectionData[appointmentId] = {
                    originalSelected: [],
                    retouchedSelected: [],
                    originalLimit: parseInt($appointmentDiv.data('original-limit')) || 0,
                    retouchedLimit: parseInt($appointmentDiv.data('retouched-limit')) || 0,
                    extraOriginalPrice: parseFloat($appointmentDiv.data('extra-original-price')) || 0,
                    extraRetouchedPrice: parseFloat($appointmentDiv.data('extra-retouched-price')) || 0
                };
            }
        });
    }

    $(document).on('change', '.original-check', function () {
        const $this = $(this);
        const photoUrl = $this.data('photo-url');
        const appointmentId = $this.data('appointment-id');
        const $retouchCheck = $this.siblings('.retouch-check');
        const data = selectionData[appointmentId];

        if (this.checked) {
            $retouchCheck.show();
            if (!data.originalSelected.includes(photoUrl)) {
                data.originalSelected.push(photoUrl);
            }
        } else {
            $retouchCheck.prop('checked', false).hide();
            const idx = data.originalSelected.indexOf(photoUrl);
            if (idx > -1) data.originalSelected.splice(idx, 1);
            const rIdx = data.retouchedSelected.indexOf(photoUrl);
            if (rIdx > -1) data.retouchedSelected.splice(rIdx, 1);
        }
    });

    $(document).on('change', '.retouch-check', function () {
        const photoUrl = $(this).data('photo-url');
        const appointmentId = $(this).data('appointment-id');
        const data = selectionData[appointmentId];

        if (this.checked) {
            if (!data.retouchedSelected.includes(photoUrl)) {
                data.retouchedSelected.push(photoUrl);
            }
        } else {
            const idx = data.retouchedSelected.indexOf(photoUrl);
            if (idx > -1) data.retouchedSelected.splice(idx, 1);
        }
    });

    function submitSelection(appointmentId, merchantId) {
        const userId = "${u.userId_zjp}";
        const data = selectionData[appointmentId];

        if (!data) {
            showToast('系统错误：找不到预约数据', 'danger');
            return;
        }

        // 直接从selectionData中获取值
        const originalLimit = data.originalLimit;
        const retouchedLimit = data.retouchedLimit;
        const extraOriginalPrice = data.extraOriginalPrice;
        const extraRetouchedPrice = data.extraRetouchedPrice;

        if (data.originalSelected.length < originalLimit) {
            showToast("请至少选择 " + originalLimit + " 张原片", 'warning');
            return;
        }

        if (data.retouchedSelected.length < retouchedLimit) {
            showToast("请至少选择 " + retouchedLimit + " 张精修", 'warning');
            return;
        }
        $('#retouchRequirementsModal').modal('show');

        $('#confirmRequirements').off('click').on('click', function () {
            const requirements = $('#retouchRequirements').val().trim();
            if (!requirements) {
                showToast('请填写修图要求', 'warning');
                return;
            }

            const extraOriginalCount = Math.max(data.originalSelected.length - originalLimit, 0);
            const extraRetouchCount = Math.max(data.retouchedSelected.length - retouchedLimit, 0);
            const extraFee = parseFloat(
                (extraOriginalCount * extraOriginalPrice + extraRetouchCount * extraRetouchedPrice).toFixed(2)
            );

            const requestData = {
                appointmentId: appointmentId,
                userId: userId,
                merchantId: merchantId,
                originalPhotos: data.originalSelected,
                retouchedPhotos: data.retouchedSelected,
                content: requirements,
                extraFee: extraFee
            };

            $.ajax({
                url: '${pageContext.request.contextPath}/photos/saveSelection',
                method: 'POST',
                contentType: 'application/json',
                data: JSON.stringify(requestData),
                success: function (res) {
                    if (res.success) {
                        $('#successModal').modal('show');
                        $('#retouchRequirementsModal').modal('hide');
                        setTimeout(function() {
                            window.location.reload(); // 重新加载页面
                        }, 2000);
                    } else {
                        showToast('保存失败: ' + res.message, 'danger');
                    }
                },
                error: function () {
                    showToast('请求失败，请稍后重试', 'danger');
                }
            });
        });
    }

    function showToast(msg, type = 'info') {
        const $toast = $('#global-toast');
        const $body = $('#toast-body');
        $toast.removeClass('toast-success toast-warning toast-danger toast-info').addClass(`toast-${type}`);
        let icon = '';
        switch(type) {
            case 'success': icon = '<i class="fas fa-check-circle me-2"></i>'; break;
            case 'warning': icon = '<i class="fas fa-exclamation-triangle me-2"></i>'; break;
            case 'danger': icon = '<i class="fas fa-exclamation-circle me-2"></i>'; break;
            default: icon = '<i class="fas fa-info-circle me-2"></i>';
        }
        $body.html(icon + msg);
        const toast = bootstrap.Toast.getOrCreateInstance($toast, { autohide: true, delay: 3000 });
        toast.show();
    }
    $(document).ready(function () {
        initSecurity();
        initSelectionData();
        // 初始化时更新统计
        updateSelectionSummary();

// 绑定复选框变化事件后自动更新（已有 change 事件，只需调用 update）
        $(document).on('change', '.original-check, .retouch-check', function() {
            updateSelectionSummary();
        });

        function updateSelectionSummary() {
            const appointmentId = $('.photo-container').data('appointment-id');
            const data = selectionData[appointmentId];
            if (!data) return;

            const selectedOriginal = data.originalSelected.length;
            const selectedRetouch = data.retouchedSelected.length;

            // 计算超额费用
            const extraOriginal = Math.max(selectedOriginal - data.originalLimit, 0);
            const extraRetouch = Math.max(selectedRetouch - data.retouchedLimit, 0);
            const extraFee = extraOriginal * data.extraOriginalPrice + extraRetouch * data.extraRetouchedPrice;
            const realTotal = parseFloat(${appointment.totalAmount_zjp}) + extraFee;

            // 更新 DOM
            $('#selected-original-count').text(selectedOriginal);
            $('#selected-retouch-count').text(selectedRetouch);
            $('#selected-extra-fee').text(extraFee.toFixed(2)); // 新增：更新额外费用
            $('#real-total-amount').text('¥' + realTotal.toFixed(2));

            // 如果有额外费用，高亮显示
            if (extraFee > 0) {
                $('#extra-fee-badge').addClass('badge-danger').removeClass('badge-secondary');
            } else {
                $('#extra-fee-badge').addClass('badge-secondary').removeClass('badge-danger');
            }
        }
        initImageModal();

        // 一键全选原片功能
        $('#selectAllBtn').on('click', function() {
            const appointmentId = $('.photo-container').data('appointment-id');
            const data = selectionData[appointmentId];

            if (!data) return;

            // 选中所有原片复选框
            $('.original-check').each(function() {
                const $this = $(this);
                const photoUrl = $this.data('photo-url');
                const appointmentId = $this.data('appointment-id');

                if (!$(this).is(':checked')) {
                    $(this).prop('checked', true).trigger('change');
                }
            });

            showToast('已全选所有原片', 'success');
        });

        // 一键取消原片功能
        $('#deselectAllBtn').on('click', function() {
            const appointmentId = $('.photo-container').data('appointment-id');
            const data = selectionData[appointmentId];

            if (!data) return;

            // 重置选择数据
            data.originalSelected = [];
            data.retouchedSelected = [];

            // 取消所有原片复选框，同时隐藏并取消精修复选框
            $('.original-check').prop('checked', false).trigger('change');
            $('.retouch-check').prop('checked', false).hide();

            showToast('已取消所有原片选择', 'info');
        });
        $(document).on('click', '.btn-next', function () {
            const appointmentId = $(this).data('appointment-id');
            const merchantId = $(this).data('merchant-id');
            if (!appointmentId || !merchantId) {
                showToast('系统错误：缺少预约ID或商户ID', 'danger');
                return;
            }
            submitSelection(appointmentId, merchantId);
        });
        // 支付确认模态框关闭时重置按钮状态
        $('#payConfirmModal').on('hidden.bs.modal', function () {
            $('#confirmPayBtn').prop('disabled', false).html('<i class="fas fa-check me-1"></i>确认支付');
        });

        // 去支付按钮点击事件
        $(document).on('click', '#goToPayBtn', function () {
            const appointmentId = $(this).data('appointment-id');
            const userId = $(this).data('user-id');

            // 获取实际应付金额
            const baseAmount = parseFloat('${appointment.totalAmount_zjp}') || 0;
            const extraFee = parseFloat('${selectionResult.extraFee_zjp}') || 0;
            const totalAmount = baseAmount + extraFee;

            // 更新模态框中的金额显示
            $('#payBaseAmount').text('¥' + baseAmount.toFixed(2));
            $('#payExtraFee').text('¥' + extraFee.toFixed(2));
            $('#payTotalAmount').text('¥' + totalAmount.toFixed(2));

            // 存储支付数据到确认按钮的data属性
            $('#confirmPayBtn').data('appointment-id', appointmentId);
            $('#confirmPayBtn').data('user-id', userId);
            $('#confirmPayBtn').data('total-amount', totalAmount);
            $('#confirmPayBtn').data('base-amount', baseAmount);
            $('#confirmPayBtn').data('extra-fee', extraFee);

            // 确保按钮处于可用状态
            $('#confirmPayBtn').prop('disabled', false).html('<i class="fas fa-check me-1"></i>确认支付');

            // 显示支付确认模态框
            const payModal = new bootstrap.Modal(document.getElementById('payConfirmModal'));
            payModal.show();
        });

        // 确认支付按钮点击事件
        $(document).on('click', '#confirmPayBtn', function () {
            const appointmentId = $(this).data('appointment-id');
            const userId = $(this).data('user-id');
            const totalAmount = $(this).data('total-amount');

            // 禁用按钮防止重复提交
            $(this).prop('disabled', true).html('<i class="fas fa-spinner fa-spin me-1"></i>支付中...');

            $.ajax({
                url: '${pageContext.request.contextPath}/user/payCredit',
                method: 'POST',
                contentType: 'application/json',
                data: JSON.stringify({
                    appointmentId: appointmentId,
                    userId: userId,
                    totalAmount: totalAmount
                }),
                success: function (res) {
                    // 关闭支付确认模态框
                    const payModal = bootstrap.Modal.getInstance(document.getElementById('payConfirmModal'));
                    if (payModal) {
                        payModal.hide();
                    }

                    if (res.success) {
                        showToast('支付成功！', 'success');
                        setTimeout(() => {
                            window.location.reload();
                        }, 1500);
                    } else {
                        showToast('支付失败：' + (res.message || '积分不足'), 'danger');
                        // 恢复按钮状态
                        $('#confirmPayBtn').prop('disabled', false).html('<i class="fas fa-check me-1"></i>确认支付');
                    }
                },
                error: function () {
                    // 关闭支付确认模态框
                    const payModal = bootstrap.Modal.getInstance(document.getElementById('payConfirmModal'));
                    if (payModal) {
                        payModal.hide();
                    }
                    showToast('网络错误，请稍后重试', 'danger');
                    // 恢复按钮状态
                    $('#confirmPayBtn').prop('disabled', false).html('<i class="fas fa-check me-1"></i>确认支付');
                }
            });
        });
    });
</script>
</body>
</html>