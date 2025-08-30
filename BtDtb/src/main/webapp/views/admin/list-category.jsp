<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>Danh sách Category</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2>Danh sách Category của bạn</h2>
        <a href="${pageContext.request.contextPath}/admin/category/add" class="btn btn-primary mb-3">Thêm Category</a>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>STT</th>
                    <th>Icon</th>
                    <th>Tên</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${cateList}" var="cate" varStatus="STT">
                    <tr>
                        <td>${STT.index + 1}</td>
                        <td><img height="150" width="200" src="${pageContext.request.contextPath}/image?fname=${cate.icons}" /></td>
                        <td>${cate.cateName}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/admin/category/edit?id=${cate.cateId}" class="btn btn-warning">Sửa</a>
                            <a href="${pageContext.request.contextPath}/admin/category/delete?id=${cate.cateId}" class="btn btn-danger">Xóa</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>