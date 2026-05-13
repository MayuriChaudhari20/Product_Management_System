<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Home</title>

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
	scroll-behavior: smooth;
}

body {

	min-height: 100vh;

	background:
	linear-gradient(
	135deg,
	#0f172a,
	#1e3a8a,
	#2563eb);

	background-attachment: fixed;

	color: white;
}

/* NAVBAR */

.navbar {

	background: rgba(255,255,255,0.08);

	backdrop-filter: blur(10px);

	padding: 12px 30px;

	box-shadow: 0 4px 15px rgba(0,0,0,0.2);
}

.navbar-brand {

	font-size: 1.5rem;
	font-weight: 700;

	color: white !important;
}

.nav-link {

	color: white !important;

	font-weight: 500;

	margin-left: 15px;

	transition: 0.3s;
}

.nav-link:hover {

	color: #dbeafe !important;

	transform: translateY(-2px);
}

.dropdown-menu {

	border-radius: 12px;

	border: none;

	box-shadow: 0 5px 20px rgba(0,0,0,0.15);
}

.dropdown-item:hover {

	background-color: #2563eb;

	color: white;
}

/* HERO SECTION */

.hero-section {

	display: flex;
	justify-content: center;
	align-items: center;

	min-height: 90vh;

	padding: 30px;

	margin-top: 90px;
}

.hero-card {

	width: 100%;
	max-width: 1200px;

	background: rgba(255,255,255,0.12);

	backdrop-filter: blur(15px);

	border-radius: 25px;

	padding: 70px 50px;

	box-shadow: 0 10px 35px rgba(0,0,0,0.35);
}

.hero-card h1 {

	font-size: 3.5rem;
	font-weight: 700;

	margin-bottom: 25px;
}

.hero-card p {

	font-size: 1.15rem;

	line-height: 2;

	color: #dbeafe;
}

/* HERO IMAGE */

.hero-image {

	max-width: 420px;

	animation: floatImage 4s ease-in-out infinite;

	filter:
	drop-shadow(0 10px 25px rgba(0,0,0,0.35));
}

/* IMAGE ANIMATION */

@keyframes floatImage {

	0% {

		transform: translateY(0px);
	}

	50% {

		transform: translateY(-15px);
	}

	100% {

		transform: translateY(0px);
	}
}

.btn-custom {

	margin-top: 30px;

	padding: 14px 35px;

	font-size: 1rem;
	font-weight: 600;

	border-radius: 50px;

	background: white;

	color: #2563eb;

	border: none;

	transition: 0.3s;
}

.btn-custom:hover {

	background: #dbeafe;

	transform: scale(1.05);
}

/* SECTION */

.section {

	padding: 80px 20px;
}

.section-title {

	text-align: center;

	font-size: 2.8rem;
	font-weight: 700;

	margin-bottom: 50px;
}

/* ABOUT */

.about-card {

	max-width: 1000px;

	margin: auto;

	background: rgba(255,255,255,0.12);

	backdrop-filter: blur(15px);

	border-radius: 25px;

	padding: 50px;

	box-shadow: 0 10px 35px rgba(0,0,0,0.3);

	text-align: center;
}

.about-card p {

	font-size: 1.1rem;

	line-height: 2;

	color: #dbeafe;
}

/* CONTACT */

.contact-container {

	max-width: 1100px;

	margin: auto;
}

.contact-card {

	background: rgba(255,255,255,0.12);

	backdrop-filter: blur(15px);

	border-radius: 25px;

	padding: 40px;

	box-shadow: 0 10px 35px rgba(0,0,0,0.3);

	height: 100%;
}

.contact-card h4 {

	font-weight: 700;

	margin-bottom: 20px;
}

.contact-card p {

	font-size: 1rem;

	line-height: 1.8;

	color: #dbeafe;
}

.contact-card i {

	color: #93c5fd;

	margin-right: 10px;
}

/* MAP */

.map-container iframe {

	width: 100%;

	height: 350px;

	border: none;

	border-radius: 20px;
}

/* FOOTER */

.footer {

	text-align: center;

	padding: 25px;

	font-size: 1rem;

	color: #dbeafe;
}

/* RESPONSIVE */

@media(max-width: 768px) {

	.hero-card h1 {

		font-size: 2.5rem;
	}

	.hero-card {

		padding: 50px 25px;
	}

	.about-card {

		padding: 35px 25px;
	}
}

</style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-dark fixed-top">

	<a class="navbar-brand" href="#">

		<i class="fa-solid fa-box-open"></i>
		Product Management

	</a>

	<button class="navbar-toggler"
		type="button"
		data-toggle="collapse"
		data-target="#navbarNav">

		<span class="navbar-toggler-icon"></span>

	</button>

	<div class="collapse navbar-collapse"
	id="navbarNav">

	<ul class="navbar-nav mx-auto">

		<li class="nav-item">

			<a class="nav-link"
				href="#home">

				Home

			</a>

		</li>

		<li class="nav-item dropdown">

			<a class="nav-link dropdown-toggle"
				href="#"
				id="productDropdown"
				role="button"
				data-toggle="dropdown">

				Product

			</a>

			<div class="dropdown-menu">

				<a class="dropdown-item"
					href="addproduct.jsp">

					Add Product

				</a>

				<a class="dropdown-item"
					href="showproduct.jsp">

					Show Product

				</a>

				<!--  <a class="dropdown-item"
					href="updateproductdata.jsp">

					Update Product

				</a>-->

				<a class="dropdown-item"
					href="deleteproductdata.jsp">

					Delete Product

				</a>

			</div>

		</li>

		<li class="nav-item">

			<a class="nav-link"
				href="#about">

				About Us

			</a>

		</li>

		<li class="nav-item">

			<a class="nav-link"
				href="#contact">

				Contact

			</a>

		</li>

	</ul>

	<ul class="navbar-nav">

		<li class="nav-item">

			<a class="nav-link"
				href="logout.jsp">

				Logout

			</a>

		</li>

	</ul>

</div>
</nav>

<!-- HERO SECTION -->

<section id="home"
	class="hero-section">

	<div class="hero-card">

		<div class="row align-items-center">

			<!-- LEFT CONTENT -->

			<div class="col-lg-6 text-lg-left text-center">

				<h1>

					Product Management System

				</h1>

				<p>

					Manage your products efficiently with a
					modern and user-friendly dashboard.

					Add, update, view, and delete product
					information seamlessly through a secure
					and organized management system designed
					to simplify product handling and improve
					business productivity.

				</p>

				<a href="showproduct.jsp"
					class="btn btn-custom">

					View Products

				</a>

			</div>

			<!-- RIGHT IMAGE -->

			<div class="col-lg-6 text-center mt-5 mt-lg-0">

				<img
					src="https://cdn-icons-png.flaticon.com/512/1055/1055687.png"
					alt="Product Management"
					class="hero-image img-fluid">

			</div>

		</div>

	</div>

</section>

<!-- ABOUT SECTION -->

<section id="about"
	class="section">

	<h2 class="section-title">

		About Us

	</h2>

	<div class="about-card">

		<p>

			The Product Management System (PMS) is designed
			to simplify and organize product management for
			businesses and organizations.

			This system helps users efficiently manage product
			information including adding new products,
			updating existing records, viewing product
			details, and removing outdated products.

			With a clean interface and smooth navigation,
			the PMS improves productivity, reduces manual
			work, and helps maintain accurate product data
			in one centralized platform.

		</p>

	</div>

</section>

<!-- CONTACT SECTION -->

<section id="contact"
	class="section">

	<h2 class="section-title">

		Contact Us

	</h2>

	<div class="container contact-container">

		<div class="row">

			<div class="col-lg-5 mb-4">

				<div class="contact-card">

					<h4>

						Get In Touch

					</h4>

					<p>

						<i class="fa-solid fa-location-dot"></i>

						Ahmedabad, Gujarat, India

					</p>

					<p>

						<i class="fa-solid fa-envelope"></i>

						productmanagement@gmail.com

					</p>

					<p>

						<i class="fa-solid fa-phone"></i>

						+91 9876543210

					</p>

					<p>

						<i class="fa-solid fa-clock"></i>

						Mon - Sat : 9 AM - 6 PM

					</p>

				</div>

			</div>

			<div class="col-lg-7">

				<div class="map-container">

					<iframe
						src="https://maps.google.com/maps?q=Ahmedabad&t=&z=13&ie=UTF8&iwloc=&output=embed"
						allowfullscreen>
					</iframe>

				</div>

			</div>

		</div>

	</div>

</section>

<!-- FOOTER -->

<div class="footer">

	© 2025 Product Management System |
	Developed by Mayuri G. Chaudhari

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