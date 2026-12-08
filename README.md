## **Student Management System – Project Structure**

Developed using **Java, Spring Boot, Spring Data JPA, Hibernate, MySQL, HTML, CSS and Bootstrap.**

### **1. Project Folder Structure**

```

StudentManagementSystem/
│
├── src/main/java/
│   └── com.example.studentmanagement/
│       │
│       ├── StudentManagementApplication.java
│       │
│       ├── controller/
│       │   └── StudentController.java
│       │
│       ├── model/
│       │   └── Student.java
│       │
│       ├── repository/
│       │   └── StudentRepository.java
│       │
│       └── service/
│           └── StudentService.java
│
├── src/main/resources/
│   │
│   ├── static/
│   │   ├── css/
│   │   │   └── style.css
│   │   └── js/
│   │
│   ├── templates/
│   │   ├── index.html
│   │   ├── add-student.html
│   │   ├── edit-student.html
│   │   └── view-students.html
│   │
│   └── application.properties
│
└── pom.xml

```

### **2. Explanation of Each Layer**

| Layer / File           | Purpose                          |
| ---------------------- | -------------------------------- |
| Controller             | Handles HTTP requests            |
| Model                  | Defines student data and entity  |
| Repository             | Communicates with MySQL database |
| Service                | Contains business logic          |
| Templates              | Provides frontend pages          |
| Static                 | Stores CSS and JavaScript        |
| application.properties | Database configuration           |
| pom.xml                | Manages project dependencies     |

### **3. Project Workflow**

**Frontend**

HTML, CSS, Bootstrap

**Controller Layer**

StudentController

**Service Layer**

StudentService

**Repository Layer**

StudentRepository – Spring Data JPA

**MySQL Database**

Stores student records

### **4. CRUD Operations**

- **Create:** Add new student details.
- **Read:** Display student information.
- **Update:** Modify existing student details.
- **Delete:** Remove student records.

**Interview Explanation:**

"My project is a Student Management System developed using Spring Boot. I followed a layered architecture consisting of Controller, Service, Repository and Model. I used Spring Data JPA and Hibernate for database operations and MySQL to store student information. The application supports complete CRUD operations."
