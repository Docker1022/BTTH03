<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quên mật khẩu</title>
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
        .forget-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
            padding: 2rem;
            width: 100%;
            max-width: 400px;
            text-align: center;
        }
        .forget-card h2 {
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
        .btn-forget {
            background: linear-gradient(45deg, #6e8efb, #a777e3);
            color: white;
            border: none;
            padding: 0.75rem 2rem;
            border-radius: 10px;
            font-size: 1.1rem;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-forget:hover {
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
    <div class="forget-card">
        <h2>Quên mật khẩu</h2>
        <c:if test="${alert != null}">
            <div class="alert alert-danger" role="alert">
                <c:out value="${alert}" />
            </div>
        </c:if>
        <c:if test="${otpMessage != null}">
            <div class="alert alert-info" role="alert">
                <c:out value="${otpMessage}" />
            </div>
        </c:if>
        <form action="forget" method="post" id="forgetForm">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" class="form-control" id="email" name="email" placeholder="Nhập email của bạn">
                <div class="error-text">Email không được để trống hoặc không hợp lệ</div>
            </div>
            <button type="submit" class="btn btn-forget">Gửi mã OTP</button>
        </form>
        <div class="login-link">
            <p><a href="${pageContext.request.contextPath}/login">Quay lại đăng nhập</a></p>
        </div>
    </div>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        $(document).ready(function() {
            $('#forgetForm').on('submit', function(e) {
                let isValid = true;
                $('.form-group').removeClass('invalid');

                if (!$('#email').val().trim() || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test($('#email').val())) {
                    $('#email').parent().addClass('invalid');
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