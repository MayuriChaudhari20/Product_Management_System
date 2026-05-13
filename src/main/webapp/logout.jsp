<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Logout</title>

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

	height: 100vh;

	display: flex;
	justify-content: center;
	align-items: center;

	background:
	linear-gradient(
	135deg,
	#0f172a,
	#1e3a8a,
	#2563eb);

	overflow: hidden;
}

/* BACKGROUND CIRCLES */

.circle {

	position: absolute;

	border-radius: 50%;

	background: rgba(255,255,255,0.08);

	backdrop-filter: blur(10px);
}

.circle1 {

	width: 250px;
	height: 250px;

	top: -80px;
	left: -80px;
}

.circle2 {

	width: 300px;
	height: 300px;

	bottom: -120px;
	right: -100px;
}

/* LOGOUT CARD */

.logout-card {

	position: relative;

	width: 100%;
	max-width: 550px;

	padding: 60px 45px;

	border-radius: 30px;

	background: rgba(255,255,255,0.12);

	backdrop-filter: blur(18px);

	box-shadow:
	0 10px 40px rgba(0,0,0,0.35);

	text-align: center;

	color: white;

	z-index: 10;
}

/* ICON */

.logout-icon {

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
	#3b82f6,
	#60a5fa);

	box-shadow:
	0 10px 25px rgba(59,130,246,0.4);

	margin-bottom: 30px;
}

.logout-icon i {

	font-size: 45px;
	color: white;
}

/* HEADING */

.logout-card h1 {

	font-size: 2.8rem;
	font-weight: 700;

	margin-bottom: 20px;
}

/* TEXT */

.logout-card p {

	font-size: 1.1rem;

	line-height: 1.9;

	color: #dbeafe;

	margin-bottom: 35px;
}

/* BUTTON */

.btn-login {

	padding: 14px 35px;

	border-radius: 50px;

	background: white;

	color: #2563eb;

	font-weight: 600;

	border: none;

	font-size: 1rem;

	text-decoration: none;

	display: inline-block;

	transition: 0.3s;
}

.btn-login:hover {

	background: #dbeafe;

	color: #1e3a8a;

	transform: translateY(-3px);

	text-decoration: none;
}

/* LOADING */

.redirect-text {

	margin-top: 25px;

	font-size: 0.95rem;

	color: #cbd5e1;
}

.spinner-border {

	width: 2rem;
	height: 2rem;

	margin-top: 15px;

	color: white;
}

/* RESPONSIVE */

@media(max-width: 768px) {

	.logout-card {

		margin: 20px;

		padding: 45px 25px;
	}

	.logout-card h1 {

		font-size: 2.2rem;
	}
}

</style>

<!-- Auto Redirect -->
<meta http-equiv="refresh"
	content="3;url=signup.jsp">

</head>

<body>

<!-- BACKGROUND -->

<div class="circle circle1"></div>

<div class="circle circle2"></div>

<!-- LOGOUT CARD -->

<div class="logout-card">

	<div class="logout-icon">

		<i class="fa-solid fa-right-from-bracket"></i>

	</div>

	<h1>

		Logout Successful

	</h1>

	<p>

		You have successfully logged out from the
		Product Management System.

		Thank you for using our platform.
		You will be redirected shortly.

	</p>

	<a href="signup.jsp"
		class="btn btn-login">

		Back to Signup

	</a>

	<div class="redirect-text">

		Redirecting in a few seconds...

	</div>

	<div class="spinner-border"
		role="status">

		<span class="sr-only">
			Loading...
		</span>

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