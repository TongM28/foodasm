<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="https://jakarta.ee/xml/ns/jstl/core" %>
<html>
<head>
    <title>Sửa món</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2 class="mb-4">Sửa món</h2>

    <form method="post" action="${pageContext.request.contextPath}/food/update" class="card p-4">
        <input type="hidden" name="id" value="${food.foodId}"/>
        <div class="mb-3">
            <label class="form-label">Tên món</label>
            <input type="text" name="name" class="form-control" value="${food.foodName}" required/>
        </div>
        <div class="mb-3">
            <label class="form-label">Mô tả</label>
            <textarea name="description" class="form-control">${food.description}</textarea>
        </div>
        <div class="mb-3">
            <label class="form-label">Giá</label>
            <input type="number" step="0.01" name="price" class="form-control" value="${food.price}" required/>
        </div>
        <div class="mb-3">
            <label class="form-label">Ảnh (URL)</label>
            <input type="text" name="thumbnail" class="form-control" value="${food.imageUrl}"/>
        </div>
        <div class="mb-3">
            <label class="form-label">Danh mục</label>
            <input type="number" name="category_id" class="form-control" value="${food.categoryId}"/>
        </div>
        <div class="mb-3">
            <label class="form-label">Trạng thái</label>
            <select name="status" class="form-select">
                <option value="1" ${food.status == 1 ? "selected" : ""}>Hoạt động</option>
                <option value="0" ${food.status == 0 ? "selected" : ""}>Tạm ngưng</option>
            </select>
        </div>
        <button class="btn btn-success w-100">Lưu</button>
    </form>

    <div class="mt-3">
        <a href="${pageContext.request.contextPath}/food/list" class="btn btn-secondary">Quay lại</a>
    </div>
</div>
</body>
</html>
