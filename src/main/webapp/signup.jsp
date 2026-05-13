<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Professional Signup</title>

<!-- Bootstrap -->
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

	background:
	linear-gradient(
	135deg,
	#0f172a 0%,
	#1e3a8a 35%,
	#2563eb 70%,
	#38bdf8 100%);

	overflow: hidden;

	position: relative;
}

/* BACKGROUND CIRCLES */

body::before {

	content: "";

	position: absolute;

	width: 400px;
	height: 400px;

	background: rgba(255,255,255,0.08);

	border-radius: 50%;

	top: -120px;
	left: -120px;

	filter: blur(10px);
}

body::after {

	content: "";

	position: absolute;

	width: 350px;
	height: 350px;

	background: rgba(255,255,255,0.08);

	border-radius: 50%;

	bottom: -100px;
	right: -100px;

	filter: blur(10px);
}

/* MAIN CARD */

.signup-container {

	position: relative;
	z-index: 1;

	width: 100%;
	max-width: 950px;

	display: flex;

	border-radius: 25px;

	overflow: hidden;

	box-shadow: 0 15px 40px rgba(0,0,0,0.35);

	background: white;
}

/* LEFT SIDE */

.left-panel {

	width: 50%;

	padding: 60px 50px;

	background:
	linear-gradient(
	135deg,
	#2563eb,
	#1d4ed8,
	#0f172a);

	color: white;

	display: flex;
	flex-direction: column;
	justify-content: center;
}

.left-panel h1 {

	font-size: 3rem;
	font-weight: 700;

	margin-bottom: 20px;
}

.left-panel p {

	font-size: 1rem;

	line-height: 1.8;

	color: #dbeafe;
}

.left-panel .icon {

	font-size: 70px;

	margin-bottom: 25px;
}

/* RIGHT SIDE */

.right-panel {

	width: 50%;

	padding: 60px 50px;

	background: white;
}

.right-panel h2 {

	font-size: 2.5rem;
	font-weight: 700;

	color: #1e293b;

	margin-bottom: 10px;
}

.right-panel p {

	color: #64748b;

	margin-bottom: 30px;
}

/* INPUTS */

.form-group {

	margin-bottom: 22px;
}

.form-group label {

	font-weight: 600;

	color: #1e293b;

	margin-bottom: 8px;
}

.input-box {

	position: relative;
}

.input-box i {

	position: absolute;

	top: 17px;
	left: 15px;

	color: #2563eb;
}

.form-control {

	height: 52px;

	padding-left: 45px;

	border-radius: 12px;

	border: 1px solid #dbeafe;

	background: #f8fafc;

	font-size: 15px;
}

.form-control:focus {

	border-color: #2563eb;

	box-shadow: 0 0 10px rgba(37,99,235,0.2);
}

/* BUTTON */

.btn-signup {

	width: 100%;

	height: 52px;

	border: none;

	border-radius: 12px;

	background:
	linear-gradient(
	135deg,
	#2563eb,
	#1d4ed8);

	color: white;

	font-size: 1rem;
	font-weight: 600;

	margin-top: 10px;

	transition: 0.3s;
}

.btn-signup:hover {

	transform: translateY(-2px);

	box-shadow: 0 8px 20px rgba(37,99,235,0.3);
}

/* LOGIN */

.login-link {

	text-align: center;

	margin-top: 25px;
}

.login-link a {

	color: #2563eb;

	font-weight: 600;

	text-decoration: none;
}

.login-link a:hover {

	text-decoration: underline;
}

/* RESPONSIVE */

@media(max-width: 900px) {

	.signup-container {

		flex-direction: column;

		max-width: 500px;
	}

	.left-panel,
	.right-panel {

		width: 100%;
	}

	.left-panel {

		text-align: center;

		padding: 40px 30px;
	}

	.right-panel {

		padding: 40px 30px;
	}
}

</style>

</head>

<body>

<div class="signup-container">

	<!-- LEFT SIDE -->

	<div class="left-panel">

		<div class="icon">

			<i class="fa-solid fa-box-open"></i>

		</div>

		<h1>

			Product Management System

		</h1>

		<p>

			<p>

	Create your professional account and
	access a smart product management
	platform designed to simplify product
	handling, improve organization, and
	manage product records efficiently
	through a secure and user-friendly
	dashboard.

</p>

		</p>

	</div>

	<!-- RIGHT SIDE -->

	<div class="right-panel">

		<h2>

			Sign Up

		</h2>

		<p>

			Create your account to continue

		</p>

		<form action="signup" method="post">

			<div class="form-group">

				<label>

					Username

				</label>

				<div class="input-box">

					<i class="fa-solid fa-user"></i>

					<input type="text"
						class="form-control"
						name="username"
						placeholder="Enter username"
						required>

				</div>

			</div>

			<div class="form-group">

				<label>

					Email Address

				</label>

				<div class="input-box">

					<i class="fa-solid fa-envelope"></i>

					<input type="email"
						class="form-control"
						name="email"
						placeholder="Enter email"
						required>

				</div>

			</div>

			<div class="form-group">

				<label>

					Password

				</label>

				<div class="input-box">

					<i class="fa-solid fa-lock"></i>

					<input type="password"
						class="form-control"
						name="password"
						placeholder="Enter password"
						required>

				</div>

			</div>

			<button type="submit"
				class="btn btn-signup">

				Create Account

			</button>

		</form>

		<div class="login-link">

			Already have an account?

			<a href="login.jsp">

				Login

			</a>

		</div>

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