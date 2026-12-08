<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Student Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
            padding-top: 150px;
            transition: background-image 0.5s ease;
        }

        .welcome-bar {
            position: fixed;
            top: 0;
            width: 100%;
            text-align: center;
            padding: 15px 0;
            font-size: 24px;
            font-weight: bold;
            color: whitesmoke;
            z-index: 1000;
        }

        nav {
            position: fixed;
            top: 55px;
            width: 100%;
            display: flex;
            justify-content: center;
            gap: 30px;
            padding: 15px 0;
            z-index: 999;
            background-color: transparent;
        }

        nav a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            font-size: 18px;
            cursor: pointer;
        }

        nav a:hover {
            text-decoration: underline;
            color: bisque;
        }

        .container {
            max-width: 500px;
            margin: 30px auto;
            background: rgba(255, 255, 255, 0.6);
            padding: 30px;
            border-radius: 25px;
            border: 2px solid #444;
            display: none;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-top: 12px;
            font-weight: bold;
        }

        input {
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #aaa;
            border-radius: 5px;
        }

        button {
            margin-top: 20px;
            padding: 12px;
            background-color: lightblue;
            color: white;
            border: none;
            border-radius: 25px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #005f9e;
        }
    </style>
</head>

<body>
    <% 
        String email = (String)session.getAttribute("email");
        if(email == null){
            response.sendRedirect("login.jsp");
        }
    %>
    <div class="welcome-bar">
        <h3>WELCOME TO STUDENT MANAGEMENT SYSTEM</h3>
    </div>

    <nav>
        <a href="admin.jsp">Home</a>
        <a href="findAll">View Students</a>
        <a href="search.jsp">Search Student</a>
        <a href="logout">Logout</a>
    </nav>

    <div id="home" class="container">
        <h2>Welcome to <%=session.getAttribute("email")%></h2>
        <form action='findByEmail'>
            <h1 style="text-align: center;">Search Student Here</h1>
            <% if(request.getAttribute("status") != null){ %>
                <h1 style="text-align: center;"><%=request.getAttribute("status")%></h1>
            <% } %>
            <label for="loginEmail">Email</label>
            <input type="text" name="email" required />
            <button type="submit">Search</button>
        </form>
    </div>

    <script>
        function showSection(sectionId) {
            document.getElementById(sectionId).style.display = 'block';
            document.body.style.backgroundImage = 'url(https://thumbs.dreamstime.com/b/anime-style-classroom-scene-students-immersed-dreamy-atmosphere-evoking-school-life-education-surreal-learning-411403895.jpg)';
        }
        showSection('home');
    </script>
</body>

</html>
