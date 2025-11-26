<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>
    <style>
        body {
            font-family: Arial;
            background: #f2f2f2;
            padding: 30px;
        }
        .box {
            width: 400px;
            margin: auto;
            background: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
            text-align: center;
        }
        a {
            text-decoration: none;
            display: block;
            margin: 10px;
            background: #007bff;
            color: white;
            padding: 10px;
            border-radius: 5px;
        }
        a:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

<div class="box">
    <h2>User Dashboard</h2>

    <a href="view.jsp">View Books</a>
    <a href="issue.jsp">Issue a Book</a>
    <a href="viewIssued.jsp">View Issued Books</a>
    <a href="logout.jsp">Logout</a>
</div>

</body>
</html>
