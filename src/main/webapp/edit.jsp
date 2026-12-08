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
			background-attachment: fixed;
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
        .welcome-bar:hover{
            text-decoration: none;
            color: beige;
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

        input,
        select,
        textarea {
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #aaa;
            border-radius: 5px;
        }

        .gender {
            display: flex;
            justify-content: space-around;
            margin-top: 5px;
        }

        .gender label {
            font-weight: normal;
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
        <form action='edituser'>
            <h1 style="text-align: center;">Edit Student Here</h1>
            
            <% if(request.getAttribute("status") != null){ %>
                <h1 style="text-align: center;"><%=request.getAttribute("status")%></h1>
            <% } %>
            
            <label for="id">Id</label>
            <input type="text" name="id" value='<%=request.getParameter("id") %>' required readonly/>
            
            <label for="name">Name</label>
            <input type="text" name="name" value='<%=request.getParameter("name") %>' required />

            <label for="email">Email</label>
            <input type="text" name="email" value='<%=request.getParameter("email") %>' required/>

            <label for="age">Enter Age</label>
            <input type="text" name="age" value='<%=request.getParameter("age") %>' required />

            <label>Gender</label>
            <div class="gender">
                <label><input type="radio" name="gender" value="male" required /> Male</label>
                <label><input type="radio" name="gender" value="female" required /> Female</label>
                <label><input type="radio" name="gender" value="others" required /> Others</label>
            </div>

            <label for="mobile">Mobile</label>
            <input type="text" name="mobile" value='<%=request.getParameter("mobile") %>' pattern="[0-9]{10}" required />

            <label for="course">Course</label>
            <input type="text" name="course" value='<%=request.getParameter("course") %>' required />

            <label for="address">Address</label>
            <textarea name="address" rows="3" required><%=request.getParameter("address") %></textarea>

            <button type="submit">Update</button>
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
