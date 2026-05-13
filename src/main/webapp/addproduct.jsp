<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Add Product</title>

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

	display: flex;
	justify-content: center;
	align-items: center;

	padding: 40px 15px;

	background:
	linear-gradient(
	135deg,
	#0f172a,
	#1e3a8a,
	#2563eb,
	#38bdf8);

	overflow-x: hidden;
}

/* MAIN CARD */

.product-card {

	width: 100%;
	max-width: 700px;

	background: rgba(255,255,255,0.12);

	backdrop-filter: blur(15px);

	border-radius: 25px;

	padding: 45px;

	box-shadow: 0 15px 40px rgba(0,0,0,0.35);

	border: 1px solid rgba(255,255,255,0.15);

	color: white;
}

/* HEADER */

.product-header {

	text-align: center;

	margin-bottom: 35px;
}

.product-header i {

	font-size: 60px;

	margin-bottom: 15px;

	color: #dbeafe;
}

.product-header h2 {

	font-size: 2.5rem;
	font-weight: 700;

	margin-bottom: 10px;
}

.product-header p {

	color: #dbeafe;

	font-size: 1rem;
}

/* LABELS */

.form-group label {

	font-weight: 600;

	margin-bottom: 8px;
}

/* INPUTS */

.form-control {

	height: 52px;

	border-radius: 12px;

	border: none;

	padding-left: 15px;

	background: rgba(255,255,255,0.15);

	color: white;

	margin-top: 5px;
}

textarea.form-control {

	height: auto;

	padding-top: 12px;
}

.form-control::placeholder {

	color: #dbeafe;
}

.form-control:focus {

	background: rgba(255,255,255,0.22);

	box-shadow: 0 0 10px rgba(255,255,255,0.3);

	color: white;
}

/* SELECT OPTION */

select.form-control option {

	color: black;
}

/* BUTTON */

.btn-save {

	width: 100%;

	height: 52px;

	border: none;

	border-radius: 12px;

	background: white;

	color: #2563eb;

	font-size: 1rem;
	font-weight: 700;

	margin-top: 15px;

	transition: 0.3s;
}

.btn-save:hover {

	background: #dbeafe;

	transform: translateY(-2px);

	box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

/* RESPONSIVE */

@media(max-width: 768px) {

	.product-card {

		padding: 35px 25px;
	}

	.product-header h2 {

		font-size: 2rem;
	}
}

</style>

</head>

<body>

<div class="product-card">

	<!-- HEADER -->

	<div class="product-header">

		<i class="fa-solid fa-box-open"></i>

		<h2>

			Add New Product

		</h2>

		<p>

			Add product details efficiently using
		our product management form.

		</p>

	</div>

	<!-- FORM -->

	<form action="addproduct"
		method="post">

		<div class="form-group">

			<label for="productName">

				Product Name

			</label>

			<input type="text"
				class="form-control"
				id="productName"
				name="productName"
				placeholder="Enter product name"
				required>

		</div>

		<div class="form-group">

			<label for="description">

				Description

			</label>

			<textarea class="form-control"
				id="description"
				name="description"
				rows="4"
				placeholder="Enter product description"
				required></textarea>

		</div>

		<div class="form-group">

			<label for="category">

				Category

			</label>

			<select class="form-control"
				id="category"
				name="category"
				required>

				<option disabled selected>

					Select Category

				</option>

				<option value="Beauty">

					Beauty

				</option>

				<option value="Books">

					Books

				</option>

				<option value="Clothing & Accessories">

					Clothing & Accessories

				</option>

				<option value="Computer & Accessories">

					Computer & Accessories

				</option>

				<option value="Electronics">

					Electronics

				</option>

				<option value="Health & Care">

					Health & Care

				</option>

			</select>

		</div>

		<div class="form-group">

			<label for="price">

				Price

			</label>

			<input type="number"
				step="0.01"
				class="form-control"
				id="price"
				name="price"
				placeholder="Enter product price"
				required>

		</div>

		<div class="form-group">

			<label for="stockLevel">

				Stock Level

			</label>

			<input type="number"
				class="form-control"
				id="stockLevel"
				name="stockLevel"
				placeholder="Enter stock quantity"
				required>

		</div>

		<button type="submit"
			class="btn btn-save">

			Save Product

		</button>

	</form>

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