<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>用户注册</title>
    <script type="text/javascript"
            src="${pageContext.request.contextPath}/js/jquery-3.7.1.min.js"></script>
    <!-- 引入高德地图API -->
    <script src="https://webapi.amap.com/maps?v=2.0&key=8bb817f193230a91c146fa19e5bc0faa"></script>
    <script src="https://webapi.amap.com/ui/1.1/main.js"></script>
    <style>
        :root {
            --primary-color: #4a6ee0;
            --secondary-color: #6c8ce6;
            --accent-color: #ff7b54;
            --danger-color: #e74c3c;
            --success-color: #2ecc71;
            --light-color: #f8f9fa;
            --dark-color: #2d3436;
            --border-radius: 8px;
            --box-shadow: 0 10px 25px rgba(0,0,0,0.08);
            --transition: all 0.3s ease;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .register-container {
            width: 100%;
            max-width: 900px;
            background: white;
            padding: 30px;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
            transition: var(--transition);
            position: relative;
            overflow: hidden;
        }

        .register-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
        }

        .register-header {
            text-align: center;
            margin-bottom: 25px;
        }

        .register-header h2 {
            color: var(--primary-color);
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .register-header p {
            color: #636e72;
            font-size: 14px;
        }

        .register-form {
            width: 100%;
        }

        .form-row {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
        }

        .form-group {
            flex: 1;
            margin-bottom: 0;
        }

        .form-group-full {
            width: 100%;
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            color: var(--dark-color);
            font-size: 13px;
        }

        .form-group input[type="text"],
        .form-group input[type="userName"],
        .form-group input[type="password"],
        .form-group input[type="tel"],
        .form-group input[type="time"],
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1.5px solid #e1e5e9;
            border-radius: var(--border-radius);
            font-size: 14px;
            transition: var(--transition);
            background-color: #f8f9fa;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: var(--primary-color);
            outline: none;
            box-shadow: 0 0 0 3px rgba(74, 110, 224, 0.15);
            background-color: white;
        }

        .address-group {
            display: flex;
            gap: 10px;
        }

        .address-group select {
            flex: 1;
        }

        .radio-group {
            display: flex;
            gap: 15px;
            margin-bottom: 10px;
            background: #f8f9fa;
            padding: 12px;
            border-radius: var(--border-radius);
            border: 1px solid #e9ecef;
        }

        .radio-option {
            display: flex;
            align-items: center;
            cursor: pointer;
        }

        .radio-option input[type="radio"] {
            margin-right: 6px;
            accent-color: var(--primary-color);
            width: 16px;
            height: 16px;
            cursor: pointer;
        }

        .btn-container {
            display: flex;
            justify-content: space-between;
            margin-top: 25px;
            gap: 12px;
        }
        .form-group textarea {
            min-height: 80px;
            resize: vertical;
        }
        .btn-container input, .btn-container a {
            padding: 12px 20px;
            border-radius: var(--border-radius);
            font-weight: 600;
            font-size: 14px;
            cursor: pointer;
            transition: var(--transition);
            text-align: center;
            flex: 1;
        }

        .btn-container input[type="submit"] {
            background: var(--primary-color);
            color: white;
            border: none;
        }

        .btn-container input[type="submit"]:hover {
            background: var(--secondary-color);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(74, 110, 224, 0.3);
        }

        .btn-container input[type="reset"] {
            background: white;
            color: var(--danger-color);
            border: 1.5px solid var(--danger-color);
        }

        .btn-container input[type="reset"]:hover {
            background: var(--danger-color);
            color: white;
            transform: translateY(-2px);
        }

        .btn-container a {
            background: white;
            color: var(--primary-color);
            border: 1.5px solid var(--primary-color);
            display: inline-block;
            text-decoration: none;
        }

        .btn-container a:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-2px);
        }

        .error-message {
            color: var(--danger-color);
            font-size: 11px;
            margin-top: 4px;
            display: block;
        }

        .success-message {
            color: var(--success-color);
            font-size: 11px;
            margin-top: 4px;
            display: block;
        }

        /* 商家特有字段的样式 - 默认隐藏 */
        .merchant-field {
            display: none;
        }

        .merchant-section {
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px dashed #ddd;
        }

        /* 简化的营业执照上传样式 */
        .license-upload {
            margin-top: 8px;
            position: relative;
        }

        .license-upload-label {
            display: block;
            padding: 10px 12px;
            background: #f8f9fa;
            border: 2px dashed #b2bec3;
            border-radius: var(--border-radius);
            text-align: center;
            cursor: pointer;
            transition: var(--transition);
            color: #636e72;
            font-weight: 500;
            font-size: 13px;
        }

        .license-upload-label:hover {
            background: #e9f7fe;
            border-color: var(--primary-color);
            color: var(--primary-color);
        }

        .license-upload-input {
            display: none;
        }

        .license-preview {
            margin-top: 12px;
            text-align: center;
            display: none;
            position: relative;
        }

        .license-preview img {
            max-width: 100%;
            max-height: 150px;
            border-radius: var(--border-radius);
            border: 1px solid #dfe6e9;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
            cursor: pointer;
            transition: transform 0.3s ease;
        }

        .license-preview img:hover {
            transform: scale(1.02);
        }

        .license-preview p {
            margin-top: 8px;
            font-size: 12px;
            color: #636e72;
        }

        /* 营业执照查看模态框 */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.8);
            animation: fadeIn 0.3s;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .modal-content {
            display: block;
            margin: auto;
            max-width: 90%;
            max-height: 90%;
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            border-radius: 5px;
            box-shadow: 0 5px 30px rgba(0,0,0,0.5);
        }

        .close {
            position: absolute;
            top: 15px;
            right: 25px;
            color: white;
            font-size: 35px;
            font-weight: bold;
            cursor: pointer;
            z-index: 1001;
        }

        .close:hover {
            color: #ccc;
        }

        /* 营业时间样式 */
        .business-hours-container {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .day-range-selector {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .time-range-selector {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .business-hours span {
            color: #6c757d;
            font-size: 13px;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .register-container {
                padding: 20px;
            }

            .form-row {
                flex-direction: column;
                gap: 15px;
            }

            .address-group {
                flex-direction: column;
            }

            .btn-container {
                flex-direction: column;
            }

            .radio-group {
                flex-direction: column;
                gap: 8px;
            }
        }
    </style>
</head>
<body>
<div class="register-container">
    <div class="register-header">
        <h2>创建新账户</h2>
        <p>加入我们，开启您的旅程</p>
    </div>

    <form name="form_zjp" class="register-form" id="registerForm" method="post" enctype="multipart/form-data" onsubmit="return check(this)">
        ${mess}

        <div class="form-row">
            <div class="form-group">
                <label for="userName_zjp">用户名</label>
                <input id="userName_zjp" name="userName_zjp" type="userName" value="${userName_zjp}" placeholder="请输入用户名">
<%--                <span id="usernameMsg" class="error-message" style="display:none;"></span>--%>
            </div>

            <div class="form-group">
                <label for="phone_zjp">电话号码</label>
                <input id="phone_zjp" name="phone_zjp" type="tel" placeholder="请输入11位手机号码">
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="pwd_zjp">密码</label>
                <input id="pwd_zjp" name="pwd_zjp" type="password" placeholder="请输入密码">
            </div>

            <div class="form-group">
                <label for="pwd2_zjp">确认密码</label>
                <input id="pwd2_zjp" name="pwd2_zjp" type="password" placeholder="请再次输入密码">
            </div>
        </div>

        <div class="form-group-full">
            <label>性别</label>
            <div class="radio-group">
                <label class="radio-option">
                    <input type="radio" name="gender_zjp" value="男"> 男
                </label>
                <label class="radio-option">
                    <input type="radio" name="gender_zjp" value="女"> 女
                </label>
            </div>
        </div>

        <div class="form-group-full">
            <label>身份选择</label>
            <div class="radio-group">
                <label class="radio-option">
                    <input type="radio" name="role_zjp" value="user" checked> 用户
                </label>
                <label class="radio-option">
                    <input type="radio" name="role_zjp" value="merchant"> 店家
                </label>
            </div>
        </div>

        <!-- 商家特有字段 -->
        <div class="merchant-section">
            <div class="form-group merchant-field" id="merchantNameField">
                <label for="shopName_zjp">店铺名称</label>
                <input id="shopName_zjp" name="shopName_zjp" type="text" placeholder="请输入店铺名称">
            </div>

            <div class="form-row">
                <div class="form-group merchant-field" id="businessLicenseField">
                    <label>营业执照上传</label>
                    <div class="license-upload">
                        <label for="businessLicense" class="license-upload-label">
                            <span>点击上传营业执照</span>
                        </label>
                        <input type="file" class="license-upload-input" id="businessLicense" name="businessLicense" accept="image/*">
                        <div class="license-preview" id="licensePreview">
                            <img src="#" alt="营业执照预览">
                            <p>点击图片查看原图</p>
                        </div>
                    </div>
                </div>

                <div class="form-group merchant-field" id="businessHoursField">
                    <label>营业时间</label>
                    <div class="business-hours-container">
                        <div class="day-range-selector">
                            <select id="startDay" name="startDay">
                                <option value="1">星期一</option>
                                <option value="2">星期二</option>
                                <option value="3">星期三</option>
                                <option value="4">星期四</option>
                                <option value="5">星期五</option>
                                <option value="6">星期六</option>
                                <option value="7">星期日</option>
                            </select>
                            <span>至</span>
                            <select id="endDay" name="endDay">
                                <option value="1">星期一</option>
                                <option value="2">星期二</option>
                                <option value="3">星期三</option>
                                <option value="4">星期四</option>
                                <option value="5">星期五</option>
                                <option value="6">星期六</option>
                                <option value="7">星期日</option>
                            </select>
                        </div>
                        <div class="time-range-selector">
                            <input type="time" id="openTime" name="openTime" value="08:00">
                            <span>至</span>
                            <input type="time" id="closeTime" name="closeTime" value="22:00">
                        </div>
                    </div>
                </div>
            </div>

            <!-- 地址选择 - 使用高德地图API实现三级联动 -->
            <div class="form-group-full merchant-field" id="addressField">
                <label>店铺所在地区</label>
                <div class="address-group">
                    <select id="province" name="province" onchange="getCity()">
                        <option value="">请选择省份</option>
                    </select>
                    <select id="city" name="city" onchange="getDistrict()" disabled>
                        <option value="">请选择城市</option>
                    </select>
                    <select id="district" name="district" disabled>
                        <option value="">请选择区县</option>
                    </select>
                </div>
            </div>

            <div class="form-group merchant-field" id="merchantAddressField">
                <label for="merchant_address">详细地址</label>
                <input id="merchant_address" name="merchant_address" type="text" placeholder="请输入详细地址（街道、门牌号等）">
            </div>

            <div class="form-group merchant-field" id="merchantDescField">
                <label for="description_zjp">店铺简介</label>
                <textarea id="description_zjp" name="description_zjp" placeholder="请输入店铺简介（经营范围、特色等）"></textarea>
            </div>
        </div>

        <input type="hidden" id="address" name="address">

        <div class="btn-container">
            <input type="submit" name="btn1_zjp" value="注册">
            <input type="reset" name="btn2_zjp" value="重置">
            <a href="${pageContext.request.contextPath}/index.jsp">已有账号？登录</a>
        </div>
    </form>
</div>

<!-- 营业执照查看模态框 -->
<div id="licenseModal" class="modal">
    <span class="close">&times;</span>
    <img class="modal-content" id="modalImage">
</div>

<script type="text/javascript">
    // 页面加载完成后初始化
    $(document).ready(function() {
        // 初始化省份数据
        loadProvinceData();

        // 身份选择切换
        $('input[name="role_zjp"]').change(function() {
            if ($(this).val() === 'merchant') {
                $('.merchant-field').show();
                $('.merchant-section').show();
            } else {
                $('.merchant-field').hide();
                $('.merchant-section').hide();
            }
        });

        // 初始状态隐藏商家字段
        $('.merchant-field').hide();
        $('.merchant-section').hide();

        // 用户名验证只在提交时进行
        $("#userName_zjp").on("blur", function() {
            var userName_zjp = $(this).val().trim();
            if (userName_zjp === "") {
                $("#usernameMsg").hide();
                return;
            }
        });

        // 电话号码输入格式验证
        $("#phone_zjp").on("input", function() {
            var phone = $(this).val();
            // 限制只能输入数字
            $(this).val(phone.replace(/\D/g, ''));
            // 限制长度不超过11位
            if(phone.length > 11) {
                $(this).val(phone.substring(0, 11));
            }
        });

        // 营业执照上传预览 - 修复点击一次上传的问题
        $("#businessLicense").change(function() {
            if (this.files && this.files[0]) {
                var reader = new FileReader();

                reader.onload = function(e) {
                    $("#licensePreview img").attr('src', e.target.result);
                    $("#licensePreview").show();
                }

                reader.readAsDataURL(this.files[0]);
            }
        });

        // 修复营业执照上传点击问题
        $(".license-upload-label").click(function(e) {
            e.preventDefault();
            $("#businessLicense").click();
        });

        // 营业执照图片点击查看原图
        $(document).on('click', '#licensePreview img', function() {
            var imgSrc = $(this).attr('src');
            $('#modalImage').attr('src', imgSrc);
            $('#licenseModal').show();
        });

        // 关闭模态框
        $('.close').click(function() {
            $('#licenseModal').hide();
        });

        // 点击模态框背景关闭
        $(window).click(function(event) {
            if ($(event.target).hasClass('modal')) {
                $('#licenseModal').hide();
            }
        });

        // 表单提交前设置正确的action
        $("#registerForm").submit(function() {
            // 组装完整地址
            var province = $("#province option:selected").text();
            var city = $("#city option:selected").text();
            var district = $("#district option:selected").text();
            var address = province + city + district;
            if($('input[name="role_zjp"]:checked').val() === 'merchant') {
                address += $("#merchant_address").val();
            }
            $("#address").val(address);

            var role = $('input[name="role_zjp"]:checked').val();
            if (role === 'user') {
                this.action = "${pageContext.request.contextPath}/user/reg";
            } else if (role === 'merchant') {
                this.action = "${pageContext.request.contextPath}/merchant/reg";
            }
            return true;
        });

        // 设置默认结束日为星期日
        $("#endDay").val("7");
    });

    // 加载省份数据
    function loadProvinceData() {
        // 使用高德地图的行政区划查询API
        $.get("https://restapi.amap.com/v3/config/district?key=8bb817f193230a91c146fa19e5bc0faa&keywords=中国&subdistrict=1",
            function(data) {
                if(data.status === "1" && data.districts && data.districts.length > 0) {
                    var provinces = data.districts[0].districts;
                    var provinceSelect = $('#province');
                    provinceSelect.empty().append('<option value="">请选择省份</option>');

                    provinces.forEach(function(province) {
                        provinceSelect.append('<option value="' + province.name + '">' + province.name + '</option>');
                    });
                }
            });
    }

    // 根据省份获取城市数据
    function getCity() {
        var provinceName = $('#province').val();
        if (!provinceName) {
            $('#city').empty().append('<option value="">请选择城市</option>').prop('disabled', true);
            $('#district').empty().append('<option value="">请选择区县</option>').prop('disabled', true);
            return;
        }

        // 使用高德地图的行政区划查询API
        $.get("https://restapi.amap.com/v3/config/district?key=8bb817f193230a91c146fa19e5bc0faa&keywords=" +
            encodeURIComponent(provinceName) + "&subdistrict=1",
            function(data) {
                if(data.status === "1" && data.districts && data.districts.length > 0) {
                    var cities = data.districts[0].districts;
                    var citySelect = $('#city');
                    citySelect.empty().append('<option value="">请选择城市</option>').prop('disabled', false);

                    if(cities && cities.length > 0) {
                        cities.forEach(function(city) {
                            citySelect.append('<option value="' + city.name + '">' + city.name + '</option>');
                        });
                    }

                    // 重置区县选择
                    $('#district').empty().append('<option value="">请选择区县</option>').prop('disabled', true);
                }
            });
    }

    // 根据城市获取区县数据
    function getDistrict() {
        var cityName = $('#city').val();
        if (!cityName) {
            $('#district').empty().append('<option value="">请选择区县</option>').prop('disabled', true);
            return;
        }

        // 使用高德地图的行政区划查询API
        $.get("https://restapi.amap.com/v3/config/district?key=8bb817f193230a91c146fa19e5bc0faa&keywords=" +
            encodeURIComponent(cityName) + "&subdistrict=1",
            function(data) {
                if(data.status === "1" && data.districts && data.districts.length > 0) {
                    var districts = data.districts[0].districts;
                    var districtSelect = $('#district');
                    districtSelect.empty().append('<option value="">请选择区县</option>').prop('disabled', false);

                    if(districts && districts.length > 0) {
                        districts.forEach(function(district) {
                            districtSelect.append('<option value="' + district.name + '">' + district.name + '</option>');
                        });
                    } else {
                        // 有些城市没有区县，直接使用城市名
                        districtSelect.append('<option value="' + cityName + '">' + cityName + '</option>');
                    }
                }
            });
    }

    function check(form) {
        var role = $('input[name="role_zjp"]:checked').val();

        // 隐藏用户名错误消息
        $("#usernameMsg").hide();

        // 通用验证
        if(form.userName_zjp.value=="") {
            alert("用户名不能为空");
            form.userName_zjp.focus();
            return false;
        }

        // 用户名可用性检查
        var userName_zjp = form.userName_zjp.value.trim();
        var usernameAvailable = false;

        // 同步AJAX请求检查用户名
        $.ajax({
            url: "${pageContext.request.contextPath}/user/checkUserName",
            type: "POST",
            data: { userName_zjp: userName_zjp },
            dataType: "json",
            async: false, // 设置为同步请求
            success: function(result) {
                if (result.code === 200) {
                    usernameAvailable = true;
                } else if (result.code === 500) {
                    alert(result.msg);
                    usernameAvailable = false;
                }
            },
            error: function() {
                $("#usernameMsg").text("检查用户名失败，请稍后重试").removeClass("success-message").addClass("error-message").show();
                usernameAvailable = false;
            }
        });

        if (!usernameAvailable) {
            return false;
        }
// 电话验证
        var phoneAvailable = false;
        $.ajax({
            url: "${pageContext.request.contextPath}/user/checkPhone",
            type: "POST",
            data: { phone_zjp: form.phone_zjp.value },
            dataType: "json",
            async: false,
            success: function(res) {
                if (res.code === 200) {
                    phoneAvailable = true;
                } else {
                    alert(res.msg);
                    phoneAvailable = false;
                }
            }
        });
        if (!phoneAvailable) return false;

        if(form.pwd_zjp.value=="") {
            alert("密码不能为空");
            form.pwd_zjp.focus();
            return false;
        }
        if(form.pwd2_zjp.value=="") {
            alert("确认密码不能为空");
            form.pwd2_zjp.focus();
            return false;
        }
        if(form.pwd_zjp.value!=form.pwd2_zjp.value) {
            alert("两次密码不一致");
            form.pwd2_zjp.focus();
            return false;
        }
        if(form.phone_zjp.value=="") {
            alert("电话号码不能为空");
            form.phone_zjp.focus();
            return false;
        }
        if(!/^1[3-9]\d{9}$/.test(form.phone_zjp.value)) {
            alert("请输入有效的11位手机号码");
            form.phone_zjp.focus();
            return false;
        }

        // 商家特有字段验证
        if(role === 'merchant') {
            if(form.shopName_zjp.value=="") {
                alert("店铺名称不能为空");
                form.shopName_zjp.focus();
                return false;
            }
            if($("#province").val() === "") {
                alert("请选择省份");
                return false;
            }
            if($("#city").val() === "") {
                alert("请选择城市");
                return false;
            }
            if($("#district").val() === "") {
                alert("请选择区县");
                return false;
            }
            if(form.merchant_address.value=="") {
                alert("详细地址不能为空");
                form.merchant_address.focus();
                return false;
            }

            // 验证营业执照是否上传
            var licenseFile = $("#businessLicense")[0].files[0];
            if(!licenseFile) {
                alert("请上传营业执照");
                return false;
            }
            // 验证文件类型
            var validTypes = ["image/jpeg", "image/png"];
            if(validTypes.indexOf(licenseFile.type) === -1) {
                alert("请上传JPG或PNG格式的图片");
                return false;
            }
            // 验证文件大小(5MB以内)
            if(licenseFile.size > 5 * 1024 * 1024) {
                alert("图片大小不能超过5MB");
                return false;
            }

            // 验证营业时间
            var startDay = parseInt($("#startDay").val());
            var endDay = parseInt($("#endDay").val());
            var openTime = $("#openTime").val();
            var closeTime = $("#closeTime").val();

            if(startDay > endDay) {
                alert("营业结束日不能早于开始日");
                return false;
            }

            if(openTime >= closeTime) {
                alert("营业结束时间必须晚于开始时间");
                return false;
            }
        }
        return true;
    }
</script>
</body>
</html>