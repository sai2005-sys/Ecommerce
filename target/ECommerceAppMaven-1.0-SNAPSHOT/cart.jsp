<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<html>
<head>
    <title>Your Shopping Cart</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background-color: #f1f3f6;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 85%;
            margin: 30px auto;
            background: #fff;
            padding: 25px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 8px;
        }
        h2 {
            margin: 0 0 15px 0;
            color: #212121;
        }
        a {
            color: #2874f0;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
        hr {
            border: 0;
            border-top: 1px solid #eee;
            margin: 15px 0;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
            font-size: 14px;
        }
        th {
            background-color: #f9f9f9;
            color: #333;
        }
        .total-row {
            font-weight: bold;
            background-color: #fafafa;
        }
        .empty-cart {
            text-align: center;
            padding: 50px;
            font-size: 18px;
            color: #555;
        }
        .checkout-btn {
            background-color: #fb641b;
            color: white;
            border: none;
            padding: 14px 30px;
            font-size: 16px;
            border-radius: 4px;
            cursor: pointer;
            float: right;
            margin-top: 20px;
        }
        .checkout-btn:hover {
            background-color: #e65c16;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Your Shopping Cart</h2>
        <a href="${pageContext.request.contextPath}/products">← Continue Shopping</a>
        <hr>

        <c:if test="${empty sessionScope.cart.items}">
            <div class="empty-cart">
                <p>Your cart is empty.</p>
            </div>
        </c:if>

        <c:if test="${not empty sessionScope.cart.items}">
            <table>
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${sessionScope.cart.items}">
                        <tr>
                            <td>${item.product.name}</td>
                            <td><fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="$"/></td>
                            <td>${item.quantity}</td>
                            <td><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="$"/></td>
                        </tr>
                    </c:forEach>
                </tbody>
                <tfoot>
                    <tr class="total-row">
                        <td colspan="3">Grand Total</td>
                        <td><fmt:formatNumber value="${sessionScope.cart.total}" type="currency" currencySymbol="$"/></td>
                    </tr>
                </tfoot>
            </table>
            <form action="${pageContext.request.contextPath}/checkout" method="post">
                <button class="checkout-btn" type="submit">Proceed to Checkout</button>
            </form>
        </c:if>
    </div>
</body>
</html>
