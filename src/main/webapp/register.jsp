<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Apna Bazaar - User Registration</title>
    <style>
        /* Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f1f3f6; /* Flipkart light background */
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        form {
            background: #fff;
            width: 380px;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
        }

        .brand {
            text-align: center;
            font-size: 22px;
            font-weight: bold;
            color: #2874f0; /* Flipkart blue */
            margin-bottom: 15px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        label {
            font-size: 14px;
            font-weight: bold;
            color: #555;
            display: block;
            margin-bottom: 6px;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="tel"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            transition: border 0.3s;
        }

        input:focus {
            border-color: #2874f0;
            outline: none;
        }

        input[type="submit"] {
            width: 100%;
            padding: 12px;
            background: #fb641b; /* Flipkart orange button */
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
        }

        input[type="submit"]:hover {
            background: #e55b16;
        }

        p {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }

        p a {
            color: #2874f0;
            text-decoration: none;
            font-weight: bold;
        }

        p a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form action="${pageContext.request.contextPath}/user/register" method="post">
        <div class="brand">Apna Bazaar</div>
        <h2>Create a New Account</h2>
        
        <label for="name">Name:</label>
        <input type="text" id="name" name="name" required>

        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required>

        <label for="password">Password:</label>
        <input type="password" id="password" name="password" required>

        <label for="phone">Phone:</label>
        <input type="tel" id="phone" name="phone">

        <input type="submit" value="Register">

        <!-- Login Option -->
        <p>Already have an account? <a href="login.jsp">Login here</a></p>
    </form>
</body>
</html>
