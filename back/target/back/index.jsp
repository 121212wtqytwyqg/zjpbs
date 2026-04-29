<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>浮光艺约 - 用户登录</title>
    <style>
        :root {
            --primary-color: #FF9E9E; /* 柔和的粉色 */
            --secondary-color: #A0E7E5; /* 清新的薄荷绿 */
            --accent-color: #B5EAEA; /* 浅蓝色 */
            --success-color: #BFF6C3; /* 浅绿色 */
            --warning-color: #FFDBA4; /* 柔和的橙色 */
            --light-color: #FDF6F0; /* 温暖的浅米色 */
            --dark-color: #6B7280; /* 柔和的灰色 */
            --border-radius: 16px;
            --box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            --transition: all 0.3s ease;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', 'PingFang SC', 'Microsoft YaHei', sans-serif;
            background: linear-gradient(135deg, #FFE6E6 0%, #E1F7F5 50%, #FFF6E9 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            color: var(--dark-color);
        }

        .login-container {
            width: 100%;
            max-width: 480px;
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            padding: 40px;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
            transition: var(--transition);
            position: relative;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.5);
        }

        .login-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 6px;
            background: linear-gradient(to right, var(--primary-color), var(--secondary-color), var(--accent-color));
        }

        .login-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.08);
        }

        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .login-header h2 {
            color: var(--primary-color);
            font-size: 36px;
            font-weight: 700;
            margin-bottom: 8px;
            background: linear-gradient(to right, var(--primary-color), var(--secondary-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .login-header p {
            color: var(--dark-color);
            font-size: 16px;
            margin-top: 5px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: var(--dark-color);
            font-size: 14px;
        }

        .form-group input[type="text"],
        .form-group input[type="userName"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #F0F0F0;
            border-radius: var(--border-radius);
            font-size: 15px;
            transition: var(--transition);
            background-color: #FFFFFF;
        }

        .form-group input[type="text"]:focus,
        .form-group input[type="userName"]:focus,
        .form-group input[type="password"]:focus {
            border-color: var(--accent-color);
            outline: none;
            box-shadow: 0 0 0 3px rgba(176, 234, 234, 0.3);
        }

        .captcha-container {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            gap: 10px;
        }

        .captcha-container input {
            flex: 1;
            padding: 14px 16px;
            border: 2px solid #F0F0F0;
            border-radius: var(--border-radius);
            font-size: 15px;
            transition: var(--transition);
            background-color: #FFFFFF;
        }

        .captcha-container input:focus {
            border-color: var(--accent-color);
            outline: none;
            box-shadow: 0 0 0 3px rgba(176, 234, 234, 0.3);
        }

        .captcha-images {
            display: flex;
            cursor: pointer;
            background: #FFFFFF;
            padding: 8px;
            border-radius: var(--border-radius);
            transition: var(--transition);
            border: 2px solid transparent;
        }

        .captcha-images:hover {
            background: #F0F0F0;
            border-color: var(--accent-color);
        }

        .captcha-images img {
            height: 40px;
            margin: 0 2px;
        }

        .btn-container {
            display: flex;
            justify-content: space-between;
            margin-top: 30px;
            gap: 12px;
        }

        .btn-container input, .btn-container a {
            padding: 14px 20px;
            border-radius: var(--border-radius);
            font-weight: 600;
            font-size: 15px;
            cursor: pointer;
            transition: var(--transition);
            text-align: center;
            text-decoration: none;
            flex: 1;
        }

        .btn-container input[type="submit"] {
            background: linear-gradient(to right, var(--primary-color), var(--secondary-color));
            color: white;
            border: none;
        }

        .btn-container input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 7px 14px rgba(160, 231, 229, 0.4);
        }

        .btn-container input[type="reset"] {
            background: var(--light-color);
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
        }

        .btn-container input[type="reset"]:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-2px);
        }

        .btn-container a {
            background: var(--light-color);
            color: var(--secondary-color);
            border: 2px solid var(--secondary-color);
        }

        .btn-container a:hover {
            background: var(--secondary-color);
            color: white;
            transform: translateY(-2px);
        }
        /* 模态框样式 */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.3);
            z-index: 1000;
            justify-content: center;
            align-items: center;
            backdrop-filter: blur(5px);
        }

        .modal-content {
            background-color: white;
            padding: 30px;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
            max-width: 400px;
            width: 90%;
            text-align: center;
            position: relative;
            animation: modalFadeIn 0.3s;
        }

        @keyframes modalFadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .modal-icon {
            font-size: 48px;
            margin-bottom: 15px;
        }

        .modal-title {
            font-size: 22px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .modal-message {
            margin-bottom: 20px;
            color: var(--dark-color);
            line-height: 1.5;
        }

        .modal-close {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: var(--border-radius);
            cursor: pointer;
            font-weight: 600;
            transition: var(--transition);
        }

        .modal-close:hover {
            background: var(--secondary-color);
            transform: translateY(-2px);
        }

        .error .modal-icon {
            color: var(--primary-color);
        }

        .success .modal-icon {
            color: var(--success-color);
        }

        .system-name {
            font-size: 14px;
            color: var(--primary-color);
            font-weight: 600;
            margin-top: 5px;
        }
    </style>
</head>
<body>
<div class="login-container">
    <div class="login-header">
        <h2>浮光艺约</h2>
        <p>欢迎回来，请登录您的账户</p>
    </div>

    <form id="loginForm" name="form_zjp" method="post" onsubmit="return checkForm(this)">
        <div class="form-group">
            <label for="userName_zjp">用户名</label>
            <input id="userName_zjp" name="userName_zjp" type="userName" value="${userName_zjp}" placeholder="请输入用户名">
        </div>

        <div class="form-group">
            <label for="pwd_zjp">密码</label>
            <input id="pwd_zjp" name="pwd_zjp" type="password" placeholder="请输入密码">
        </div>

        <div class="form-group">
            <label>验证码</label>
            <div class="captcha-container">
                <input name="code_zjp" placeholder="请输入验证码">
                <div class="captcha-images" onclick="generateCode()" title="点击更换验证码">
                    <input id="code2_zjp" type="hidden">
                    <img id="numA_zjp" src="">
                    <img id="numB_zjp" src="">
                    <img id="numC_zjp" src="">
                    <img id="numD_zjp" src="">
                </div>
            </div>
        </div>

        <div class="btn-container">
            <input type="submit" name="btn1_zjp" value="登录">
            <input type="reset" name="btn2_zjp" value="重置">
            <a href="${pageContext.request.contextPath}/user/toReg">注册</a>
        </div>
    </form>
</div>

<!-- 模态框 -->
<div id="errorModal" class="modal">
    <div class="modal-content error">
        <div class="modal-icon">⚠️</div>
        <div class="modal-title">登录失败</div>
        <div class="modal-message" id="errorMessage">用户名或密码错误，请重试</div>
        <button class="modal-close" onclick="closeModal()">确定</button>
    </div>
</div>

<script type="text/javascript">
    // 生成验证码
    function generateCode() {
        var x = parseInt(Math.random()*9000+1000)
        var numA_zjp = parseInt(x/1000)
        var numB_zjp = parseInt(x/100%10)
        var numC_zjp = parseInt(x/10%10)
        var numD_zjp = parseInt(x%10)

        document.getElementById("numA_zjp").src = '${pageContext.request.contextPath}/num/'+numA_zjp+'.gif';
        document.getElementById("numB_zjp").src = '${pageContext.request.contextPath}/num/'+numB_zjp+'.gif';
        document.getElementById("numC_zjp").src = '${pageContext.request.contextPath}/num/'+numC_zjp+'.gif';
        document.getElementById("numD_zjp").src = '${pageContext.request.contextPath}/num/'+numD_zjp+'.gif';

        document.getElementById("code2_zjp").value = x;
    }

    // 显示错误模态框
    function showErrorModal(message) {
        document.getElementById('errorMessage').textContent = message;
        document.getElementById('errorModal').style.display = 'flex';
    }

    // 关闭模态框
    function closeModal() {
        document.getElementById('errorModal').style.display = 'none';
    }

    // 表单验证
    function checkForm(form) {
        if(form.userName_zjp.value === "") {
            showErrorModal("用户名不能为空");
            form.userName_zjp.focus();
            return false;
        }
        if(form.pwd_zjp.value === "") {
            showErrorModal("密码不能为空");
            form.pwd_zjp.focus();
            return false;
        }
        if(form.code_zjp.value === "") {
            showErrorModal("验证码不能为空");
            form.code_zjp.focus();
            return false;
        }
        if(form.code_zjp.value !== form.code2_zjp.value) {
            showErrorModal("验证码不正确");
            form.code_zjp.focus();
            generateCode();
            return false;
        }

        // 设置统一的登录接口
        form.action = "${pageContext.request.contextPath}/user/login";

        // 使用AJAX提交表单，以便处理登录失败的情况
        submitForm(form);
        return false; // 阻止默认表单提交
    }

    // AJAX提交表单
    function submitForm(form) {
        var xhr = new XMLHttpRequest();
        var formData = new FormData(form);

        xhr.open("POST", form.action, true);

        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4) {
                if (xhr.status === 200) {
                    try {
                        var response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            // 跳转到后端给的 redirectUrl
                            window.location.href = response.redirectUrl;
                        } else {
                            showErrorModal(response.message || "登录失败，请重试");
                            generateCode();
                        }
                    } catch (e) {
                        showErrorModal("服务器返回格式错误");
                        console.error("JSON 解析失败:", xhr.responseText);
                    }
                } else {
                    showErrorModal("网络错误，请稍后重试");
                    generateCode();
                }
            }
        };
        xhr.send(formData);
    }

    // 页面加载时生成验证码
    window.onload = function() {
        generateCode();
        // 点击模态框背景关闭模态框
        document.getElementById('errorModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeModal();
            }
        });
    };
</script>
</body>
</html>