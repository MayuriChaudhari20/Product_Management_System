<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Update Successful</title>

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

/* SUCCESS CARD */

.success-card {

	width: 100%;
	max-width: 600px;

	padding: 50px 40px;

	border-radius: 28px;

	text-align: center;

	background: rgba(255,255,255,0.12);

	backdrop-filter: blur(18px);

	border: 1px solid rgba(255,255,255,0.15);

	box-shadow:
	0 15px 40px rgba(0,0,0,0.35);

	color: white;

	animation: fadeIn 1s ease;
}

/* ICON */

.success-icon {

	width: 110px;
	height: 110px;

	margin: 0 auto 25px;

	border-radius: 50%;

	display: flex;
	justify-content: center;
	align-items: center;

	background:
	linear-gradient(
	135deg,
	#22c55e,
	#16a34a);

	box-shadow:
	0 10px 30px rgba(34,197,94,0.45);
}

.success-icon i {

	font-size: 50px;

	color: white;
}

/* TEXT */

.success-card h1 {

	font-size: 3rem;

	font-weight: 700;

	margin-bottom: 18px;
}

.success-card p {

	font-size: 1.1rem;

	line-height: 1.8;

	color: #dbeafe;

	margin-bottom: 12px;
}

/* LOADER */

.loader {

	margin: 30px auto 0;

	width: 50px;
	height: 50px;

	border: 5px solid rgba(255,255,255,0.2);

	border-top: 5px solid white;

	border-radius: 50%;

	animation: spin 1s linear infinite;
}

/* ANIMATIONS */

@keyframes spin {

	100% {

		transform: rotate(360deg);
	}
}

@keyframes fadeIn {

	from {

		opacity: 0;
		transform: translateY(30px);
	}

	to {

		opacity: 1;
		transform: translateY(0);
	}
}

/* RESPONSIVE */

@media(max-width: 768px) {

	.success-card {

		margin: 20px;
		padding: 35px 25px;
	}

	.success-card h1 {

		font-size: 2.2rem;
	}
}

</style>

</head>

<body>

<div class="success-card">

	<!-- SUCCESS ICON -->

	<div class="success-icon">

		<i class="fa-solid fa-check"></i>

	</div>

	<!-- TITLE -->

	<h1>

		Product Updated

	</h1>

	<!-- MESSAGE -->

	<p>

		Your product information has been
		updated successfully.

	</p>

	<p>

		You will be redirected to the
		home page shortly.

	</p>

	<!-- LOADER -->

	<div class="loader"></div>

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