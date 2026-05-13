<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Professional Login</title>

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

	position: relative;

	overflow: hidden;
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

/* MAIN CONTAINER */

.login-container {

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

/* LEFT PANEL */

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

.left-panel .icon {

	font-size: 70px;

	margin-bottom: 25px;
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

/* RIGHT PANEL */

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

/* FORM */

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

.btn-login {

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

.btn-login:hover {

	transform: translateY(-2px);

	box-shadow: 0 8px 20px rgba(37,99,235,0.3);
}

/* SIGNUP LINK */

.signup-link {

	text-align: center;

	margin-top: 25px;
}

.signup-link a {

	color: #2563eb;

	font-weight: 600;

	text-decoration: none;
}

.signup-link a:hover {

	text-decoration: underline;
}

/* RESPONSIVE */

@media(max-width: 900px) {

	.login-container {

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

<div class="login-container">

	<!-- LEFT SIDE -->

	<div class="left-panel">

		<div class="icon">

			<i class="fa-solid fa-boxes-stacked"></i>

		</div>

		<h1>

			Product Management System

		</h1>

		<p>
			Manage products efficiently through a
	modern and secure dashboard designed
	to simplify product handling, improve
	organization, and maintain accurate
	product records with ease.

	Securely login to continue.

		</p>

	</div>

	<!-- RIGHT SIDE -->

	<div class="right-panel">

		<h2>

			Login

		</h2>

		<p>

			Welcome back! Please login to continue.

		</p>

		<form action="login" method="post">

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
				class="btn btn-login">

				Login

			</button>

		</form>

		<div class="signup-link">

			Don't have an account?

			<a href="signup.jsp">

				Sign Up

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