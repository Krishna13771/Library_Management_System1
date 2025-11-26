<!DOCTYPE html>
<html>
<head>
    <title>Issue a Book</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 55%;
            margin: 40px auto;
            background: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #222;
            font-size: 28px;
            margin-bottom: 30px;
        }

        label {
            font-size: 17px;
            font-weight: bold;
            display: block;
            margin-top: 18px;
            color: #333;
        }

        input {
            width: 95%;
            padding: 10px;
            margin-top: 6px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 16px;
        }

        button {
            background: #007BFF;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 25px;
            font-size: 17px;
        }

        button:hover {
            background: #0056b3;
        }

        a {
            display: block;
            margin-top: 20px;
            font-size: 16px;
            color: #007BFF;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        .links {
            margin-top: 30px;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Issue a Book</h2>

    <form action="issueBook" method="post">

        <label>Book Title:</label>
        <input type="text" name="title" required>

        <label>Student Name:</label>
        <input type="text" name="student" required>

        <label>Issue Date:</label>
        <input type="date" name="issue_date" required>

        <label>Expiry Date:</label>
        <input type="date" name="expiry_date" required>

        <button type="submit">Issue Book</button>
    </form>

    <div class="links">
        <a href="viewIssued.jsp">View Issued Books</a>
        <a href="index.jsp">Back to Home</a>
    </div>
</div>

</body>
</html>
