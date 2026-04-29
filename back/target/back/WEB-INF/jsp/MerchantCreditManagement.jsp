<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html lang="zh">
<head>
    <meta charset="UTF-8">
    <title>商家积分管理</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome 图标 -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <!-- 自定义样式 -->
    <style>
        :root {
            --primary-color: #FF6B6B;
            --secondary-color: #4ECDC4;
            --accent-color: #FFE66D;
            --dark-color: #292F36;
            --light-color: #F7FFF7;
            --primary: var(--primary-color);
            --primary-light: #ff8e8e;
            --secondary: var(--secondary-color);
            --success: #4CD97B;
            --info: #4DB8FF;
            --warning: var(--accent-color);
            --light: var(--light-color);
            --dark: var(--dark-color);
            --gray: #6c757d;
            --gray-light: #e9ecef;
            --border: #dee2e6;
            --card-shadow: 0 4px 6px rgba(0, 0, 0, 0.05), 0 1px 3px rgba(0, 0, 0, 0.1);
            --card-shadow-hover: 0 10px 15px rgba(0, 0, 0, 0.1), 0 4px 6px rgba(0, 0, 0, 0.05);
            --blue: #4DB8FF;
            --green: #4CD97B;
            --pink: #FF6B6B;
            --cyan: #4ECDC4;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: var(--light-color);
            color: var(--dark-color);
            line-height: 1.6;
            min-height: 100vh;
        }

        .dashboard-container {
            display: flex;
            height: 100vh;
            overflow: hidden;
        }

        /* 侧边栏样式 */
        .sidebar {
            width: 260px;
            background: linear-gradient(180deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white;
            padding: 0;
            transition: all 0.3s;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
            z-index: 1000;
        }

        .sidebar-header {
            padding: 24px 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            text-align: center;
        }

        .sidebar-header .logo {
            font-size: 1.5rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .sidebar-nav {
            padding: 20px 0;
        }

        .nav-item {
            margin-bottom: 5px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            color: rgba(255, 255, 255, 0.85);
            text-decoration: none;
            transition: all 0.3s;
            border-left: 3px solid transparent;
            cursor: pointer;
        }

        .nav-link:hover, .nav-link.active {
            background-color: rgba(255, 255, 255, 0.15);
            color: white;
            border-left-color: var(--success);
        }

        .nav-link i {
            margin-right: 12px;
            width: 20px;
            text-align: center;
        }

        /* 主内容区域 */
        .main-content {
            flex: 1;
            display: flex;
            flex-direction: column;
            overflow: hidden;
        }

        .topbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 16px 30px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.08);
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .page-title h1 {
            font-size: 1.8rem;
            font-weight: 600;
            color: var(--dark-color);
            margin-bottom: 5px;
        }

        .page-title p {
            color: var(--gray);
            font-size: 0.9rem;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid var(--border);
            cursor: pointer;
            transition: transform 0.3s;
        }

        .user-avatar:hover {
            transform: scale(1.05);
        }

        .user-details {
            display: flex;
            flex-direction: column;
        }

        .user-name {
            font-weight: 500;
            font-size: 0.95rem;
        }

        .user-role {
            font-size: 0.8rem;
            color: var(--gray);
        }

        .credit-badge {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        .content-area {
            flex: 1;
            overflow-y: auto;
            padding: 30px;
            -webkit-overflow-scrolling: touch;
        }

        /* 积分管理页面样式 - 优化 */
        .credit-container {
            background: white;
            border-radius: 16px;
            box-shadow: var(--card-shadow);
            overflow: hidden;
            margin-bottom: 30px;
        }

        /* 页面头部 */
        .header {
            background: linear-gradient(90deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white;
            padding: 30px;
            text-align: center;
            border-bottom: 5px solid var(--accent-color);
            position: relative;
        }

        .back-btn {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .back-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        .action-buttons {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            display: flex;
            gap: 10px;
        }

        .action-btn {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .action-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }

        /* 积分概览卡片 - 优化 */
        .credit-overview {
            padding: 25px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            background: #f8f9fa;
        }

        .overview-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
            border: 1px solid var(--border);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .overview-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }

        .overview-card.total {
            border-left: 5px solid var(--secondary-color);
            background: linear-gradient(135deg, #f0f9ff 0%, #e3f2fd 100%);
        }

        .overview-card.income {
            border-left: 5px solid var(--green);
        }

        .overview-card.expense {
            border-left: 5px solid var(--pink);
        }

        .card-header {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }

        .card-header i {
            font-size: 1.2rem;
            margin-right: 10px;
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 10px;
        }

        .overview-card.total .card-header i {
            background: var(--secondary-color);
            color: white;
        }

        .overview-card.income .card-header i {
            background: var(--green);
            color: white;
        }

        .overview-card.expense .card-header i {
            background: var(--pink);
            color: white;
        }

        .card-header h3 {
            font-size: 1.1rem;
            font-weight: 600;
            margin: 0;
            color: var(--dark-color);
        }

        .card-value {
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .overview-card.total .card-value {
            color: var(--secondary-color);
        }

        .overview-card.income .card-value {
            color: var(--green);
        }

        .overview-card.expense .card-value {
            color: var(--pink);
        }

        .card-footer {
            font-size: 0.9rem;
            color: var(--gray);
            display: flex;
            align-items: center;
            gap: 5px;
        }

        /* 过滤栏 - 优化 */
        .filter-bar {
            padding: 20px;
            background: white;
            border-bottom: 1px solid var(--border);
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            align-items: center;
        }

        .search-box {
            position: relative;
            flex: 1;
            min-width: 200px;
        }

        .search-box i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
        }

        .search-box input {
            padding-left: 40px;
            border-radius: 25px !important;
            border: 1px solid var(--border);
            transition: all 0.3s;
        }

        .search-box input:focus {
            box-shadow: 0 0 0 3px rgba(78, 205, 196, 0.2);
            border-color: var(--secondary-color);
        }

        .filter-options {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 8px 16px;
            border: 1px solid var(--border);
            border-radius: 20px;
            background: white;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.9em;
            display: flex;
            align-items: center;
            gap: 5px;
            color: var(--gray);
        }

        .filter-btn:hover {
            border-color: var(--secondary-color);
            color: var(--secondary-color);
        }

        .filter-btn.active {
            background: var(--secondary-color);
            color: white;
            border-color: var(--secondary-color);
            box-shadow: 0 2px 8px rgba(78, 205, 196, 0.3);
        }

        .date-filter {
            display: flex;
            gap: 10px;
            align-items: center;
            flex-wrap: wrap;
        }

        .date-filter label {
            color: var(--gray);
            font-size: 0.9em;
        }

        .date-filter input {
            width: 140px;
            padding: 8px 12px;
            border-radius: 8px;
            border: 1px solid var(--border);
            font-size: 0.9em;
        }

        .date-filter input:focus {
            outline: none;
            border-color: var(--secondary-color);
        }

        #clearDate {
            background: #f8f9fa;
            border: 1px solid var(--border);
            color: var(--gray);
            padding: 8px 12px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.9em;
        }

        #clearDate:hover {
            background: var(--gray-light);
        }

        .results-count {
            font-weight: 600;
            color: var(--dark-color);
            display: flex;
            align-items: center;
            gap: 5px;
            margin-left: auto;
        }

        /* 表格样式 - 优化 */
        .table-container {
            padding: 20px;
            min-height: 400px;
        }

        .credit-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

        .credit-table th {
            background: #f0f9ff;
            color: var(--secondary-color);
            font-weight: 600;
            padding: 16px;
            border-bottom: 2px solid var(--border);
            text-align: center;
            position: sticky;
            top: 0;
            z-index: 10;
        }

        .credit-table td {
            padding: 14px;
            border-bottom: 1px solid var(--border);
            text-align: center;
            vertical-align: middle;
        }

        .credit-table tbody tr {
            transition: all 0.2s;
        }

        .credit-table tbody tr:hover {
            background-color: #f5f9ff !important;
            transform: translateX(2px);
        }

        .credit-table tbody tr:nth-child(even) {
            background-color: #f8fafc;
        }

        .credit-type-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: 500;
        }

        .badge-income {
            background: rgba(76, 217, 123, 0.1);
            color: var(--green);
            border: 1px solid rgba(76, 217, 123, 0.3);
        }

        .badge-expense {
            background: rgba(255, 107, 107, 0.1);
            color: var(--pink);
            border: 1px solid rgba(255, 107, 107, 0.3);
        }

        .amount-cell {
            font-weight: 600;
            font-size: 1.05em;
        }

        .amount-income {
            color: var(--green);
        }

        .amount-expense {
            color: var(--pink);
        }

        .reason-cell {
            max-width: 200px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        .time-cell {
            color: var(--gray);
            font-size: 0.9em;
        }

        /* 空状态 */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: var(--gray);
            font-size: 1.1em;
        }

        .empty-state i {
            font-size: 3.5em;
            margin-bottom: 15px;
            color: #e0e0e0;
        }

        /* 分页样式 - 新增 */
        .pagination-container {
            padding: 20px;
            border-top: 1px solid var(--border);
            background: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .pagination-info {
            color: var(--gray);
            font-size: 0.95em;
        }

        .pagination-controls {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .pagination-btn {
            padding: 8px 16px;
            border: 1px solid var(--border);
            background: white;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.9em;
            color: var(--dark-color);
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .pagination-btn:hover:not(:disabled) {
            background: #f8f9fa;
            border-color: var(--secondary-color);
            color: var(--secondary-color);
        }

        .pagination-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .page-numbers {
            display: flex;
            gap: 5px;
        }

        .page-number {
            min-width: 36px;
            height: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid var(--border);
            background: white;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.9em;
        }

        .page-number:hover:not(.active) {
            background: #f8f9fa;
            border-color: var(--secondary-color);
        }

        .page-number.active {
            background: var(--secondary-color);
            color: white;
            border-color: var(--secondary-color);
            box-shadow: 0 2px 5px rgba(78, 205, 196, 0.3);
        }

        .page-input-group {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .page-input {
            width: 60px;
            padding: 6px;
            border: 1px solid var(--border);
            border-radius: 4px;
            text-align: center;
        }

        .page-input:focus {
            outline: none;
            border-color: var(--secondary-color);
        }

        .rows-per-page {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.9em;
            color: var(--gray);
        }

        .rows-per-page select {
            padding: 6px 10px;
            border: 1px solid var(--border);
            border-radius: 4px;
            background: white;
            cursor: pointer;
        }

        /* 子菜单样式 */
        .submenu {
            list-style: none;
            padding: 0;
            margin: 0;
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease, padding 0.3s ease;
            background: rgba(255, 255, 255, 0.1);
        }

        .submenu li a {
            display: flex;
            align-items: center;
            padding: 10px 20px 10px 50px;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            font-size: 0.9rem;
            transition: all 0.2s;
        }

        .submenu li a:hover {
            color: white;
            background: rgba(255, 255, 255, 0.15);
        }

        .submenu.expanded {
            max-height: 300px;
            padding: 8px 0;
        }

        .toggle-icon {
            margin-left: auto;
            font-size: 0.8rem;
            transition: transform 0.3s ease;
        }

        .collapsible.expanded .toggle-icon {
            transform: rotate(180deg);
        }

        /* 头像上传模态框样式 */
        .avatar-upload-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px 0;
        }

        .avatar-preview {
            width: 180px;
            height: 180px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid var(--primary-color);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            margin-bottom: 25px;
            transition: all 0.3s ease;
        }

        .avatar-preview:hover {
            transform: scale(1.02);
        }

        .avatar-upload-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 12px 24px;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color));
            color: white;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 500;
            box-shadow: 0 4px 8px rgba(255, 107, 107, 0.3);
            margin-bottom: 15px;
            width: 200px;
        }

        .avatar-upload-btn:hover {
            background: linear-gradient(135deg, #ff5252, #ff5252);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(255, 107, 107, 0.4);
        }

        .avatar-upload-btn:active {
            transform: translateY(0);
        }

        .upload-status {
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
            min-height: 20px;
        }

        .upload-status.success {
            color: #28a745;
        }

        .upload-status.error {
            color: #dc3545;
        }

        .upload-status.info {
            color: #17a2b8;
        }

        .avatar-upload-info {
            font-size: 12px;
            color: var(--gray);
            text-align: center;
            margin-top: 10px;
            max-width: 250px;
        }

        /* 充值/提现模态框样式 */
        .amount-input {
            font-size: 1.2rem;
            font-weight: bold;
            text-align: center;
            padding: 12px;
        }

        .quick-amounts {
            display: flex;
            gap: 10px;
            margin-top: 15px;
            justify-content: center;
        }

        .quick-amount {
            padding: 8px 16px;
            background: #f0f9ff;
            border: 1px solid #c5e1ff;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
            text-align: center;
            flex: 1;
        }

        .quick-amount:hover {
            background: #e1f0ff;
            transform: translateY(-2px);
        }

        /* 自定义提示框 - 居中版本 */
        .custom-alert {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) scale(0.8);
            opacity: 0;
            visibility: hidden;
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.2);
            z-index: 9999;
            max-width: 350px;
            width: 90%;
            transition: all 0.3s ease;
        }

        .custom-alert.show {
            transform: translate(-50%, -50%) scale(1);
            opacity: 1;
            visibility: visible;
        }

        .custom-alert.alert-success {
            border-left: 5px solid var(--success);
        }

        .custom-alert.alert-error {
            border-left: 5px solid var(--primary-color);
        }

        .alert-header {
            display: flex;
            align-items: center;
            padding: 15px 20px;
            border-bottom: 1px solid #eee;
        }

        .alert-header i {
            margin-right: 10px;
            font-size: 1.2rem;
        }

        .alert-close {
            margin-left: auto;
            background: none;
            border: none;
            cursor: pointer;
            color: #999;
            font-size: 1.2rem;
        }

        .alert-body {
            padding: 15px 20px;
        }

        /* 加载状态 */
        .loading-overlay {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(255, 255, 255, 0.8);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 1000;
            border-radius: 16px;
        }

        .loading-spinner {
            width: 50px;
            height: 50px;
            border: 3px solid var(--border);
            border-top-color: var(--secondary-color);
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* 响应式设计 */
        @media (max-width: 1200px) {
            .credit-overview {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 992px) {
            .dashboard-container {
                flex-direction: column;
            }
            .sidebar {
                width: 100%;
                height: auto;
            }
            .sidebar-nav {
                display: flex;
                overflow-x: auto;
                padding: 10px 0;
            }
            .nav-item {
                flex-shrink: 0;
                margin-bottom: 0;
            }
            .nav-link {
                border-left: none;
                border-bottom: 3px solid transparent;
                padding: 10px 15px;
            }
            .nav-link:hover, .nav-link.active {
                border-left-color: transparent;
                border-bottom-color: var(--success);
            }
            .filter-bar {
                flex-direction: column;
                align-items: stretch;
            }
            .search-box {
                min-width: 100%;
            }
            .header {
                padding: 20px 15px;
            }
            .back-btn, .action-buttons {
                position: static;
                transform: none;
                margin-top: 10px;
            }
            .action-buttons {
                justify-content: center;
            }
            .results-count {
                margin-left: 0;
                width: 100%;
                justify-content: center;
            }
            .credit-overview {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .topbar {
                padding: 15px 20px;
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            .user-info {
                width: 100%;
                justify-content: space-between;
            }
            .content-area {
                padding: 20px;
            }
            .filter-bar {
                padding: 15px;
            }
            .date-filter {
                width: 100%;
                justify-content: space-between;
            }
            .date-filter input {
                flex: 1;
                min-width: 120px;
            }
            .pagination-container {
                flex-direction: column;
                gap: 15px;
            }
            .pagination-controls {
                flex-wrap: wrap;
                justify-content: center;
            }
            .credit-table th,
            .credit-table td {
                padding: 10px 8px;
                font-size: 0.9em;
            }

            /* 移动端头像上传样式 */
            .avatar-preview {
                width: 140px;
                height: 140px;
            }
            .avatar-upload-btn {
                width: 180px;
                padding: 10px 20px;
            }
        }

        @media (max-width: 576px) {
            .header h1 {
                font-size: 1.5rem;
            }
            .card-value {
                font-size: 1.5rem;
            }
            .action-btn {
                padding: 6px 12px;
                font-size: 0.9em;
            }
            .filter-options {
                justify-content: center;
            }
            .page-numbers {
                display: none;
            }
        }
    </style>
</head>
<body>
<div class="dashboard-container">
    <!-- 侧边栏 -->
    <div class="sidebar">
        <div class="sidebar-header">
            <div class="logo">
                <i class="fas fa-camera-retro"></i>
                <span>浮光艺约</span>
            </div>
        </div>
        <div class="sidebar-nav">
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/merchant/toMerchantMain" class="nav-link" data-section="dashboard">
                    <i class="fas fa-home"></i>
                    <span>商户中心</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="#" class="nav-link collapsible" data-target="package-submenu">
                    <i class="fas fa-edit"></i>
                    <span>套餐管理</span>
                    <i class="fas fa-chevron-down ms-auto toggle-icon"></i>
                </a>
                <ul id="package-submenu" class="submenu">
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/merchant/toAddPackeage">
                            <i class="fas fa-plus-circle me-2"></i> 套餐创建
                        </a>
                    </li>
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/merchant/toUpdatePackage">
                            <i class="fas fa-edit me-2"></i> 套餐上下架与编辑
                        </a>
                    </li>
                </ul>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/appointment/showMerchantAappointment" class="nav-link">
                    <i class="fas fa-calendar-check"></i>
                    <span>预约管理</span>
                </a>
            </div>

            <div class="nav-item">
                <a href="#" class="nav-link collapsible" data-target="photo-submenu">
                    <i class="fas fa-cloud-upload-alt"></i>
                    <span>选片与后期</span>
                    <i class="fas fa-chevron-down ms-auto toggle-icon"></i>
                </a>
                <ul id="photo-submenu" class="submenu">
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/photos/toUploadOriginalPhotos">
                            <i class="fas fa-cloud-upload-alt me-2"></i> 原片上传
                        </a>
                    </li>
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/photos/download">
                            <i class="fas fa-check-double me-2"></i> 选片处理
                        </a>
                    </li>
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/messages/chatList">
                            <i class="fas fa-comments me-2"></i> 后期需求
                        </a>
                    </li>
                    <li>
                        <a class="submenu-link" href="${pageContext.request.contextPath}/photos/toMerchantFinalPhotos">
                            <i class="fas fa-file-export me-2"></i> 成片交付
                        </a>
                    </li>
                </ul>
            </div>

            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/merchant/toMerchantCreditManagement" class="nav-link active">
                    <i class="fas fa-coins"></i>
                    <span>积分管理</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/merchant/toMerchantSetting" class="nav-link">
                    <i class="fas fa-cog"></i>
                    <span>店铺设置</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="${pageContext.request.contextPath}/merchant/logout" class="nav-link">
                    <i class="fas fa-sign-out-alt"></i>
                    <span>退出登录</span>
                </a>
            </div>
        </div>
    </div>

    <!-- 主内容区域 -->
    <div class="main-content">
        <!-- 顶部栏 -->
        <div class="topbar">
            <div class="page-title">
                <h1>积分管理</h1>
                <p>管理您的积分收入与支出记录</p>
            </div>
            <div class="user-info">
                <div class="user-details">
                    <span class="user-name">${sessionScope.m.merchantName_zjp}</span>
                    <span class="user-role">商户账号</span>
                </div>
                <div class="credit-badge">
                    积分: ${m.credit_zjp}
                </div>
                <img src="${empty sessionScope.m.avatarUrl_zjp ? '/img/photo119.jpg' : sessionScope.m.avatarUrl_zjp}"
                     alt="商家头像"
                     class="user-avatar"
                     id="userAvatar"
                     data-bs-toggle="modal"
                     data-bs-target="#avatarUploadModal">
            </div>
        </div>

        <!-- 内容区域 -->
        <div class="content-area">
            <!-- 积分管理页面 -->
            <div class="credit-container">
                <!-- 页面头部 -->
                <div class="header">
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

                <!-- 积分概览卡片 -->
                <div class="credit-overview">
                    <div class="overview-card total">
                        <div class="card-header">
                            <i class="fas fa-database"></i>
                            <h3>总积分余额</h3>
                        </div>
                        <div class="card-value" id="totalCreditDisplay">¥ 0.00</div>
                        <div class="card-footer">
                            <i class="fas fa-info-circle"></i>
                            <span>当前可用积分</span>
                        </div>
                    </div>

                    <div class="overview-card income">
                        <div class="card-header">
                            <i class="fas fa-arrow-up"></i>
                            <h3>总收入</h3>
                        </div>
                        <div class="card-value" id="incomeTotal">¥ 0.00</div>
                        <div class="card-footer">
                            <i class="fas fa-chart-line"></i>
                            <span>累计收入金额</span>
                        </div>
                    </div>

                    <div class="overview-card expense">
                        <div class="card-header">
                            <i class="fas fa-arrow-down"></i>
                            <h3>总支出</h3>
                        </div>
                        <div class="card-value" id="expenseTotal">¥ 0.00</div>
                        <div class="card-footer">
                            <i class="fas fa-chart-line"></i>
                            <span>累计支出金额</span>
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
                        <label><i class="far fa-calendar-alt"></i></label>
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
                <div class="table-container">
                    <div class="loading-overlay" id="tableLoading" style="display: none;">
                        <div class="loading-spinner"></div>
                    </div>

                    <table class="table credit-table">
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
                                data-type="${credit.creditsType_zjp == 'user_to_merchant' ? 'income' : 'expense'}"
                                data-time="${credit.createdTime_zjp}"
                                data-appointment="${credit.appointmentId_zjp}"
                                data-reason="${credit.reason_zjp}">
                                <td class="index-cell">${status.index + 1}</td>
                                <td><strong>#${credit.appointmentId_zjp}</strong></td>
                                <td>
                                    <span class="credit-type-badge ${credit.creditsType_zjp == 'user_to_merchant' ? 'badge-income' : 'badge-expense'}">
                                        <c:choose>
                                            <c:when test="${credit.creditsType_zjp == 'user_to_merchant'}">
                                                <i class="fas fa-arrow-up me-1"></i>收入
                                            </c:when>
                                            <c:when test="${credit.creditsType_zjp == 'merchant_to_user'}">
                                                <i class="fas fa-arrow-down me-1"></i>支出
                                            </c:when>
                                            <c:otherwise>
                                                ${credit.creditsType_zjp}
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </td>
                                <td class="amount-cell ${credit.creditsType_zjp == 'user_to_merchant' ? 'amount-income' : 'amount-expense'}">
                                    ¥ ${credit.amount_zjp}
                                </td>
                                <td class="reason-cell" title="${credit.reason_zjp}">${credit.reason_zjp}</td>
                                <td class="time-cell">${credit.createdTime_zjp}</td>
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
                            <option value="20">20</option>
                            <option value="50" selected>50</option>
                            <option value="100">100</option>
                            <option value="200">200</option>
                        </select>
                        <span>条</span>
                    </div>
                </div>
            </div>
        </div>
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
                    <img id="avatarPreview" src="${empty sessionScope.m.avatarUrl_zjp ? '/img/photo119.jpg' : sessionScope.m.avatarUrl_zjp}" alt="头像预览" class="avatar-preview">

                    <label for="avatarInput" class="avatar-upload-btn">
                        <i class="fas fa-upload me-2"></i>选择图片
                    </label>
                    <input type="file" id="avatarInput" accept="image/*" style="display: none;">

                    <div class="avatar-upload-info">
                        支持 JPG、PNG 格式，文件大小不超过 2MB
                    </div>

                    <div class="progress d-none" id="uploadProgress" style="height: 10px; margin-top: 15px; width: 100%;">
                        <div class="progress-bar" role="progressbar" style="width: 0%; background-color: var(--primary-color);"></div>
                    </div>

                    <div class="upload-status" id="uploadStatus"></div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal" style="background: var(--gray); border: none; padding: 8px 16px; border-radius: 6px;">取消</button>
                <button type="button" class="btn btn-primary" id="uploadAvatarBtn" style="background: var(--primary-color); border: none; padding: 8px 16px; border-radius: 6px;">上传头像</button>
            </div>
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
    let allRows = [];
    let currentPage = 1;
    let rowsPerPage = 50;
    let totalPages = 1;

    $(document).ready(function () {
        // 存储原始数据用于过滤和分页
        allRows = $('.credit-row').toArray();

        // 初始化数据
        initializeData();

        // 初始化分页
        initPagination();

        // 初始化搜索和过滤功能（放在分页初始化之后）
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

        // 存储原始数据用于过滤
        allRows = $('.credit-row').toArray();

        // 侧边栏折叠菜单逻辑
        const collapsibleLinks = document.querySelectorAll('.collapsible');
        collapsibleLinks.forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                const targetId = this.getAttribute('data-target');
                const submenu = document.getElementById(targetId);
                const isExpanded = this.classList.contains('expanded');

                // 收起所有其他菜单
                collapsibleLinks.forEach(other => {
                    if (other !== this) {
                        other.classList.remove('expanded');
                        const otherSub = document.getElementById(other.getAttribute('data-target'));
                        if (otherSub) otherSub.classList.remove('expanded');
                    }
                });

                // 切换当前菜单
                if (isExpanded) {
                    this.classList.remove('expanded');
                    submenu.classList.remove('expanded');
                } else {
                    this.classList.add('expanded');
                    submenu.classList.add('expanded');
                }
            });
        });

        // 头像上传功能
        const avatarInput = document.getElementById('avatarInput');
        const avatarPreview = document.getElementById('avatarPreview');
        const uploadBtn = document.getElementById('uploadAvatarBtn');
        const uploadStatus = document.getElementById('uploadStatus');
        const uploadProgress = document.getElementById('uploadProgress');

        // 点击头像预览
        avatarInput.addEventListener('change', function(e) {
            const file = e.target.files[0];
            if (file) {
                if (file.size > 2 * 1024 * 1024) {
                    uploadStatus.textContent = '图片大小不能超过2MB';
                    uploadStatus.className = 'upload-status error';
                    return;
                }

                if (!file.type.startsWith('image/')) {
                    uploadStatus.textContent = '请选择图片文件';
                    uploadStatus.className = 'upload-status error';
                    return;
                }

                const reader = new FileReader();
                reader.onload = function(e) {
                    avatarPreview.src = e.target.result;
                    uploadStatus.textContent = '图片已选择，点击上传按钮进行上传';
                    uploadStatus.className = 'upload-status info';
                };
                reader.readAsDataURL(file);
            }
        });

        // 上传头像
        uploadBtn.addEventListener('click', function() {
            const file = avatarInput.files[0];
            if (!file) {
                uploadStatus.textContent = '请先选择图片';
                uploadStatus.className = 'upload-status error';
                return;
            }

            const formData = new FormData();
            formData.append('avatar', file);

            uploadProgress.classList.remove('d-none');
            uploadStatus.textContent = '上传中...';
            uploadStatus.className = 'upload-status info';

            const xhr = new XMLHttpRequest();

            // 上传进度
            xhr.upload.addEventListener('progress', function(e) {
                if (e.lengthComputable) {
                    const percentComplete = (e.loaded / e.total) * 100;
                    uploadProgress.querySelector('.progress-bar').style.width = percentComplete + '%';
                }
            });

            // 上传完成
            xhr.addEventListener('load', function() {
                if (xhr.status === 200) {
                    const response = JSON.parse(xhr.responseText);
                    if (response.success) {
                        uploadStatus.textContent = response.message;
                        uploadStatus.className = 'upload-status success';

                        // 更新页面上的头像
                        document.getElementById('userAvatar').src = response.avatarUrl;

                        // 3秒后关闭模态框
                        setTimeout(function() {
                            const modal = bootstrap.Modal.getInstance(document.getElementById('avatarUploadModal'));
                            modal.hide();
                        }, 2000);
                    } else {
                        uploadStatus.textContent = response.message;
                        uploadStatus.className = 'upload-status error';
                    }
                } else {
                    uploadStatus.textContent = '上传失败，请重试';
                    uploadStatus.className = 'upload-status error';
                }

                uploadProgress.classList.add('d-none');
            });

            // 上传错误
            xhr.addEventListener('error', function() {
                uploadStatus.textContent = '上传出错，请重试';
                uploadStatus.className = 'upload-status error';
                uploadProgress.classList.add('d-none');
            });

            xhr.open('POST', '${pageContext.request.contextPath}/merchant/uploadAvatar');
            xhr.send(formData);
        });
    });

    function initializeData() {
        // 计算总积分
        calculateTotalCredit();

        // 更新分页信息
        updatePaginationInfo();
    }

    function calculateTotalCredit() {
        // 直接使用后端传入的总积分（这才是真实余额）
        const totalCredit = parseFloat('${m.credit_zjp}') || 0;
        $('#totalCreditDisplay').text('¥ ' + totalCredit.toFixed(2));

        // 计算收入/支出总额（用于统计）- 计算所有行，不仅仅是过滤后的
        let incomeTotal = 0;
        let expenseTotal = 0;

        // 使用所有原始行计算总额
        $('.credit-row').each(function () {
            const type = $(this).data('type');
            const amountText = $(this).find('.amount-cell').text().replace('¥', '').trim();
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

        // 隐藏所有原始行
        $('.credit-row').hide();

        // 显示当前页的过滤后行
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
        // 存储所有行的原始数组（不要修改）
        const allOriginalRows = $('.credit-row').toArray();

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

                // 更新过滤后的行数据，但不修改原始allRows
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
            }, 100);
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
            url: '${pageContext.request.contextPath}/merchant/addCredit',
            type: 'POST',
            data: {
                amount: amount,
                reason: '商家充值'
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
            url: '${pageContext.request.contextPath}/merchant/subtractCredit',
            type: 'POST',
            data: {
                amount: amount,
                reason: '商家提现'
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