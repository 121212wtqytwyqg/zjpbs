<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html lang="zh">
<head>
    <meta charset="UTF-8">
    <title>我的积分管理</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome 图标 -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <!-- 自定义样式 -->
    <style>
        :root {
            --pink: #FF6B9D;
            --orange: #FF9A3D;
            --yellow: #FFD93D;
            --green: #6BCF7F;
            --blue: #4D96FF;
            --purple: #9D4DFF;
            --cyan: #3DD1FF;
            --light: #FFF9F0;
            --dark: #2D3047;
            --gradient-primary: linear-gradient(135deg, #FF6B9D 0%, #FF9A3D 100%);
            --gradient-secondary: linear-gradient(135deg, #4D96FF 0%, #9D4DFF 100%);
            --gradient-success: linear-gradient(135deg, #6BCF7F 0%, #3DD1FF 100%);
            --gradient-bg: linear-gradient(135deg, #FFF9F0 0%, #E8F4FF 100%);
            --gray-light: #f8f9fa;
            --gray: #6c757d;
            --border: #dee2e6;
        }

        body {
            background: var(--gradient-bg);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 20px 0;
            min-height: 100vh;
        }

        .container {
            max-width: 1200px;
            background: white;
            border-radius: 25px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            overflow: hidden;
            margin-bottom: 30px;
            border: 3px solid white;
        }

        .header {
            background: var(--gradient-primary);
            color: white;
            padding: 40px 30px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .header::before {
            content: "";
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.2) 0%, rgba(255,255,255,0) 70%);
            transform: rotate(30deg);
        }

        .header h1 {
            font-weight: 800;
            margin-bottom: 15px;
            font-size: 2.8rem;
            position: relative;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
        }

        .header p {
            font-size: 1.2rem;
            opacity: 0.95;
            position: relative;
            font-weight: 500;
        }

        .back-btn {
            position: absolute;
            top: 25px;
            left: 25px;
            background: rgba(255,255,255,0.25);
            border: 2px solid rgba(255,255,255,0.3);
            color: white;
            border-radius: 50px;
            padding: 10px 20px;
            font-size: 1rem;
            transition: all 0.3s ease;
            z-index: 10;
            backdrop-filter: blur(10px);
        }

        .back-btn:hover {
            background: rgba(255,255,255,0.4);
            transform: translateX(-5px) scale(1.05);
            border-color: rgba(255,255,255,0.5);
        }

        .action-buttons {
            position: absolute;
            top: 25px;
            right: 25px;
            display: flex;
            gap: 15px;
            z-index: 10;
        }

        .action-btn {
            background: rgba(255,255,255,0.25);
            border: 2px solid rgba(255,255,255,0.3);
            color: white;
            border-radius: 50px;
            padding: 10px 20px;
            font-size: 1rem;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
            font-weight: 600;
        }

        .action-btn:hover {
            background: rgba(255,255,255,0.4);
            transform: translateY(-3px) scale(1.05);
            border-color: rgba(255,255,255,0.5);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
        }

        .total-credit-card {
            background: white;
            border-radius: 20px;
            padding: 30px;
            margin: 25px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.08);
            border: 3px solid transparent;
            background-clip: padding-box;
            position: relative;
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .total-credit-card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: var(--gradient-primary);
        }

        .total-credit-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 25px 50px rgba(0,0,0,0.15);
        }

        .total-credit-card h3 {
            color: var(--dark);
            font-size: 1.4rem;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 700;
        }

        .total-credit-card .credit-value {
            font-size: 3rem;
            font-weight: 800;
            background: var(--gradient-primary);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin: 15px 0;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
        }

        .credit-breakdown {
            display: flex;
            gap: 20px;
            margin-top: 20px;
            flex-wrap: wrap;
        }

        .breakdown-item {
            background: var(--light);
            padding: 12px 20px;
            border-radius: 15px;
            font-size: 1rem;
            display: flex;
            align-items: center;
            gap: 8px;
            border: 2px solid transparent;
            transition: all 0.3s ease;
            font-weight: 600;
        }

        .breakdown-item:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.1);
        }

        .breakdown-item:nth-child(1) { border-color: var(--blue); }
        .breakdown-item:nth-child(2) { border-color: var(--green); }
        .breakdown-item:nth-child(3) { border-color: var(--pink); }

        .filter-bar {
            padding: 30px;
            background: white;
            border-bottom: 3px solid var(--light);
            display: flex;
            flex-wrap: wrap;
            gap: 25px;
            align-items: center;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
        }

        .search-box {
            position: relative;
            flex: 1;
            min-width: 280px;
        }

        .search-box i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--purple);
            z-index: 5;
            font-size: 1.1rem;
        }

        .search-box input {
            padding-left: 50px;
            border-radius: 50px !important;
            border: 3px solid var(--light);
            height: 50px;
            transition: all 0.3s ease;
            font-size: 1rem;
            font-weight: 500;
        }

        .search-box input:focus {
            border-color: var(--purple);
            box-shadow: 0 0 0 0.3rem rgba(157, 77, 255, 0.15);
            transform: scale(1.02);
        }

        .filter-options {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 12px 24px;
            border: 3px solid var(--light);
            background: white;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 1em;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
            border-radius: 50px;
        }

        .filter-btn.active {
            background: var(--gradient-secondary);
            color: white;
            border-color: transparent;
            box-shadow: 0 8px 20px rgba(77, 150, 255, 0.3);
            transform: scale(1.05);
        }

        .filter-btn:hover:not(.active) {
            background: var(--light);
            border-color: var(--blue);
            transform: translateY(-2px);
        }

        .results-count {
            font-weight: 700;
            color: var(--dark);
            background: var(--light);
            padding: 12px 20px;
            border-radius: 50px;
            display: flex;
            align-items: center;
            gap: 8px;
            border: 2px solid var(--yellow);
        }

        .date-filter {
            display: flex;
            gap: 12px;
            align-items: center;
            font-size: 1em;
            background: var(--light);
            padding: 12px 20px;
            border-radius: 50px;
            border: 2px solid var(--cyan);
        }

        .date-filter input {
            width: 150px;
            padding: 10px 15px;
            border-radius: 12px;
            border: 2px solid var(--light);
            transition: all 0.3s;
            font-weight: 500;
        }

        .date-filter input:focus {
            border-color: var(--cyan);
            box-shadow: 0 0 0 0.3rem rgba(61, 209, 255, 0.15);
        }

        #clearDate {
            border-radius: 50px;
            padding: 8px 16px;
            border: 2px solid var(--orange);
            background: white;
            color: var(--orange);
            font-weight: 600;
            transition: all 0.3s;
        }

        #clearDate:hover {
            background: var(--orange);
            color: white;
            transform: scale(1.05);
        }

        .credit-table {
            border-collapse: separate;
            border-spacing: 0;
            margin-bottom: 0;
        }

        .credit-table th {
            background: var(--gradient-secondary);
            color: white;
            font-weight: 700;
            padding: 20px 15px;
            border: none;
            position: sticky;
            top: 0;
            z-index: 10;
            font-size: 1.1rem;
        }

        .credit-table th:first-child {
            border-radius: 15px 0 0 0;
        }

        .credit-table th:last-child {
            border-radius: 0 15px 0 0;
        }

        .credit-table td {
            padding: 18px 15px;
            vertical-align: middle;
            border-bottom: 2px solid var(--light);
            font-weight: 500;
        }

        .credit-table tbody tr {
            transition: all 0.3s ease;
        }

        .credit-table tbody tr:hover {
            background-color: var(--light) !important;
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }

        .credit-type-income {
            color: var(--green);
            font-weight: 800;
            font-size: 1.2em;
        }

        .credit-type-expense {
            color: var(--pink);
            font-weight: 800;
            font-size: 1.2em;
        }

        .badge {
            padding: 10px 16px;
            border-radius: 50px;
            font-weight: 700;
            font-size: 0.9rem;
            border: 2px solid transparent;
        }

        .bg-success {
            background: var(--gradient-success) !important;
            border-color: var(--green);
        }

        .bg-danger {
            background: var(--gradient-primary) !important;
            border-color: var(--pink);
        }

        .empty-state {
            text-align: center;
            padding: 100px 20px;
            color: var(--dark);
            font-size: 1.3em;
        }

        .empty-state i {
            font-size: 6em;
            margin-bottom: 25px;
            background: var(--gradient-primary);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .empty-state p {
            margin-top: 20px;
            font-size: 1.4em;
            font-weight: 600;
        }

        /* 分页样式 */
        .pagination-container {
            padding: 25px 30px;
            background: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
            border-top: 3px solid var(--light);
        }

        .pagination-info {
            color: var(--dark);
            font-size: 1em;
            font-weight: 600;
            background: var(--light);
            padding: 10px 20px;
            border-radius: 15px;
            border: 2px solid var(--cyan);
        }

        .pagination-controls {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .pagination-btn {
            padding: 10px 18px;
            border: 2px solid var(--light);
            background: white;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.95em;
            font-weight: 600;
            color: var(--dark);
            display: flex;
            align-items: center;
            gap: 8px;
            min-width: 40px;
            justify-content: center;
        }

        .pagination-btn:hover:not(:disabled) {
            background: var(--light);
            border-color: var(--blue);
            color: var(--blue);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(77, 150, 255, 0.2);
        }

        .pagination-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .page-numbers {
            display: flex;
            gap: 6px;
        }

        .page-number {
            min-width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 2px solid var(--light);
            background: white;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.95em;
            font-weight: 600;
        }

        .page-number:hover:not(.active) {
            background: var(--light);
            border-color: var(--blue);
            color: var(--blue);
            transform: translateY(-2px);
        }

        .page-number.active {
            background: var(--gradient-secondary);
            color: white;
            border-color: transparent;
            box-shadow: 0 5px 15px rgba(77, 150, 255, 0.3);
            transform: scale(1.1);
        }

        .page-input-group {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 600;
        }

        .page-input {
            width: 70px;
            padding: 8px 12px;
            border: 2px solid var(--light);
            border-radius: 8px;
            text-align: center;
            font-weight: 600;
        }

        .page-input:focus {
            outline: none;
            border-color: var(--blue);
            box-shadow: 0 0 0 0.2rem rgba(77, 150, 255, 0.15);
        }

        .rows-per-page {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 0.95em;
            color: var(--dark);
            font-weight: 600;
            background: var(--light);
            padding: 10px 15px;
            border-radius: 15px;
            border: 2px solid var(--orange);
        }

        .rows-per-page select {
            padding: 6px 12px;
            border: 2px solid var(--light);
            border-radius: 8px;
            background: white;
            cursor: pointer;
            font-weight: 600;
        }

        .rows-per-page select:focus {
            border-color: var(--orange);
            box-shadow: 0 0 0 0.2rem rgba(255, 154, 61, 0.15);
        }

        /* 模态框样式 */
        .modal-content {
            border-radius: 25px;
            border: 3px solid white;
            overflow: hidden;
            box-shadow: 0 25px 50px rgba(0,0,0,0.2);
        }

        .modal-header {
            background: var(--gradient-primary);
            color: white;
            border-bottom: none;
            padding: 25px;
        }

        .modal-title {
            font-weight: 800;
            font-size: 1.5rem;
        }

        .modal-body {
            padding: 30px;
        }

        .amount-input {
            border: 3px solid var(--light);
            border-radius: 15px;
            padding: 15px 20px;
            font-size: 1.2rem;
            font-weight: 600;
            transition: all 0.3s ease;
            text-align: center;
        }

        .amount-input:focus {
            border-color: var(--purple);
            box-shadow: 0 0 0 0.3rem rgba(157, 77, 255, 0.15);
            transform: scale(1.02);
        }

        .quick-amounts {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 12px;
            margin: 20px 0;
        }

        .quick-amount {
            background: var(--light);
            border: 2px solid var(--light);
            border-radius: 12px;
            padding: 12px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 600;
        }

        .quick-amount:hover {
            background: var(--blue);
            color: white;
            transform: scale(1.05);
            border-color: var(--blue);
        }

        .btn-primary {
            background: var(--gradient-primary);
            border: none;
            border-radius: 15px;
            padding: 12px 30px;
            font-weight: 700;
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(255, 107, 157, 0.3);
        }

        .btn-secondary {
            background: var(--gradient-secondary);
            border: none;
            border-radius: 15px;
            padding: 12px 30px;
            font-weight: 700;
            font-size: 1.1rem;
            transition: all 0.3s ease;
        }

        .btn-secondary:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(77, 150, 255, 0.3);
        }

        /* 自定义提示框样式 - 居中显示 */
        .custom-alert {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) scale(0.8);
            z-index: 9999;
            min-width: 300px;
            max-width: 90%;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            overflow: hidden;
            border: 3px solid transparent;
            opacity: 0;
            visibility: hidden;
            transition: all 0.4s ease;
        }

        .custom-alert.show {
            transform: translate(-50%, -50%) scale(1);
            opacity: 1;
            visibility: visible;
        }

        .alert-success {
            background: white;
            border-color: var(--green);
        }

        .alert-error {
            background: white;
            border-color: var(--pink);
        }

        .alert-header {
            padding: 15px 20px;
            color: white;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .alert-success .alert-header {
            background: var(--gradient-success);
        }

        .alert-error .alert-header {
            background: var(--gradient-primary);
        }

        .alert-body {
            padding: 20px;
            color: var(--dark);
            font-weight: 600;
        }

        .alert-close {
            position: absolute;
            top: 10px;
            right: 15px;
            background: none;
            border: none;
            color: white;
            font-size: 1.2rem;
            cursor: pointer;
        }

        /* 加载动画 */
        .spinner-border-sm {
            width: 1rem;
            height: 1rem;
        }

        /* 加载状态 */
        .loading-overlay {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(255, 255, 255, 0.85);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 1000;
            border-radius: 25px;
            backdrop-filter: blur(5px);
        }

        .loading-spinner {
            width: 60px;
            height: 60px;
            border: 4px solid var(--light);
            border-top-color: var(--purple);
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        .credit-row[data-payment-type="全额付款"] {
            cursor: pointer;
            background-color: rgba(248, 249, 250, 0.5);
        }
        .credit-row[data-payment-type="全额付款"]:hover {
            background-color: rgba(233, 236, 239, 0.8);
        }

        /* 响应式调整 */
        @media (max-width: 768px) {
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

            .date-filter {
                justify-content: center;
            }

            .header h1 {
                font-size: 2.2rem;
                margin-top: 20px;
            }

            .action-buttons {
                position: relative;
                top: 0;
                right: 0;
                justify-content: center;
                margin-top: 15px;
            }

            .quick-amounts {
                grid-template-columns: repeat(2, 1fr);
            }

            .custom-alert {
                min-width: 250px;
                right: 10px;
                left: 10px;
            }

            .pagination-container {
                flex-direction: column;
                gap: 15px;
            }

            .pagination-controls {
                justify-content: center;
            }

            .page-numbers {
                display: none;
            }

            .credit-breakdown {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>

<div class="container">

    <!-- 页面头部 -->
    <div class="header">
        <button class="back-btn" onclick="window.location.href='${pageContext.request.contextPath}/user/userMain'">
            <i class="fas fa-arrow-left"></i> 返回
        </button>
        <div class="action-buttons">
            <button class="action-btn" data-bs-toggle="modal" data-bs-target="#rechargeModal">
                <i class="fas fa-plus-circle"></i> 充值
            </button>
            <button class="action-btn" data-bs-toggle="modal" data-bs-target="#withdrawModal">
                <i class="fas fa-minus-circle"></i> 提现
            </button>
        </div>
        <h1><i class="fas fa-coins"></i> 积分管理</h1>
        <p>管理您的积分收入与支出记录</p>
    </div>

    <!-- 商家信息与总积分 -->
    <div class="total-credit-card">
        <h3><i class="fas fa-chart-line"></i> 积分概览</h3>
        <div class="credit-value" id="totalCreditDisplay">¥ 0.00</div>
        <div class="credit-breakdown">
            <div class="breakdown-item">
                <i class="fas fa-database" style="color: var(--blue);"></i> 基础信用分: <strong>${u.credit_zjp}</strong>
            </div>
            <div class="breakdown-item">
                <i class="fas fa-plus-circle" style="color: var(--green);"></i> 收入总额: <span id="incomeTotal">0</span>
            </div>
            <div class="breakdown-item">
                <i class="fas fa-minus-circle" style="color: var(--pink);"></i> 支出总额: <span id="expenseTotal">0</span>
            </div>
        </div>
    </div>

    <!-- 搜索、过滤、时间选择栏 -->
    <div class="filter-bar">
        <div class="search-box">
            <i class="fas fa-search"></i>
            <input type="text" class="form-control" placeholder="搜索预约ID或原因..." id="searchInput">
        </div>

        <div class="filter-options">
            <button class="filter-btn active" data-filter="all">
                <i class="fas fa-list"></i> 全部
            </button>
            <button class="filter-btn" data-filter="income">
                <i class="fas fa-arrow-up"></i> 收入
            </button>
            <button class="filter-btn" data-filter="expense">
                <i class="fas fa-arrow-down"></i> 支出
            </button>
        </div>

        <div class="date-filter">
            <label><i class="far fa-calendar-alt" style="color: var(--cyan);"></i></label>
            <input type="date" id="startDate">
            <span>至</span>
            <input type="date" id="endDate">
            <button id="clearDate" class="btn btn-sm">
                <i class="fas fa-times"></i> 清除
            </button>
        </div>

        <div class="results-count">
            <i class="fas fa-file-alt"></i> 共 <span id="totalCount">${fn:length(credits)}</span> 条记录
        </div>
    </div>

    <!-- 积分明细表格 -->
    <div class="table-responsive" style="position: relative;">
        <div class="loading-overlay" id="tableLoading" style="display: none;">
            <div class="loading-spinner"></div>
        </div>

        <table class="table table-hover credit-table text-center align-middle mb-0">
            <thead>
            <tr>
                <th>序号</th>
                <th>预约ID</th>
                <th>类型</th>
                <th>金额</th>
                <th>原因</th>
                <th>发生时间</th>
            </tr>
            </thead>
            <tbody id="creditTableBody">
            <c:forEach items="${credits}" var="credit" varStatus="status">
                <tr class="credit-row"
                    data-type="${credit.creditsType_zjp == 'merchant_to_user' ? 'income' : 'expense'}"
                    data-time="${credit.createdTime_zjp}"
                    data-appointment="${credit.appointmentId_zjp}"
                    data-reason="${credit.reason_zjp}"
                    data-payment-type="${credit.paymentType_zjp}">
                    <td class="index-cell">${status.index + 1}</td>
                    <td><strong>#${credit.appointmentId_zjp}</strong></td>
                    <td>
                        <span class="badge ${credit.creditsType_zjp == 'merchant_to_user' ? 'bg-success' : 'bg-danger'}">
                                ${credit.creditsType_zjp == 'merchant_to_user' ? '收入' : '支出'}
                        </span>
                    </td>
                    <td class="${credit.creditsType_zjp == 'merchant_to_user' ? 'credit-type-income' : 'credit-type-expense'}">
                        ¥ ${credit.amount_zjp}
                    </td>
                    <td>${credit.reason_zjp}</td>
                    <td>${credit.createdTime_zjp}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <!-- 空状态 -->
        <div id="emptyState" class="empty-state" style="display: none;">
            <i class="fas fa-box-open"></i>
            <p>暂无符合条件的记录</p>
        </div>
    </div>

    <!-- 分页控件 -->
    <div class="pagination-container">
        <div class="pagination-info" id="pageInfo">
            显示 <span id="startRow">1</span> - <span id="endRow">0</span> 条，共 <span id="totalRows">0</span> 条
        </div>

        <div class="pagination-controls">
            <button class="pagination-btn" id="firstPage" title="首页">
                <i class="fas fa-angle-double-left"></i>
            </button>
            <button class="pagination-btn" id="prevPage" title="上一页">
                <i class="fas fa-angle-left"></i>
            </button>

            <div class="page-numbers" id="pageNumbers">
                <!-- 页码按钮将通过JavaScript动态生成 -->
            </div>

            <button class="pagination-btn" id="nextPage" title="下一页">
                <i class="fas fa-angle-right"></i>
            </button>
            <button class="pagination-btn" id="lastPage" title="末页">
                <i class="fas fa-angle-double-right"></i>
            </button>

            <div class="page-input-group">
                <span>第</span>
                <input type="number" min="1" class="page-input" id="pageInput">
                <span>页</span>
                <button class="pagination-btn" id="goToPage">跳转</button>
            </div>
        </div>

        <div class="rows-per-page">
            <span>每页显示</span>
            <select id="rowsPerPage">
                <option value="10">10</option>
                <option value="20" selected>20</option>
                <option value="50">50</option>
                <option value="100">100</option>
            </select>
            <span>条</span>
        </div>
    </div>

</div>

<!-- 充值模态框 -->
<div class="modal fade" id="rechargeModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-plus-circle me-2"></i>积分充值</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-4">
                    <label for="rechargeAmount" class="form-label fw-bold">充值金额 (¥)</label>
                    <input type="number" class="form-control amount-input" id="rechargeAmount" placeholder="请输入充值金额" min="1" step="1">
                </div>
                <div class="quick-amounts">
                    <div class="quick-amount" data-amount="50">¥50</div>
                    <div class="quick-amount" data-amount="100">¥100</div>
                    <div class="quick-amount" data-amount="200">¥200</div>
                    <div class="quick-amount" data-amount="500">¥500</div>
                </div>
                <div class="d-flex gap-3 mt-4">
                    <button type="button" class="btn btn-secondary flex-fill" data-bs-dismiss="modal">取消</button>
                    <button type="button" class="btn btn-primary flex-fill" id="rechargeBtn" onclick="processRecharge()">
                        <span id="rechargeText">确认充值</span>
                        <span id="rechargeSpinner" class="spinner-border spinner-border-sm d-none" role="status"></span>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 提现模态框 -->
<div class="modal fade" id="withdrawModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-minus-circle me-2"></i>积分提现</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-4">
                    <label for="withdrawAmount" class="form-label fw-bold">提现金额 (¥)</label>
                    <input type="number" class="form-control amount-input" id="withdrawAmount" placeholder="请输入提现金额" min="1" step="1">
                    <div class="form-text">当前可用积分: <span id="availableCredit">0</span></div>
                </div>
                <div class="quick-amounts">
                    <div class="quick-amount" data-amount="50">¥50</div>
                    <div class="quick-amount" data-amount="100">¥100</div>
                    <div class="quick-amount" data-amount="200">¥200</div>
                    <div class="quick-amount" data-amount="500">¥500</div>
                </div>
                <div class="d-flex gap-3 mt-4">
                    <button type="button" class="btn btn-secondary flex-fill" data-bs-dismiss="modal">取消</button>
                    <button type="button" class="btn btn-primary flex-fill" id="withdrawBtn" onclick="processWithdraw()">
                        <span id="withdrawText">确认提现</span>
                        <span id="withdrawSpinner" class="spinner-border spinner-border-sm d-none" role="status"></span>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 自定义提示框 -->
<div id="customAlert" class="custom-alert">
    <div class="alert-header">
        <i class="fas fa-check-circle"></i>
        <span id="alertTitle">操作成功</span>
        <button class="alert-close" onclick="closeAlert()">
            <i class="fas fa-times"></i>
        </button>
    </div>
    <div class="alert-body">
        <p id="alertMessage">操作已成功完成</p>
    </div>
</div>

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    let currentTotalCredit = 0;
    let allOriginalRows = [];  // 所有原始数据
    let allRows = [];          // 当前显示的数据（过滤后）
    let currentPage = 1;
    let rowsPerPage = 20;
    let totalPages = 1;

    $(document).ready(function () {
        // 存储所有原始数据
        allOriginalRows = $('.credit-row').toArray();
        allRows = allOriginalRows.slice(); // 初始复制一份

        // 初始化数据
        initializeData();

        // 初始化分页
        initPagination();

        // 初始化搜索和过滤功能
        initFilterAndSearch();

        // 快速金额选择
        $('.quick-amount').on('click', function() {
            const amount = $(this).data('amount');
            const modalId = $(this).closest('.modal').attr('id');
            if (modalId === 'rechargeModal') {
                $('#rechargeAmount').val(amount);
            } else {
                $('#withdrawAmount').val(amount);
            }
        });

        // 模态框显示时更新可用积分
        $('#withdrawModal').on('show.bs.modal', function() {
            $('#availableCredit').text('¥ ' + currentTotalCredit.toFixed(2));
        });

        // 点击积分记录行，如果是"全额付款"，跳转到选片详情页
        $(document).on('click', '.credit-row', function () {
            const paymentType = $(this).data('payment-type');
            const appointmentId = $(this).data('appointment');

            if (paymentType === '全额付款') {
                const url = '${pageContext.request.contextPath}/photos/toSelectPhotosDetail?appointmentId=' + appointmentId;
                window.open(url, '_blank');
            }
        });
    });

    function initializeData() {
        // 计算总积分
        calculateTotalCredit();
        // 更新分页信息
        updatePaginationInfo();
    }

    function calculateTotalCredit() {
        // 直接使用后端传入的总积分
        const totalCredit = parseFloat('${u.credit_zjp}') || 0;
        $('#totalCreditDisplay').text('¥ ' + totalCredit.toFixed(2));

        // 计算收入/支出总额（用于统计）
        let incomeTotal = 0;
        let expenseTotal = 0;

        allOriginalRows.forEach(function(row) {
            const $row = $(row);
            const type = $row.data('type');
            const amountText = $row.find('td:eq(3)').text().replace('¥', '').trim();
            const amount = parseFloat(amountText) || 0;

            if (type === 'income') {
                incomeTotal += amount;
            } else if (type === 'expense') {
                expenseTotal += amount;
            }
        });

        $('#incomeTotal').text('¥ ' + incomeTotal.toFixed(2));
        $('#expenseTotal').text('¥ ' + expenseTotal.toFixed(2));

        currentTotalCredit = totalCredit; // 用于提现校验
    }

    function initPagination() {
        // 设置每页行数
        rowsPerPage = parseInt($('#rowsPerPage').val());
        totalPages = Math.ceil(allRows.length / rowsPerPage);

        // 更新分页控件
        updatePaginationControls();

        // 显示第一页
        showPage(1);

        // 绑定分页事件
        bindPaginationEvents();
    }

    function bindPaginationEvents() {
        // 每页行数更改
        $('#rowsPerPage').on('change', function() {
            rowsPerPage = parseInt($(this).val());
            totalPages = Math.ceil(allRows.length / rowsPerPage);
            currentPage = 1;
            updatePaginationControls();
            showPage(1);
        });

        // 首页
        $('#firstPage').on('click', function() {
            if (currentPage > 1) {
                showPage(1);
            }
        });

        // 上一页
        $('#prevPage').on('click', function() {
            if (currentPage > 1) {
                showPage(currentPage - 1);
            }
        });

        // 下一页
        $('#nextPage').on('click', function() {
            if (currentPage < totalPages) {
                showPage(currentPage + 1);
            }
        });

        // 末页
        $('#lastPage').on('click', function() {
            if (currentPage < totalPages) {
                showPage(totalPages);
            }
        });

        // 跳转到指定页
        $('#goToPage').on('click', function() {
            const pageNum = parseInt($('#pageInput').val());
            if (pageNum && pageNum >= 1 && pageNum <= totalPages) {
                showPage(pageNum);
            }
        });

        // 回车跳转
        $('#pageInput').on('keypress', function(e) {
            if (e.which === 13) {
                $('#goToPage').click();
            }
        });
    }

    function showPage(pageNum) {
        if (pageNum < 1 || pageNum > totalPages) return;

        currentPage = pageNum;

        // 计算当前页的开始和结束索引
        const startIndex = (pageNum - 1) * rowsPerPage;
        const endIndex = Math.min(startIndex + rowsPerPage, allRows.length);

        // 隐藏所有行
        $('.credit-row').hide();

        // 显示当前页的行
        for (let i = startIndex; i < endIndex; i++) {
            if (allRows[i]) {
                $(allRows[i]).show();
            }
        }

        // 更新序号
        updateRowNumbers(startIndex);

        // 更新分页信息
        updatePaginationInfo();

        // 更新分页控件状态
        updatePaginationControls();

        // 检查是否为空
        const visibleCount = $('.credit-row:visible').length;
        if (visibleCount === 0) {
            $('#creditTableBody').hide();
            $('#emptyState').show();
        } else {
            $('#creditTableBody').show();
            $('#emptyState').hide();
        }
    }

    function updateRowNumbers(startIndex) {
        $('.credit-row:visible').each(function(index) {
            $(this).find('.index-cell').text(startIndex + index + 1);
        });
    }

    function updatePaginationInfo() {
        const totalRows = allRows.length;
        const startRow = (currentPage - 1) * rowsPerPage + 1;
        const endRow = Math.min(currentPage * rowsPerPage, totalRows);

        $('#startRow').text(startRow);
        $('#endRow').text(endRow);
        $('#totalRows').text(totalRows);
        $('#totalCount').text(totalRows);
    }

    function updatePaginationControls() {
        // 更新页码输入框
        $('#pageInput').val(currentPage);

        // 更新按钮状态
        $('#firstPage, #prevPage').prop('disabled', currentPage === 1);
        $('#nextPage, #lastPage').prop('disabled', currentPage === totalPages || totalPages === 0);

        // 更新页码按钮
        updatePageNumbers();
    }

    function updatePageNumbers() {
        const pageNumbers = $('#pageNumbers');
        pageNumbers.empty();

        if (totalPages === 0) return;

        const maxPagesToShow = 5;
        let startPage, endPage;

        if (totalPages <= maxPagesToShow) {
            startPage = 1;
            endPage = totalPages;
        } else {
            const halfMax = Math.floor(maxPagesToShow / 2);
            if (currentPage <= halfMax + 1) {
                startPage = 1;
                endPage = maxPagesToShow;
            } else if (currentPage >= totalPages - halfMax) {
                startPage = totalPages - maxPagesToShow + 1;
                endPage = totalPages;
            } else {
                startPage = currentPage - halfMax;
                endPage = currentPage + halfMax;
            }
        }

        // 添加页码按钮
        for (let i = startPage; i <= endPage; i++) {
            const pageBtn = $('<button>')
                .addClass('page-number')
                .text(i)
                .on('click', () => showPage(i));

            if (i === currentPage) {
                pageBtn.addClass('active');
            }

            pageNumbers.append(pageBtn);
        }
    }

    function initFilterAndSearch() {
        function getFilterConditions() {
            const searchVal = $('#searchInput').val().trim().toLowerCase();
            const filterType = $('.filter-btn.active').data('filter');
            const startDate = $('#startDate').val();
            const endDate = $('#endDate').val();

            return { searchVal, filterType, startDate, endDate };
        }

        function matchesFilters($row) {
            const { searchVal, filterType, startDate, endDate } = getFilterConditions();

            const type = $row.data('type');
            const appointment = $row.data('appointment').toString();
            const reason = $row.data('reason').toLowerCase();
            const time = $row.data('time');

            // 类型过滤
            if (filterType !== 'all' && type !== filterType) return false;

            // 搜索过滤
            if (searchVal && !appointment.includes(searchVal) && !reason.includes(searchVal)) return false;

            // 时间过滤
            if (startDate || endDate) {
                const recordDate = time.split(' ')[0];
                if (startDate && recordDate < startDate) return false;
                if (endDate && recordDate > endDate) return false;
            }

            return true;
        }

        function applyFilters() {
            // 显示加载状态
            $('#tableLoading').show();

            // 延迟执行以避免页面卡顿
            setTimeout(() => {
                const filteredRows = [];

                // 过滤行（使用原始数据）
                $(allOriginalRows).each(function() {
                    const $row = $(this);
                    if (matchesFilters($row)) {
                        filteredRows.push(this);
                    }
                });

                // 更新过滤后的行数据
                allRows = filteredRows;
                totalPages = Math.ceil(allRows.length / rowsPerPage);

                // 重置到第一页
                currentPage = 1;

                // 更新分页控件
                updatePaginationControls();

                // 显示第一页
                showPage(1);

                // 隐藏加载状态
                $('#tableLoading').hide();
            }, 300);
        }

        // 搜索输入
        $('#searchInput').on('input', applyFilters);

        // 类型过滤按钮
        $('.filter-btn').on('click', function () {
            $('.filter-btn').removeClass('active');
            $(this).addClass('active');
            applyFilters();
        });

        // 时间筛选
        $('#startDate, #endDate').on('change', applyFilters);

        $('#clearDate').on('click', function () {
            $('#startDate').val('');
            $('#endDate').val('');
            applyFilters();
        });

        // 初始化
        applyFilters();
    }

    // 显示自定义提示框
    function showAlert(title, message, isSuccess) {
        const alert = $('#customAlert');
        const alertTitle = $('#alertTitle');
        const alertMessage = $('#alertMessage');

        // 设置标题和消息
        alertTitle.text(title);
        alertMessage.text(message);

        // 设置样式
        alert.removeClass('alert-success alert-error');
        if (isSuccess) {
            alert.addClass('alert-success');
            alertTitle.html('<i class="fas fa-check-circle"></i> ' + title);
        } else {
            alert.addClass('alert-error');
            alertTitle.html('<i class="fas fa-exclamation-circle"></i> ' + title);
        }

        // 显示提示框
        alert.addClass('show');

        // 5秒后自动关闭
        setTimeout(() => {
            closeAlert();
        }, 5000);
    }

    // 关闭提示框
    function closeAlert() {
        $('#customAlert').removeClass('show');
    }

    // 处理充值
    function processRecharge() {
        const amount = parseFloat($('#rechargeAmount').val());
        if (!amount || amount <= 0) {
            showAlert('输入错误', '请输入有效的充值金额！', false);
            return;
        }

        // 显示加载状态
        $('#rechargeText').addClass('d-none');
        $('#rechargeSpinner').removeClass('d-none');
        $('#rechargeBtn').prop('disabled', true);

        // 发送AJAX请求
        $.ajax({
            url: '${pageContext.request.contextPath}/user/addCredit',
            type: 'POST',
            data: {
                amount: amount,
                reason: '用户充值'
            },
            success: function(response) {
                if (response.success) {
                    showAlert('充值成功', `您已成功充值`, true);
                    $('#rechargeModal').modal('hide');
                    $('#rechargeAmount').val('');

                    // 刷新页面以更新数据
                    setTimeout(() => {
                        location.reload();
                    }, 1500);
                } else {
                    showAlert('充值失败', response.message, false);
                }
            },
            error: function() {
                showAlert('系统错误', '充值过程中发生错误，请稍后重试', false);
            },
            complete: function() {
                // 恢复按钮状态
                $('#rechargeText').removeClass('d-none');
                $('#rechargeSpinner').addClass('d-none');
                $('#rechargeBtn').prop('disabled', false);
            }
        });
    }

    // 处理提现
    function processWithdraw() {
        const amount = parseFloat($('#withdrawAmount').val());
        if (!amount || amount <= 0) {
            showAlert('输入错误', '请输入有效的提现金额！', false);
            return;
        }

        if (amount > currentTotalCredit) {
            showAlert('积分不足', '提现金额不能超过可用积分！', false);
            return;
        }

        // 显示加载状态
        $('#withdrawText').addClass('d-none');
        $('#withdrawSpinner').removeClass('d-none');
        $('#withdrawBtn').prop('disabled', true);

        // 发送AJAX请求
        $.ajax({
            url: '${pageContext.request.contextPath}/user/subtractCredit',
            type: 'POST',
            data: {
                amount: amount,
                reason: '用户提现'
            },
            success: function(response) {
                if (response.success) {
                    showAlert('提现成功', `您已成功提现`, true);
                    $('#withdrawModal').modal('hide');
                    $('#withdrawAmount').val('');

                    // 刷新页面以更新数据
                    setTimeout(() => {
                        location.reload();
                    }, 1500);
                } else {
                    showAlert('提现失败', response.message, false);
                }
            },
            error: function() {
                showAlert('系统错误', '提现过程中发生错误，请稍后重试', false);
            },
            complete: function() {
                // 恢复按钮状态
                $('#withdrawText').removeClass('d-none');
                $('#withdrawSpinner').addClass('d-none');
                $('#withdrawBtn').prop('disabled', false);
            }
        });
    }
</script>

</body>
</html>