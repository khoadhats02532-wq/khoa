<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Thống kê lượt thích</title>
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
			<h3 class="fw-bold text-danger m-0">THỐNG KÊ LƯỢT THÍCH THEO NĂM</h3>
		</div>

		<div class="card shadow-sm border-0 rounded-3 mb-4">
			<div class="card-body p-4">
				<form action="${pageContext.request.contextPath}/report"
					method="get"
					class="row g-3 align-items-center justify-content-center">
					<div class="col-auto">
						<label class="fw-semibold text-secondary">Nhập năm báo
							cáo:</label>
					</div>
					<div class="col-md-4">
						<input type="number" name="year"
							class="form-control text-center fw-bold"
							value="${selectedYear != null ? selectedYear : 2026}">
					</div>
					<div class="col-auto">
						<button type="submit" class="btn btn-danger fw-semibold px-4">Xem
							Báo Cáo</button>
					</div>
				</form>
			</div>
		</div>

		<h5 class="text-muted fw-bold mb-3">
			<i class="bi bi-list-task me-2"></i>KẾT QUẢ THỐNG KÊ
		</h5>
		<div class="card shadow-sm border-0 rounded-3">
			<div class="card-body p-0 overflow-hidden">
				<table class="table table-hover align-middle mb-0">
					<thead class="table-warning text-uppercase small fw-bold">
						<tr>
							<th class="ps-4">Tiêu Đề Video</th>
							<th class="text-center">Số Lượt Thích (Likes)</th>
							<th>Ngày Thích Mới Nhất</th>
							<th class="pe-4">Ngày Thích Cũ Nhất</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="r" items="${reports}">
							<tr>
								<td class="ps-4 fw-semibold text-dark">${r.videoTitle}</td>
								<td class="text-center"><span
									class="badge bg-danger fs-6 rounded-pill px-3">${r.favoriteCount}</span></td>
								<td class="text-secondary"><fmt:formatDate
										value="${r.newestDate}" pattern="dd/MM/yyyy" /></td>
								<td class="pe-4 text-secondary"><fmt:formatDate
										value="${r.oldestDate}" pattern="dd/MM/yyyy" /></td>
							</tr>
						</c:forEach>
						<c:if test="${empty reports}">
							<tr>
								<td colspan="4" class="text-center py-4 text-muted">Không
									có dữ liệu yêu thích nào trong năm được chọn!</td>
							</tr>
						</c:if>
					</tbody>
				</table>
			</div>
		</div>
	</div>
</body>
</html>