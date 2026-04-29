<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>商家管理</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        select {
            padding: 5px;
        }
        button {
            padding: 5px 10px;
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
        .view-license {
            padding: 5px 10px;
            background-color: #2196F3;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            display: inline-block;
        }
        .view-license:hover {
            background-color: #0b7dda;
        }
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.8);
        }
        .modal-content {
            margin: auto;
            display: block;
            max-width: 90%;
            max-height: 90%;
            margin-top: 50px;
        }
        .close {
            position: absolute;
            top: 15px;
            right: 35px;
            color: #f1f1f1;
            font-size: 40px;
            font-weight: bold;
            transition: 0.3s;
        }
        .close:hover,
        .close:focus {
            color: #bbb;
            text-decoration: none;
            cursor: pointer;
        }
        .btn-return {
            background-color: #f44336;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-bottom: 20px;
            text-decoration: none;
            display: inline-block;
        }
        .btn-return:hover {
            background-color: #d32f2f;
        }
        .success-modal-content button {
            background-color: #4CAF50;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-top: 15px;
        }
    </style>
</head>
<body>
<a href="${pageContext.request.contextPath}/admin/toMain" class="btn-return">返回管理主页</a>
<h1>商家信息列表</h1>
<c:if test="${empty m}">
    <p style="color:red;">没有获取到商家数据！</p>
</c:if>
<table>
    <thead>
    <tr>
        <th>商家ID</th>
        <th>商家名称</th>
        <th>电话</th>
        <th>性别</th>
        <th>店铺名称</th>
        <th>省份</th>
        <th>城市</th>
        <th>区县</th>
        <th>详细地址</th>
        <th>营业时间</th>
        <th>营业执照</th>
        <th>状态</th>
        <th>创建时间</th>
        <th>操作</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${m}" var="merchant_zjp">
        <tr>
            <td>${merchant_zjp.merchantId_zjp}</td>
            <td>${merchant_zjp.merchantName_zjp}</td>
            <td>${merchant_zjp.phone_zjp}</td>
            <td>${merchant_zjp.gender_zjp}</td>
            <td>${merchant_zjp.shopName_zjp}</td>
            <td>${merchant_zjp.province_zjp}</td>
            <td>${merchant_zjp.city_zjp}</td>
            <td>${merchant_zjp.district_zjp}</td>
            <td>${merchant_zjp.address_zjp}</td>
            <td>${merchant_zjp.businessHours_zjp}</td>
            <td>
                <c:if test="${not empty merchant_zjp.businessLicense_zjp}">
                    <a href="#" class="view-license"
                       onclick="showLicense('${pageContext.request.contextPath}/${merchant_zjp.businessLicense_zjp}')">
                        查看营业执照
                    </a>
                </c:if>
                <c:if test="${empty merchant_zjp.businessLicense_zjp}">
                    无
                </c:if>
            </td>
            <td>
                <form id="statusForm_${merchant_zjp.merchantId_zjp}" action="${pageContext.request.contextPath}/admin/updateStatus" method="post" onsubmit="submitStatusForm(this); return false;">
                    <input type="hidden" name="merchantId" value="${merchant_zjp.merchantId_zjp}">
                    <select name="status">
                        <option value="待处理" ${merchant_zjp.status_zjp == '待处理' ? 'selected' : ''}>待处理</option>
                        <option value="审核通过" ${merchant_zjp.status_zjp == '审核通过' ? 'selected' : ''}>审核通过</option>
                        <option value="未通过" ${merchant_zjp.status_zjp == '未通过' ? 'selected' : ''}>未通过</option>
                    </select>
                    <button type="submit">更新</button>
                </form>
            </td>
            <td>${merchant_zjp.createdTime_zjp}</td>
            <td>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

<!-- 营业执照查看模态框 -->
<div id="licenseModal" class="modal">
    <span class="close" onclick="document.getElementById('licenseModal').style.display='none'">&times;</span>
    <img class="modal-content" id="licenseImage">
</div>
<!-- 添加成功提示模态框 -->
<div id="successModal" class="modal">
    <div class="modal-content" style="background-color:#fefefe;margin:15% auto;padding:20px;width:30%;text-align:center;">
        <span class="close" onclick="document.getElementById('successModal').style.display='none'">&times;</span>
        <h3>操作成功</h3>
        <p>商家状态已更新成功！</p>
        <button onclick="document.getElementById('successModal').style.display='none'">确定</button>
    </div>
</div>
<script>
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
    // 检查URL参数，如果有success参数则显示成功弹窗
    window.onload = function() {
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.has('success')) {
            document.getElementById('successModal').style.display = 'block';
        }
    };

    // 添加AJAX提交函数
    function submitStatusForm(form) {
        fetch(form.action, {
            method: 'POST',
            body: new URLSearchParams(new FormData(form))
        })
            .then(response => {
                if (response.ok) {
                    // 显示成功弹窗
                    document.getElementById('successModal').style.display = 'block';
                    // 3秒后自动关闭弹窗
                    setTimeout(() => {
                        document.getElementById('successModal').style.display = 'none';
                        // 刷新页面以显示最新状态
                        window.location.reload();
                    }, 1500);
                }
            })
            .catch(error => {
                console.error('Error:', error);
            });
    }
</script>
</body>
</html>