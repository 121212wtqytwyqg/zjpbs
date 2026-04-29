//定义一个全局变量
var net = new Object();
// 定义一个构造函数
net.AjaxRequest = function(url, onload, onerror, method, params) {
	this.req = null;
	this.onload = onload;
	this.onerror = (onerror) ? onerror : this.defaultError;
	this.loadDate(url, method, params);
};
// 编写用于初始化XMLHttpRequest对象并制定处理函数，最后发送HTTP请求的方法
net.AjaxRequest.prototype.loadDate = function(url, method, params) {
	if (!method) {
		method = "GET";
	}
	if (window.XMLHttpRequest) { // 非IE浏览器
		this.req = new XMLHttpRequest();

	} else if (window.ActiveXObject) { // IE浏览器
		try {
			this.req = new ActiveXObject("Msxml2XMLHTTP");
		} catch (e) {
			try {
				this.req = new ActiveXObject("Microsoft.XMLHTTP");
			} catch (e) {
				alert(e);
			}
		}
	}
	if (this.req) {
		try {
			var loader = this;
			this.req.onreadystatechange = function() {
				net.AjaxRequest.onReadyState.call(loader);

			};
			this.req.open(method, url, true);// 建立对服务器的调用
			if (method == "POST") {
				this.req.setRequestHeader("Content-Type",
						"application/x-www-form-urlencoded");
			}
			this.req.send(params);
		} catch (err) {
			alert(err);
			this.onerror.call(this);
		}
	}
};

// 重构回调函数
net.AjaxRequest.onReadyState = function() {
	var req = this.req;
	var ready = req.readyState;
	if (ready == 4) { // 交互完成，请求完成
		if (req.status == 200) { // 请求成功
			this.onload.call(this);
		} else {
			this.onerror.call(this);
		}

	}
};

// 重构默认的错误处理函数
net.AjaxRequest.prototype.defaultError = function() {
	alert("错误数据\n\n回调状态：" + this.req.readyState + "\n状态码s：" + this.req.status);
};
