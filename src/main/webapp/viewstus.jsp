<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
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
            max-width: 950px;
            margin: 30px auto;
            background: rgba(255, 255, 255, 0.6);
            padding: 30px;
            border-radius: 25px;
            border: 2px solid #444;
            display: none;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            background: rgba(255, 255, 255, 0.85);
        }

        th, td {
            padding: 10px;
            text-align: center;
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
        <table border='1'>
            <tr>
                <th>Id</th>
                <th>Name</th>
                <th>Email</th>
                <th>Age</th>
                <th>Gender</th>
                <th>Mobile</th>
                <th>Course</th>
                <th>Address</th>
                <th>Edit</th>
                <th>Delete</th>
            </tr>
            <c:forEach var="student" items="${stuList}">
                <tr>
                    <td>${student.id}</td>
                    <td>${student.name}</td>
                    <td>${student.email}</td>
                    <td>${student.age}</td>
                    <td>${student.gender}</td>
                    <td>${student.mobile}</td>
                    <td>${student.course}</td>
                    <td>${student.address}</td>
                    <td>
                        <a href="edit.jsp?id=${student.id}&name=${student.name}&email=${student.email}&age=${student.age}&gender=${student.gender}&mobile=${student.mobile}&course=${student.course}&address=${student.address}">Edit</a>
                    </td>
                    <td>
                        <a href="delete?id=${student.id}">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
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
