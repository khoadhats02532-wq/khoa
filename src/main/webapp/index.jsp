<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Menu Chức Năng - Lab 6 (Tomcat 9)</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">
	<div class="container py-5">
		<div class="row justify-content-center">
			<div class="col-md-7">
				<div class="card shadow-lg border-0 rounded-4">
					<div class="card-body p-5 text-center">
						<div class="mb-4">
							<i class="bi bi-laptop text-primary" style="font-size: 4rem;"></i>
						</div>
						<h2 class="fw-bold text-dark mb-2">MENU CHỨC NĂNG - LAB 6</h2>
						<p class="text-muted mb-4">Hệ thống quản lý kết nối JPA &
							Stored Procedure chạy ổn định trên Tomcat 9.</p>
						<hr class="my-4 text-secondary opacity-25">

						<div class="d-grid gap-3">
							<a href="${pageContext.request.contextPath}/search"
								class="btn btn-outline-primary btn-lg rounded-3 py-3 fw-semibold shadow-sm text-decoration-none">
								<i class="bi bi-search me-2"></i> Chức năng Tìm Kiếm Video
							</a> <a href="${pageContext.request.contextPath}/report"
								class="btn btn-outline-danger btn-lg rounded-3 py-3 fw-semibold shadow-sm text-decoration-none">
								<i class="bi bi-bar-chart-line me-2"></i> Chức năng Thống Kê
								Theo Năm
							</a>
						</div>
					</div>
					<div
						class="card-footer bg-transparent border-0 text-center pb-4 text-uppercase tracking-wider text-muted small">
						Java Web Application • Core javax JPA (Tomcat 9)</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>