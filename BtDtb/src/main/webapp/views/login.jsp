<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập / Đăng ký</title>
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+VN:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            font-family: 'Noto Sans VN', sans-serif;
            background: linear-gradient(135deg, #6e8efb, #a777e3);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }
        .auth-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
            padding: 2rem;
            width: 100%;
            max-width: 450px;
            text-align: center;
        }
        .auth-card h2 {
            color: #333;
            margin-bottom: 1.5rem;
        }
        .nav-tabs {
            border-bottom: none;
        }
        .nav-tabs .nav-link {
            color: #555;
            border: none;
            border-radius: 10px 10px 0 0;
            padding: 0.5rem 1.5rem;
            font-weight: 500;
            transition: color 0.3s, background-color 0.3s;
        }
        .nav-tabs .nav-link.active {
            color: #fff;
            background: linear-gradient(45deg, #6e8efb, #a777e3);
            border-bottom: none;
        }
        .form-group label {
            font-weight: 500;
            color: #555;
        }
        .form-control {
            border-radius: 10px;
            border: 1px solid #ced4da;
            padding: 0.75rem;
            transition: border-color 0.3s, box-shadow 0.3s;
        }
        .form-control:focus {
            border-color: #6e8efb;
            box-shadow: 0 0 5px rgba(110, 142, 251, 0.5);
        }
        .alert {
            border-radius: 10px;
            margin-bottom: 1rem;
        }
        .btn-auth {
            background: linear-gradient(45deg, #6e8efb, #a777e3);
            color: white;
            border: none;
            padding: 0.75rem 2rem;
            border-radius: 10px;
            font-size: 1.1rem;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-auth:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(110, 142, 251, 0.4);
        }
        .error-text {
            color: #dc3545;
            font-size: 0.9rem;
            margin-top: 0.5rem;
            display: none;
        }
        .form-group.invalid .form-control {
            border-color: #dc3545;
        }
        .form-group.invalid .error-text {
            display: block;
        }
        .tab-content {
            padding-top: 1rem;
        }
    </style>
</head>
<body>
    <div class="auth-card">
        <ul class="nav nav-tabs justify-content-center" id="authTab" role="tablist">
            <li class="nav-item">
                <a class="nav-link active" id="login-tab" data-toggle="tab" href="#login" role="tab" aria-controls="login" aria-selected="true">Đăng nhập</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" id="register-tab" data-toggle="tab" href="#register" role="tab" aria-controls="register" aria-selected="false">Đăng ký</a>
            </li>
        </ul>
        <div class="tab-content" id="authTabContent">
			<!-- Tab Đăng nhập -->
			<div class="tab-pane fade show active" id="login" role="tabpanel" aria-labelledby="login-tab">
			    <h2>Đăng nhập</h2>
			    <c:if test="${alert != null}">
			        <div class="alert alert-danger" role="alert">
			            <c:out value="${alert}" />
			        </div>
			    </c:if>
			    <form action="login" method="post" id="loginForm">
			        <div class="form-group">
			            <label for="login-username">Tài khoản</label>
			            <input type="text" class="form-control" id="login-username" name="username" placeholder="Nhập tài khoản">
			            <div class="error-text">Tài khoản không được để trống</div>
			        </div>
			        <div class="form-group">
			            <label for="login-password">Mật khẩu</label>
			            <input type="password" class="form-control" id="login-password" name="password" placeholder="Nhập mật khẩu">
			            <div class="error-text">Mật khẩu không được để trống</div>
			        </div>
			        <!-- Thêm div mới để đặt "Nhớ tài khoản" và "Quên mật khẩu" ngang hàng -->
			        <div class="d-flex justify-content-between align-items-center mb-3">
			            <div class="form-group form-check flex-grow-1">
			                <input type="checkbox" class="form-check-input" id="remember" name="remember">
			                <label class="form-check-label" for="remember">Nhớ tài khoản</label>
			            </div>
			            <div class="login-link flex-shrink-0">
			                <a href="${pageContext.request.contextPath}/forget">Quên mật khẩu?</a>
			            </div>
			        </div>
			        <button type="submit" class="btn btn-auth">Đăng nhập</button>
			    </form>
			</div>
            <!-- Tab Đăng ký -->
            <div class="tab-pane fade" id="register" role="tabpanel" aria-labelledby="register-tab">
                <h2>Tạo tài khoản mới</h2>
                <c:if test="${alert != null}">
                    <div class="alert alert-danger" role="alert">
                        <c:out value="${alert}" />
                    </div>
                </c:if>
                <form action="register" method="post" id="registerForm">
                    <div class="form-group">
                        <label for="reg-username">Tài khoản</label>
                        <input type="text" class="form-control" id="reg-username" name="username" placeholder="Nhập tài khoản">
                        <div class="error-text">Tài khoản không được để trống</div>
                    </div>
                    <div class="form-group">
                        <label for="reg-fullname">Họ tên</label>
                        <input type="text" class="form-control" id="reg-fullname" name="fullname" placeholder="Nhập họ tên">
                        <div class="error-text">Họ tên không được để trống</div>
                    </div>
                    <div class="form-group">
                        <label for="reg-email">Email</label>
                        <input type="email" class="form-control" id="reg-email" name="email" placeholder="Nhập email">
                        <div class="error-text">Email không được để trống hoặc không hợp lệ</div>
                    </div>
                    <div class="form-group">
                        <label for="reg-password">Mật khẩu</label>
                        <input type="password" class="form-control" id="reg-password" name="password" placeholder="Nhập mật khẩu">
                        <div class="error-text">Mật khẩu không được để trống</div>
                    </div>
                    <div class="form-group">
                        <label for="reg-phone">Số điện thoại</label>
                        <input type="text" class="form-control" id="reg-phone" name="phone" placeholder="Nhập số điện thoại">
                        <div class="error-text">Số điện thoại không được để trống</div>
                    </div>
                    <button type="submit" class="btn btn-auth">Đăng ký</button>
                </form>
            </div>
        </div>
    </div>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        $(document).ready(function() {
            // Validation cho form đăng nhập
            $('#loginForm').on('submit', function(e) {
                let isValid = true;
                $('.form-group').removeClass('invalid');

                if (!$('#login-username').val().trim()) {
                    $('#login-username').parent().addClass('invalid');
                    isValid = false;
                }
                if (!$('#login-password').val().trim()) {
                    $('#login-password').parent().addClass('invalid');
                    isValid = false;
                }

                if (!isValid) {
                    e.preventDefault();
                }
            });

            // Validation cho form đăng ký
            $('#registerForm').on('submit', function(e) {
                let isValid = true;
                $('.form-group').removeClass('invalid');

                if (!$('#reg-username').val().trim()) {
                    $('#reg-username').parent().addClass('invalid');
                    isValid = false;
                }
                if (!$('#reg-fullname').val().trim()) {
                    $('#reg-fullname').parent().addClass('invalid');
                    isValid = false;
                }
                if (!$('#reg-email').val().trim() || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test($('#reg-email').val())) {
                    $('#reg-email').parent().addClass('invalid');
                    isValid = false;
                }
                if (!$('#reg-password').val().trim()) {
                    $('#reg-password').parent().addClass('invalid');
                    isValid = false;
                }
                if (!$('#reg-phone').val().trim()) {
                    $('#reg-phone').parent().addClass('invalid');
                    isValid = false;
                }

                if (!isValid) {
                    e.preventDefault();
                }
            });
        });
    </script>
</body>
</html>

