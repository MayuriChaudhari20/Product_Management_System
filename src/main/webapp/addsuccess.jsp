<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Product Added Successfully</title>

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

<!-- Redirect -->
<meta http-equiv="refresh"
	content="3;url=home.jsp">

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

	background:
	linear-gradient(
	135deg,
	#0f172a,
	#1e3a8a,
	#2563eb);

	background-size: cover;

	font-family: 'Poppins', sans-serif;

	color: white;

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

/* SUCCESS CARD */

.success-card {

	position: relative;
	z-index: 10;

	width: 100%;
	max-width: 550px;

	padding: 55px 45px;

	text-align: center;

	border-radius: 28px;

	background: rgba(255,255,255,0.10);

	backdrop-filter: blur(18px);

	border: 1px solid rgba(255,255,255,0.15);

	box-shadow:
	0 20px 50px rgba(0,0,0,0.35);

	color: white;
}

/* ICON */

.success-icon {

	width: 110px;
	height: 110px;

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

	box-shadow:
	0 10px 30px rgba(0,0,0,0.25);

	margin-bottom: 30px;
}

.success-icon i {

	font-size: 52px;

	color: #ffffff;
}

/* TITLE */

.success-card h1 {

	font-size: 2.8rem;

	font-weight: 700;

	margin-bottom: 18px;
}

/* TEXT */

.success-message {

	font-size: 1.1rem;

	line-height: 1.8;

	color: #dbeafe;

	margin-bottom: 25px;
}

/* LOADER */

.loader {

	width: 55px;
	height: 55px;

	margin: auto;

	border: 5px solid rgba(255,255,255,0.25);

	border-top: 5px solid #ffffff;

	border-radius: 50%;

	animation: spin 1s linear infinite;
}

@keyframes spin {

	100% {

		transform: rotate(360deg);
	}
}

/* BUTTON */

.home-btn {

	display: inline-block;

	margin-top: 30px;

	padding: 12px 28px;

	border-radius: 50px;

	background: white;

	color: #2563eb;

	font-weight: 600;

	text-decoration: none;

	transition: 0.3s;
}

.home-btn:hover {

	text-decoration: none;

	background: #dbeafe;

	color: #1e3a8a;

	transform: translateY(-2px);
}

/* RESPONSIVE */

@media(max-width: 768px) {

	.success-card {

		margin: 20px;

		padding: 40px 25px;
	}

	.success-card h1 {

		font-size: 2rem;
	}
}

</style>

</head>

<body>

<div class="success-card">

	<!-- ICON -->

	<div class="success-icon">

		<i class="fa-solid fa-circle-check"></i>

	</div>

	<!-- TITLE -->

	<h1>

		Product Added

	</h1>

	<!-- MESSAGE -->

	<p class="success-message">

		The product has been successfully added
		to the Product Management System.

		You will be redirected to the dashboard
		shortly.

	</p>

	<!-- LOADER -->

	<div class="loader"></div>

	<!-- BUTTON -->

	<a href="home.jsp"
		class="home-btn">

		Return to Dashboard

	</a>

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