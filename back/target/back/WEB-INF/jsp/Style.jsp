<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>风格管理</title>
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
            overflow: hidden;
        }

        .container {
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 280px;
            background: linear-gradient(135deg, var(--primary), var(--accent3));
            color: white;
            padding: 20px 0;
            box-shadow: 2px 0 15px rgba(0, 0, 0, 0.1);
            z-index: 100;
            position: fixed;
            height: 100vh;
            overflow-y: auto;
            left: 0;
            top: 0;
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

        .main-content {
            flex: 1;
            padding: 25px;
            margin-left: 280px;
            width: calc(100% - 280px);
            height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--light-gray);
            background-color: #F5F7FB;
            position: sticky;
            top: 0;
            z-index: 99;
            padding: 25px 0 20px;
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

        .content-area {
            flex: 1;
            overflow-y: auto;
            padding-right: 10px;
        }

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

        .action-btns {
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
            text-decoration: none;
        }

        .edit-btn {
            background-color: rgba(78, 205, 196, 0.15);
            color: #007A74;
        }

        .edit-btn:hover {
            background-color: var(--success);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 6px rgba(78, 205, 196, 0.3);
        }

        .form-container {
            margin-top: 30px;
            padding: 25px;
            border-radius: 12px;
            background-color: white;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.05);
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

        textarea.form-control {
            height: 100px;
            resize: vertical;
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

        .modal-footer {
            padding: 18px 25px;
            background-color: #f8f9fa;
            display: flex;
            justify-content: flex-end;
            gap: 12px;
        }

        .success-modal {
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

        .success-icon {
            color: var(--success);
            font-size: 50px;
            margin-bottom: 15px;
        }

        @media (max-width: 1200px) {
            .sidebar {
                width: 240px;
            }
            .main-content {
                margin-left: 240px;
                width: calc(100% - 240px);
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

            .main-content {
                margin-left: 0;
                width: 100%;
            }

            .nav-links {
                display: flex;
                overflow-x: auto;
            }

            .nav-links li {
                flex: 1;
                min-width: 140px;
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

            .action-btns {
                flex-direction: column;
            }
        }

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

        .table-responsive {
            overflow-x: auto;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .fade-in {
            animation: fadeIn 0.5s ease-in;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="container">
    <div class="sidebar">
        <div class="sidebar-header">
            <h2><i class="fas fa-cogs"></i> 管理员控制台</h2>
        </div>
        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/admin/toMain"><i class="fas fa-users"></i> 商家管理</a></li>
            <li><a href="${pageContext.request.contextPath}/style/styleList" class="active"><i class="fas fa-palette"></i> 风格管理</a></li>
            <li><a href="${pageContext.request.contextPath}/admin/logout"><i class="fas fa-sign-out-alt"></i> 退出登录</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="header">
            <h1>风格管理</h1>
            <a href="${pageContext.request.contextPath}/admin/logout" class="logout-btn">
                <i class="fas fa-sign-out-alt"></i> 退出登录
            </a>
        </div>

        <div class="content-area">
            <div class="card">
                <div class="card-header">
                    <h2>风格列表</h2>
                </div>

                <c:if test="${empty styleList}">
                    <div class="empty-data">
                        <i class="fas fa-inbox"></i>
                        <p>没有获取到风格数据！</p>
                    </div>
                </c:if>

                <c:if test="${not empty styleList}">
                    <div class="table-responsive">
                        <table>
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>风格名称</th>
                                <th>风格描述</th>
                                <th>创建时间</th>
                                <th>操作</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach items="${styleList}" var="style">
                                <tr>
                                    <td>${style.styleId_zjp}</td>
                                    <td>${style.styleName_zjp}</td>
                                    <td>${style.description_zjp}</td>
                                    <td>${style.createdTime_zjp}</td>
                                    <td class="action-btns">
                                        <a href="#" class="action-btn edit-btn" onclick="showEditModal(${style.styleId_zjp}, '${style.styleName_zjp}', '${style.description_zjp}', '${style.createdTime_zjp}')">
                                            <i class="fas fa-edit"></i> 编辑
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:if>
            </div>

            <div class="form-container">
                <h2>添加新风格</h2>
                <form id="add-form" action="${pageContext.request.contextPath}/style/addStyle" method="post">
                    <div class="form-group">
                        <label for="add_styleName_zjp">风格名称：</label>
                        <input type="text" id="add_styleName_zjp" name="styleName_zjp" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label for="add_description_zjp">风格描述：</label>
                        <textarea id="add_description_zjp" name="description_zjp" class="form-control"></textarea>
                    </div>
                    <div class="form-group">
                        <button type="submit" class="btn btn-primary">添加风格</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<div id="editModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>编辑风格</h3>
            <span class="close" onclick="closeModal()">&times;</span>
        </div>
        <form id="edit-form" action="${pageContext.request.contextPath}/style/updateStyle" method="post">
            <div class="modal-body">
                <input type="hidden" id="edit_styleId_zjp" name="styleId_zjp" value="">
                <div class="form-group">
                    <label for="edit_styleName_zjp">风格名称：</label>
                    <input type="text" id="edit_styleName_zjp" name="styleName_zjp" class="form-control" required>
                </div>
                <div class="form-group">
                    <label for="edit_description_zjp">风格描述：</label>
                    <textarea id="edit_description_zjp" name="description_zjp" class="form-control"></textarea>
                </div>
            </div>
            <div class="modal-footer">
                <button type="submit" class="btn btn-primary">更新风格</button>
                <button type="button" class="btn btn-secondary" onclick="closeModal()">取消</button>
            </div>
        </form>
    </div>
</div>

<div id="successModal" class="success-modal">
    <div class="success-modal-content">
        <div class="success-icon">
            <i class="fas fa-check-circle"></i>
        </div>
        <h3 id="successMessage">操作成功</h3>
        <button onclick="closeSuccessModal()" class="btn btn-primary">确定</button>
    </div>
</div>

<script>
    const modal = document.getElementById("editModal");

    function showEditModal(id, name, description, createdTime) {
        document.getElementById("edit_styleId_zjp").value = id;
        document.getElementById("edit_styleName_zjp").value = name;
        document.getElementById("edit_description_zjp").value = description;
        modal.style.display = "block";
    }

    function closeModal() {
        modal.style.display = "none";
    }

    function showSuccessModal(message) {
        document.getElementById("successMessage").textContent = message;
        document.getElementById("successModal").style.display = "block";
    }

    function closeSuccessModal() {
        document.getElementById("successModal").style.display = "none";
    }

    window.onclick = function(event) {
        if (event.target == modal) {
            closeModal();
        }
        if (event.target == document.getElementById("successModal")) {
            closeSuccessModal();
        }
    }

    document.getElementById("add-form").addEventListener("submit", function(e) {
        e.preventDefault();
        const form = this;
        const formData = new FormData(form);

        fetch(form.action, {
            method: 'POST',
            body: formData
        })
            .then(response => {
                if(response.ok) {
                    showSuccessModal("添加风格成功");
                    form.reset();
                    setTimeout(() => {
                        window.location.reload();
                    }, 1500);
                } else {
                    alert("添加失败，请重试");
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert("发生错误: " + error.message);
            });
    });

    document.getElementById("edit-form").addEventListener("submit", function(e) {
        e.preventDefault();
        const form = this;
        const formData = new FormData(form);

        fetch(form.action, {
            method: 'POST',
            body: formData
        })
            .then(response => {
                if(response.ok) {
                    showSuccessModal("更新风格成功");
                    closeModal();
                    setTimeout(() => {
                        window.location.reload();
                    }, 1500);
                } else {
                    alert("更新失败，请重试");
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert("发生错误: " + error.message);
            });
    });
</script>
</body>
</html>