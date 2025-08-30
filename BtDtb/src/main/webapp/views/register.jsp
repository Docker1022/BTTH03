<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng ký</title>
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
        .register-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
            padding: 2rem;
            width: 100%;
            max-width: 450px;
            text-align: center;
        }
        .register-card h2 {
            color: #333;
            margin-bottom: 1.5rem;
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
        .btn-register {
            background: linear-gradient(45deg, #6e8efb, #a777e3);
            color: white;
            border: none;
            padding: 0.75rem 2rem;
            border-radius: 10px;
            font-size: 1.1rem;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(110, 142, 251, 0.4);
        }
        .login-link {
            margin-top: 1rem;
            font-size: 0.9rem;
            color: #555;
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
    </style>
</head>
<body>
    <div class="register-card">
        <h2>Tạo tài khoản mới</h2>
        <c:if test="${alert != null}">
            <div class="alert alert-danger" role="alert">
                <c:out value="${alert}" />
            </div>
        </c:if>
        <form action="register" method="post" id="registerForm">
            <div class="form-group">
                <label for="username">Tài khoản</label>
                <input type="text" class="form-control" id="username" name="username" placeholder="Nhập tài khoản">
                <div class="error-text">Tài khoản không được để trống</div>
            </div>
            <div class="form-group">
                <label for="fullname">Họ tên</label>
                <input type="text" class="form-control" id="fullname" name="fullname" placeholder="Nhập họ tên">
                <div class="error-text">Họ tên không được để trống</div>
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" class="form-control" id="email" name="email" placeholder="Nhập email">
                <div class="error-text">Email không được để trống hoặc không hợp lệ</div>
            </div>
            <div class="form-group">
                <label for="password">Mật khẩu</label>
                <input type="password" class="form-control" id="password" name="password" placeholder="Nhập mật khẩu">
                <div class="error-text">Mật khẩu không được để trống</div>
            </div>
            <div class="form-group">
                <label for="phone">Số điện thoại</label>
                <input type="text" class="form-control" id="phone" name="phone" placeholder="Nhập số điện thoại">
                <div class="error-text">Số điện thoại không được để trống</div>
            </div>
            <button type="submit" class="btn btn-register">Đăng ký</button>
        </form>
        <div class="login-link">
            <p>Đã có tài khoản? <a href="${pageContext.request.contextPath}/login">Đăng nhập</a></p>
        </div>
    </div>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        $(document).ready(function() {
            $('#registerForm').on('submit', function(e) {
                let isValid = true;
                $('.form-group').removeClass('invalid');

                if (!$('#username').val().trim()) {
                    $('#username').parent().addClass('invalid');
                    isValid = false;
                }
                if (!$('#fullname').val().trim()) {
                    $('#fullname').parent().addClass('invalid');
                    isValid = false;
                }
                if (!$('#email').val().trim() || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test($('#email').val())) {
                    $('#email').parent().addClass('invalid');
                    isValid = false;
                }
                if (!$('#password').val().trim()) {
                    $('#password').parent().addClass('invalid');
                    isValid = false;
                }
                if (!$('#phone').val().trim()) {
                    $('#phone').parent().addClass('invalid');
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