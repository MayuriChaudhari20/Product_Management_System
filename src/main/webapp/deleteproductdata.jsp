<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Delete Product</title>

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

	padding: 20px;

	background:
	linear-gradient(
	135deg,
	#0f172a,
	#1e3a8a,
	#2563eb);

	overflow: hidden;

	position: relative;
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

	background: rgba(59,130,246,0.25);

	border-radius: 50%;

	bottom: -150px;
	right: -150px;

	filter: blur(35px);
}

/* MAIN CARD */

.delete-card {

	position: relative;
	z-index: 10;

	width: 100%;
	max-width: 550px;

	padding: 50px 40px;

	border-radius: 28px;

	background: rgba(255,255,255,0.10);

	backdrop-filter: blur(18px);

	border: 1px solid rgba(255,255,255,0.15);

	box-shadow:
	0 20px 50px rgba(0,0,0,0.35);

	color: white;
}

/* HEADER */

.delete-header {

	text-align: center;

	margin-bottom: 35px;
}

.delete-icon {

	width: 90px;
	height: 90px;

	margin: auto;

	border-radius: 50%;

	display: flex;
	justify-content: center;
	align-items: center;

	background:
	linear-gradient(
	135deg,
	rgba(255,255,255,0.18),
	rgba(255,255,255,0.08));

	margin-bottom: 20px;

	box-shadow:
	0 10px 25px rgba(0,0,0,0.25);
}

.delete-icon i {

	font-size: 40px;

	color: #ffffff;
}

.delete-header h1 {

	font-size: 2.5rem;

	font-weight: 700;

	margin-bottom: 10px;
}

.delete-header p {

	color: #dbeafe;

	font-size: 1rem;

	line-height: 1.7;
}

/* LABEL */

.form-group label {

	font-size: 1rem;

	font-weight: 600;

	margin-bottom: 10px;

	display: block;
}

/* INPUT */

.form-control {

	height: 55px;

	border-radius: 14px;

	border: 1px solid rgba(255,255,255,0.12);

	background: rgba(255,255,255,0.12);

	color: white;

	padding-left: 18px;

	font-size: 1rem;

	transition: 0.3s;
}

.form-control::placeholder {

	color: #dbeafe;
}

.form-control:focus {

	background: rgba(255,255,255,0.18);

	box-shadow:
	0 0 0 4px rgba(255,255,255,0.08);

	border-color: rgba(255,255,255,0.25);

	color: white;
}

/* BUTTON */

.btn-delete {

	width: 100%;

	height: 56px;

	border: none;

	border-radius: 14px;

	background:
	linear-gradient(
	135deg,
	#ef4444,
	#dc2626);

	color: white;

	font-size: 1rem;
	font-weight: 700;

	margin-top: 10px;

	transition: 0.3s;
}

.btn-delete:hover {

	transform: translateY(-2px);

	box-shadow:
	0 12px 25px rgba(220,38,38,0.35);

	background:
	linear-gradient(
	135deg,
	#f87171,
	#dc2626);
}

/* FOOTER TEXT */

.bottom-text {

	text-align: center;

	margin-top: 22px;

	color: #dbeafe;

	font-size: 0.9rem;
}

/* RESPONSIVE */

@media(max-width: 768px) {

	.delete-card {

		padding: 35px 25px;
	}

	.delete-header h1 {

		font-size: 2rem;
	}
}

</style>

</head>

<body>

<div class="delete-card">

	<!-- HEADER -->

	<div class="delete-header">

		<div class="delete-icon">

			<i class="fa-solid fa-trash"></i>

		</div>

		<h1>

			Delete Product

		</h1>

		<p>

			Remove product records securely from
			the Product Management System using
			the product ID.

		</p>

	</div>

	<!-- FORM -->

	<form action="deleteproductdata"
	method="post"

	onsubmit="return confirm('Are you sure you want to delete this product?');">

		<div class="form-group">

			<label for="productId">

				Product ID

			</label>

			<input type="text"
				class="form-control"
				id="productId"
				name="productId"
				placeholder="Enter product ID"
				required>

		</div>

		<button type="submit"
			class="btn btn-delete">

			<i class="fa-solid fa-trash-can"></i>

			&nbsp;

			Delete Product

		</button>

	</form>

	<div class="bottom-text">

		Product data will be permanently removed
		from the system.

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