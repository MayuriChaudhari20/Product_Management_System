<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Login Successful</title>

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

<!-- Auto Redirect -->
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

	height: 100vh;

	display: flex;
	justify-content: center;
	align-items: center;

	background:
	linear-gradient(
	135deg,
	#0f172a,
	#1e3a8a,
	#2563eb,
	#38bdf8);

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
}

body::after {

	content: "";

	position: absolute;

	width: 300px;
	height: 300px;

	background: rgba(255,255,255,0.08);

	border-radius: 50%;

	bottom: -100px;
	right: -100px;
}

/* SUCCESS CARD */

.success-card {

	position: relative;
	z-index: 1;

	width: 100%;
	max-width: 550px;

	padding: 60px 40px;

	text-align: center;

	background: rgba(255,255,255,0.12);

	backdrop-filter: blur(15px);

	border-radius: 25px;

	border: 1px solid rgba(255,255,255,0.2);

	box-shadow: 0 15px 40px rgba(0,0,0,0.3);

	color: white;

	animation: fadeIn 1s ease;
}

/* ICON */

.success-icon {

	width: 110px;
	height: 110px;

	margin: auto;

	border-radius: 50%;

	background: rgba(255,255,255,0.15);

	display: flex;
	justify-content: center;
	align-items: center;

	font-size: 55px;

	color: #22c55e;

	margin-bottom: 25px;

	box-shadow: 0 8px 25px rgba(0,0,0,0.2);
}

/* HEADINGS */

.success-card h1 {

	font-size: 2.8rem;
	font-weight: 700;

	margin-bottom: 15px;
}

.success-card p {

	font-size: 1.1rem;

	line-height: 1.8;

	color: #dbeafe;

	margin-bottom: 30px;
}

/* BUTTON */

.btn-home {

	padding: 12px 35px;

	border-radius: 50px;

	background: white;

	color: #2563eb;

	font-weight: 600;

	font-size: 1rem;

	text-decoration: none;

	transition: 0.3s;
}

.btn-home:hover {

	text-decoration: none;

	background: #dbeafe;

	color: #1e3a8a;

	transform: translateY(-2px);

	box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

/* ANIMATION */

@keyframes fadeIn {

	from {

		opacity: 0;
		transform: translateY(20px);
	}

	to {

		opacity: 1;
		transform: translateY(0);
	}
}

/* RESPONSIVE */

@media(max-width: 600px) {

	.success-card {

		margin: 20px;

		padding: 40px 25px;
	}

	.success-card h1 {

		font-size: 2rem;
	}

	.success-card p {

		font-size: 1rem;
	}
}

</style>

</head>

<body>

<div class="success-card">

	<div class="success-icon">

		<i class="fa-solid fa-circle-check"></i>

	</div>

	<h1>

		Login Successful!

	</h1>

	<p>

		Welcome back to the Product Management System.
		You have successfully logged in and will be
		redirected to the dashboard shortly.

	</p>

	<a href="home.jsp"
		class="btn-home">

		Go to Dashboard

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