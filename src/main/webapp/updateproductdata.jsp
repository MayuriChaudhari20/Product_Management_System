<%@ page import="java.sql.*" %>

<%
String productId = request.getParameter("productID");

String productName = "";
String description = "";
String category = "";
double price = 0.0;
int stockLevel = 0;

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

    Class.forName("com.mysql.jdbc.Driver");

    con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/product",
            "root",
            "");

    String sql="SELECT ProductName,Description,Category,Price,StockLevel FROM products WHERE ProductID=?";

    ps = con.prepareStatement(sql);

    ps.setInt(1,Integer.parseInt(productId));

    rs = ps.executeQuery();

    if(rs.next()){

        productName = rs.getString("ProductName");
        description = rs.getString("Description");
        category = rs.getString("Category");
        price = rs.getDouble("Price");
        stockLevel = rs.getInt("StockLevel");

    }else{

        out.println("<h2 style='color:red'>No Product Found</h2>");

    }

}catch(Exception e){

    out.println("<pre>");
    e.printStackTrace(new java.io.PrintWriter(out));
    out.println("</pre>");

}finally{

    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();

}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
	content="width=device-width, initial-scale=1.0">

<title>Update Product</title>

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

	margin: 0;
	padding: 0;

	background:
	linear-gradient(
	135deg,
	#0f172a,
	#1e3a8a,
	#2563eb);

	font-family: 'Poppins', sans-serif;

	display: flex;
	justify-content: center;
	align-items: center;

	min-height: 100vh;
padding: 20px;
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

	background: rgba(59,130,246,0.18);

	border-radius: 50%;

	bottom: -120px;
	right: -120px;

	filter: blur(30px);
}

/* MAIN CARD */

.update-container {

	position: relative;
	z-index: 10;

	width: 100%;
	max-width: 750px;

	padding: 45px;

	border-radius: 28px;

	background: rgba(255,255,255,0.10);

	backdrop-filter: blur(18px);

	border: 1px solid rgba(255,255,255,0.15);

	box-shadow:
	0 20px 50px rgba(0,0,0,0.35);

	color: white;
}

/* HEADER */

.header {

	text-align: center;

	margin-bottom: 35px;
}

.header i {

	font-size: 55px;

	margin-bottom: 15px;

	color: #dbeafe;
}

.header h2 {

	font-size: 2.8rem;

	font-weight: 700;

	margin-bottom: 10px;
}

.header p {

	color: #dbeafe;

	font-size: 1rem;

	line-height: 1.7;
}

/* FORM */

.form-group {

	margin-bottom: 22px;
}

.form-group label {

	font-weight: 600;

	margin-bottom: 8px;

	display: block;

	color: #f8fafc;
}

.form-control {

	height: 52px;

	border-radius: 14px;

	border: 1px solid rgba(255,255,255,0.15);

	background: rgba(255,255,255,0.12);

	color: white;

	padding-left: 15px;

	font-size: 0.95rem;
	font-weight: 500;
}

/* READONLY PRODUCT ID FIELD */

#productId {

	background: rgba(255,255,255,0.22);

	color: #ffffff !important;

	font-size: 1rem;

	font-weight: 600;

	letter-spacing: 1px;
}

/* PLACEHOLDER */

.form-control::placeholder {

	color: #dbeafe;
}

/* FIX FOR READONLY TEXT */

.form-control[readonly] {

	color: #ffffff !important;

	opacity: 1;
}
.form-control:focus {

	box-shadow: none;

	border-color: #93c5fd;

	background: rgba(255,255,255,0.18);

	color: white;
}

.form-control::placeholder {

	color: #dbeafe;
}

textarea.form-control {

	height: auto;

	padding-top: 12px;
}

select option {

	color: black;
}

/* BUTTON */

.btn-save {

	width: 100%;

	height: 55px;

	border: none;

	border-radius: 15px;

	font-size: 1rem;

	font-weight: 600;

	background:
	linear-gradient(
	135deg,
	#ffffff,
	#dbeafe);

	color: #2563eb;

	transition: 0.3s;
}

.btn-save:hover {

	transform: translateY(-2px);

	background:
	linear-gradient(
	135deg,
	#eff6ff,
	#bfdbfe);
}

/* RESPONSIVE */

@media(max-width: 768px) {

	.update-container {

		padding: 30px 20px;
	}

	.header h2 {

		font-size: 2rem;
	}
}

</style>

</head>

<body>

<div class="update-container">

	<!-- HEADER -->

	<div class="header">

		<i class="fa-solid fa-pen-to-square"></i>

		<h2>

			Update Product

		</h2>

		<p>

			Update and manage product information
			through a secure and professional
			product management dashboard.

		</p>

	</div>

	<!-- FORM -->

	<form action="updateproduct"
		method="post">

		<div class="form-group">

			<label for="productId">

				Product ID

			</label>

			<input type="text"
				class="form-control"
				id="productId"
				name="productId"
				value="<%= productId %>"
				readonly>

		</div>

		<div class="form-group">

			<label for="productName">

				Product Name

			</label>

			<input type="text"
class="form-control"
id="productName"
name="productName"
value="<%=productName%>"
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
				required><%= description %></textarea>

		</div>

		<div class="form-group">

			<label for="category">

				Category

			</label>

			<select class="form-control" id="category" name="category">

<option value="Beauty" <%=category.equals("Beauty")?"selected":""%>>Beauty</option>

<option value="Books" <%=category.equals("Books")?"selected":""%>>Books</option>

<option value="Clothing & Accessories" <%=category.equals("Clothing & Accessories")?"selected":""%>>
Clothing & Accessories
</option>

<option value="Computer & Accessories" <%=category.equals("Computer & Accessories")?"selected":""%>>
Computer & Accessories
</option>

<option value="Electronics" <%=category.equals("Electronics")?"selected":""%>>
Electronics
</option>

<option value="Health & Care" <%=category.equals("Health & Care")?"selected":""%>>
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
value="<%=price%>"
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
value="<%=stockLevel%>"
				placeholder="Enter stock level"
				required>

		</div>

		<button type="submit"
			class="btn btn-save">

			<i class="fa-solid fa-floppy-disk"></i>

			&nbsp;

			Save Changes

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