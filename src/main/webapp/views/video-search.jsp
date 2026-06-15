<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tìm kiếm Video</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
	<div class="container py-4">
		<div class="d-flex justify-content-between align-items-center mb-4">
			<a href="${pageContext.request.contextPath}/index.jsp"
				class="btn btn-secondary btn-sm rounded-3"> <i
				class="bi bi-arrow-left"></i> Về Trang Chủ Menu
			</a>
			<h3 class="fw-bold text-primary m-0">TÌM KIẾM VIDEO</h3>
		</div>

		<div class="card shadow-sm border-0 rounded-3 mb-4">
			<div class="card-body p-4">
				<form action="${pageContext.request.contextPath}/search"
					method="get" class="row g-3">
					<div class="col-md-9">
						<div class="input-group">
							<span class="input-group-text bg-white"><i
								class="bi bi-search text-muted"></i></span> <input type="text"
								name="keyword" class="form-control" value="${keyword}"
								placeholder="Nhập tiêu đề video cần tìm...">
						</div>
					</div>
					<div class="col-md-3 d-grid">
						<button type="submit" class="btn btn-primary fw-semibold">Tìm
							Kiếm</button>
					</div>
				</form>
			</div>
		</div>

		<div class="card shadow-sm border-0 rounded-3">
			<div class="card-body p-0 overflow-hidden">
				<table class="table table-hover align-middle mb-0">
					<thead class="table-primary text-uppercase small fw-bold">
						<tr>
							<th class="ps-4">Mã Video</th>
							<th>Tiêu Đề</th>
							<th>Lượt Xem</th>
							<th>Trạng Thái</th>
							<th class="pe-4">Mô tả</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="v" items="${videos}">
							<tr>
								<td class="ps-4 fw-bold text-secondary">${v.id}</td>
								<td class="fw-semibold text-dark">${v.title}</td>
								<td><span class="badge bg-light text-dark border">${v.views}
										views</span></td>
								<td><span
									class="badge ${v.active ? 'bg-success-subtle text-success' : 'bg-danger-subtle text-danger'} px-2 py-1">
										${v.active ? 'Hoạt động' : 'Khóa'} </span></td>
								<td class="pe-4 text-muted text-truncate"
									style="max-width: 250px;">${v.description}</td>
							</tr>
						</c:forEach>
						<c:if test="${empty videos}">
							<tr>
								<td colspan="5" class="text-center py-4 text-muted">Không
									tìm thấy video nào hợp lệ!</td>
							</tr>
						</c:if>
					</tbody>
				</table>
			</div>
		</div>
	</div>
</body>
</html>