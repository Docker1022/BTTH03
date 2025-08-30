<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>Sửa Category</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2>Sửa Category</h2>
        <form action="${pageContext.request.contextPath}/admin/category/edit" method="post" enctype="multipart/form-data">
            <input type="hidden" name="id" value="${category.cateId}">
            <div class="form-group">
                <label>Tên Category</label>
                <input type="text" class="form-control" name="name" value="${category.cateName}">
            </div>
            <div class="form-group">
                <label>Icon hiện tại</label>
                <img height="150" width="200" src="${pageContext.request.contextPath}${category.icons}" />
                <input type="file" name="icon" class="form-control">
            </div>
            <button type="submit" class="btn btn-primary">Sửa</button>
            <a href="${pageContext.request.contextPath}/admin/category/list" class="btn btn-secondary">Quay lại</a>
        </form>
    </div>
</body>
</html>