<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Apna Bazaar - Products</title>
    <style>
        /* Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f1f3f6; /* Flipkart-like light background */
            color: #333;
        }

        .container {
            width: 90%;
            margin: 0 auto;
            padding: 20px 0;
        }

        /* Header / Navbar */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #2874f0;
            padding-bottom: 12px;
            margin-bottom: 20px;
        }

        .brand {
            font-size: 22px;
            font-weight: bold;
            color: #2874f0;
        }

        .nav-links {
            display: flex;
            gap: 15px;
        }

        .nav-links a {
            text-decoration: none;
            background: #fb641b;
            color: #fff;
            padding: 8px 15px;
            border-radius: 4px;
            font-weight: bold;
            transition: background 0.3s;
        }

        .nav-links a:hover {
            background: #e55b16;
        }

        .welcome {
            margin-bottom: 15px;
            font-size: 16px;
            font-weight: bold;
            color: #555;
        }

        /* Product grid */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 20px;
        }

        .product-card {
            background: #fff;
            border-radius: 8px;
            padding: 15px;
            text-align: center;
            display: flex;
            flex-direction: column;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
            transition: transform 0.2s;
        }

        .product-card:hover {
            transform: translateY(-5px);
        }

        .product-card img {
            max-width: 100%;
            height: 150px;
            object-fit: cover;
            margin-bottom: 10px;
            border-radius: 4px;
        }

        .product-info h3 {
            font-size: 18px;
            color: #333;
            margin-bottom: 8px;
        }

        .product-info p {
            font-size: 14px;
            color: #666;
            margin-bottom: 8px;
        }

        .product-info h4 {
            font-size: 16px;
            color: #2874f0;
            margin-bottom: 5px;
        }

        .product-info span {
            font-size: 14px;
            color: #888;
        }

        .product-card button {
            background-color: #fb641b; /* Flipkart orange */
            color: white;
            border: none;
            padding: 10px;
            cursor: pointer;
            width: 100%;
            margin-top: auto;
            border-radius: 4px;
            font-weight: bold;
            font-size: 14px;
            transition: background 0.3s;
        }

        .product-card button:hover {
            background-color: #e55b16;
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Header -->
    <div class="header">
        <div class="brand">Apna Bazaar</div>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/cart">View Cart</a>
            <c:if test="${empty sessionScope.user}">
                <a href="login.jsp">Login</a>
            </c:if>
        </div>
    </div>

    <!-- Welcome user -->
    <c:if test="${not empty sessionScope.user}">
        <p class="welcome">Welcome, ${sessionScope.user.name}!</p>
    </c:if>

    <!-- Product List -->
    <div class="product-grid">
        <c:forEach var="product" items="${productList}">
            <div class="product-card">
                <img src="${product.imageUrl}" alt="${product.name}">
                
                <div class="product-info">
                    <h3>${product.name}</h3>
                    <p>${product.description}</p>
                    <h4>Price: ₹${product.price}</h4>
                    <span>In Stock: ${product.stockQuantity}</span>
                </div>

                <form action="${pageContext.request.contextPath}/cart/add" method="post">
                    <input type="hidden" name="productId" value="${product.id}">
                    <button type="submit">Add to Cart</button>
                </form>
            </div>
        </c:forEach>
    </div>
</div>
</body>
</html>
