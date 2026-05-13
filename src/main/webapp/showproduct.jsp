<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.yourpackage.model.ShowProductData"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Show Products</title>

<!-- Bootstrap CSS -->
<link
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Google Font -->
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">

<!-- Font Awesome -->
<link
	rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

* {

	margin: 0;
	padding: 0;
	box-sizing: border-box;

	font-family: 'Poppins', sans-serif;
}

body {

	min-height: 100vh;

	padding: 40px 20px;

	background:
	linear-gradient(
	135deg,
	#0f172a,
	#1e3a8a,
	#2563eb);

	color: white;

	position: relative;

	overflow-x: hidden;
}

/* BACKGROUND EFFECTS */

body::before {

	content: "";

	position: absolute;

	width: 350px;
	height: 350px;

	background: rgba(255,255,255,0.08);

	border-radius: 50%;

	top: -120px;
	left: -120px;

	filter: blur(25px);
}

body::after {

	content: "";

	position: absolute;

	width: 400px;
	height: 400px;

	background: rgba(59,130,246,0.20);

	border-radius: 50%;

	bottom: -120px;
	right: -120px;

	filter: blur(30px);
}

/* MAIN CARD */

.product-card {

	position: relative;
	z-index: 10;

	width: 100%;

	max-width: 1400px;

	margin: auto;

	padding: 40px;

	border-radius: 28px;

	background: rgba(255,255,255,0.10);

	backdrop-filter: blur(18px);

	border: 1px solid rgba(255,255,255,0.15);

	box-shadow:
	0 20px 50px rgba(0,0,0,0.35);
}

/* HEADER */

.page-header {

	text-align: center;

	margin-bottom: 35px;
}

.page-header i {

	font-size: 55px;

	margin-bottom: 15px;

	color: #dbeafe;
}

.page-header h1 {

	font-size: 3rem;

	font-weight: 700;

	margin-bottom: 12px;
}

.page-header p {

	font-size: 1rem;

	color: #dbeafe;

	line-height: 1.7;
}

/* BUTTONS */

.btn-custom {

	border: none;

	border-radius: 12px;

	padding: 12px 25px;

	font-weight: 600;

	transition: 0.3s;
}

.btn-show {

	background: white;

	color: #2563eb;
}

.btn-show:hover {

	background: #dbeafe;

	transform: translateY(-2px);
}

.btn-home {

	background:
	linear-gradient(
	135deg,
	#ffffff,
	#dbeafe);

	color: #2563eb;
}

.btn-home:hover {

	background:
	linear-gradient(
	135deg,
	#eff6ff,
	#bfdbfe);

	transform: translateY(-2px);
}

/* EDIT BUTTON */

.btn-edit {

	background:
	linear-gradient(
	135deg,
	#f59e0b,
	#d97706);

	color: white;

	border: none;

	border-radius: 10px;

	padding: 8px 16px;

	font-size: 0.9rem;

	font-weight: 600;

	transition: 0.3s;

	text-decoration: none;
}

.btn-edit:hover {

	background:
	linear-gradient(
	135deg,
	#fbbf24,
	#d97706);

	transform: translateY(-2px);

	color: white;

	text-decoration: none;
}

/* DELETE BUTTON */

.btn-delete {

	background:
	linear-gradient(
	135deg,
	#ef4444,
	#dc2626);

	color: white;

	border: none;

	border-radius: 10px;

	padding: 8px 16px;

	font-size: 0.9rem;

	font-weight: 600;

	transition: 0.3s;

	text-decoration: none;

	margin-left: 8px;
}

.btn-delete:hover {

	background:
	linear-gradient(
	135deg,
	#f87171,
	#dc2626);

	transform: translateY(-2px);

	color: white;

	text-decoration: none;
}

/* TABLE */

.table-container {

	margin-top: 30px;

	overflow-x: auto;
}

.table {

	background: rgba(255,255,255,0.08);

	border-radius: 18px;

	overflow: hidden;

	color: white;

	margin-bottom: 0;
}

.table thead {

	background:
	linear-gradient(
	135deg,
	rgba(255,255,255,0.18),
	rgba(255,255,255,0.08));
}

.table thead th {

	border: none;

	padding: 18px;

	font-size: 1rem;

	font-weight: 600;

	color: white;

	text-align: center;
}

.table tbody td {

	border-top: 1px solid rgba(255,255,255,0.08);

	padding: 16px;

	vertical-align: middle;

	text-align: center;

	color: #f8fafc;
}

.table tbody tr:hover {

	background: rgba(255,255,255,0.06);
}

/* EMPTY MESSAGE */

.empty-message {

	text-align: center;

	padding: 30px;

	color: #dbeafe;

	font-size: 1rem;
}

/* FOOTER BUTTON */

.footer-btn {

	text-align: center;

	margin-top: 35px;
}

/* RESPONSIVE */

@media(max-width: 768px) {

	.product-card {

		padding: 25px;
	}

	.page-header h1 {

		font-size: 2rem;
	}

	.table thead th,
	.table tbody td {

		font-size: 0.85rem;

		padding: 12px;
	}
}

</style>

</head>

<body>

<div class="product-card">

	<!-- HEADER -->

	<div class="page-header">

		<i class="fa-solid fa-boxes-stacked"></i>

		<h1>

			Product Inventory

		</h1>

		<p>

			View and manage all product records
			through a modern and organized
			product management dashboard.

		</p>

	</div>

	<!-- SHOW BUTTON -->

	<form action="ShowProductDataController"
		method="post">

		<div class="text-center">

			<button type="submit"
				class="btn btn-custom btn-show">

				<i class="fa-solid fa-eye"></i>

				&nbsp;

				Show All Products

			</button>

		</div>

	</form>

	<!-- TABLE -->

	<div class="table-container">

		<table class="table">

			<thead>

				<tr>

					<th>Product ID</th>

					<th>Product Name</th>

					<th>Description</th>

					<th>Category</th>

					<th>Price</th>

					<th>Stock Level</th>

					<th>Action</th>

				</tr>

			</thead>

			<tbody>

			<%

			List<ShowProductData> productList =
			(List<ShowProductData>) request.getAttribute("productList");

			if (productList != null &&
				!productList.isEmpty()) {

				for (ShowProductData product : productList) {

			%>

				<tr>

					<td>

						<%= product.getProductID() %>

					</td>

					<td>

						<%= product.getProductName() %>

					</td>

					<td>

						<%= product.getDescription() %>

					</td>

					<td>

						<%= product.getCategory() %>

					</td>

					<td>

						₹ <%= product.getPrice() %>

					</td>

					<td>

						<%= product.getStockLevel() %>

					</td>

					<td>

						<!-- EDIT BUTTON -->

						<a href="updateproductdata.jsp?productID=<%= product.getProductID() %>"
							class="btn-edit">

							<i class="fa-solid fa-pen-to-square"></i>

							Edit

						</a>

						<!-- DELETE BUTTON -->

						<a href="deleteproductdata?productId=<%= product.getProductID() %>"
	class="btn-delete"

	onclick="return confirm('Are you sure you want to delete this product?');">

	<i class="fa-solid fa-trash"></i>

	Delete

</a>

					</td>

				</tr>

			<%

				}

			} else {

			%>

				<tr>

					<td colspan="7"
						class="empty-message">

						No product data available.

					</td>

				</tr>

			<%

			}

			%>

			</tbody>

		</table>

	</div>

	<!-- FOOTER BUTTON -->

	<div class="footer-btn">

		<a href="home.jsp"
			class="btn btn-custom btn-home">

			<i class="fa-solid fa-house"></i>

			&nbsp;

			Return to Dashboard

		</a>

	</div>

</div>

<!-- Bootstrap JS -->

<script
	src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>

<script
	src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>

<script
	src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>

</html>