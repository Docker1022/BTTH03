<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Thêm Category</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2>Thêm Category</h2>
        <c:if test="${not empty alert}">
            <div class="alert alert-danger">${alert}</div> <!-- Hiển thị thông báo lỗi -->
        </c:if>
        <form action="${pageContext.request.contextPath}/admin/category/add" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label>Tên Category</label>
                <input type="text" class="form-control" name="name" placeholder="Nhập tên" required> <!-- Đảm bảo name đúng -->
            </div>
            <div class="form-group">
                <label>Icon</label>
                <input type="file" name="icon" class="form-control">
            </div>
            <button type="submit" class="btn btn-primary">Thêm</button>
            <a href="${pageContext.request.contextPath}/admin/category/list" class="btn btn-secondary">Quay lại</a>
        </form>
    </div>
</body>
</html>