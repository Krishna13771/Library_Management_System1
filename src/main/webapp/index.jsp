<!DOCTYPE html>
<html>
<head>
    <title>Library Management System</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            width: 420px;
            background: #ffffff;
            padding: 35px 35px;
            border-radius: 18px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.25);
            animation: fadeIn 1s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); opacity: 1; }
        }

        h1 {
            text-align: center;
            margin-bottom: 25px;
            font-size: 28px;
            font-weight: 800;
            color: #1e3c72;
        }

        .sub-heading {
            text-align: center;
            margin: 18px 0 10px;
            font-size: 17px;
            font-weight: 600;
            color: #444;
        }

        .menu-btn {
            display: block;
            width: 100%;
            padding: 14px;
            margin: 10px 0;
            text-align: center;
            background: #1e3c72;
            color: white;
            text-decoration: none;
            font-size: 17px;
            border-radius: 8px;
            transition: 0.3s ease;
            font-weight: 600;
        }

        .menu-btn:hover {
            background: #16325c;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }
    </style>
</head>

<body>

<div class="container">
    <h1>Library Management System</h1>

    <div class="sub-heading">Book Operations</div>
    <a href="addBook.jsp" class="menu-btn">Add New Book</a>
    <a href="view.jsp" class="menu-btn">View All Books</a>

    <div class="sub-heading">Student / Book Issue</div>
    <a href="issue.jsp" class="menu-btn">Issue a Book</a>
    <a href="viewIssued.jsp" class="menu-btn">View Issued Books</a>

    <div class="sub-heading">Login</div>
    <a href="admin.jsp" class="menu-btn">Admin Login</a>
    <a href="user.jsp" class="menu-btn">User DashboSard</a>
</div>

</body>
</html>
