# 🚗 Parking Management System

A web-based **Parking Management System** developed using **Java, JSP, Servlet, JDBC, MySQL, and Apache Tomcat**. This project helps manage vehicle parking operations digitally with user authentication, parking slot booking, and admin management features.

---

# 📌 Features

## 👤 User Features

* User Registration & Login
* Secure Authentication
* Book Parking Slots
* View Booking Details
* Vehicle Entry & Exit Management
* Responsive UI using Bootstrap

## 👨‍💼 Admin Features

* Admin Login
* Manage Parking Bookings
* Monitor Parking Availability
* Manage Users
* Dashboard for Parking Operations

---

# 🛠️ Technologies Used

| Technology    | Purpose               |
| ------------- | --------------------- |
| Java          | Backend Logic         |
| JSP           | Frontend View         |
| Servlet       | Request Handling      |
| JDBC          | Database Connectivity |
| MySQL         | Database              |
| Apache Tomcat | Server                |
| HTML/CSS      | Frontend Design       |
| Bootstrap     | Responsive UI         |
| Git & GitHub  | Version Control       |

---

# 📂 Project Structure

```text
ParkingManagementSystem/
│
├── src/main/java/
│   └── com.parking.servlet/
│
├── src/main/webapp/
│   ├── adminDashboard.jsp
│   ├── login.jsp
│   ├── signup.jsp
│   ├── booking.jsp
│   └── WEB-INF/
│
├── database/
│   └── parking_management.sql
│
├── .gitignore
├── .project
├── .classpath
└── README.md
```

---

# ⚙️ Installation & Setup

## 1️⃣ Clone the Repository

```bash
git clone https://github.com/Pervaz-Hussain/Parking_Management_System.git
```

---

## 2️⃣ Import Project into Eclipse

* Open Eclipse
* Go to:

```text
File → Import → Existing Projects into Workspace
```

* Select the project folder
* Click Finish

---

## 3️⃣ Configure Apache Tomcat

* Install Apache Tomcat 9
* Add Tomcat Server in Eclipse:

```text
Window → Preferences → Server → Runtime Environments
```

* Attach Tomcat Runtime to the project.

---

## 4️⃣ Configure MySQL Database

Create a MySQL database:

```sql
CREATE DATABASE parking_management;
```

Import the SQL file:

```text
database/parking_management.sql
```

---

## 5️⃣ Update Database Credentials

Update your JDBC configuration:

```java
String url = "jdbc:mysql://localhost:3306/parking_management";
String username = "root";
String password = "your_password";
```

---

## 6️⃣ Run the Project

* Start Apache Tomcat Server
* Run the project on server
* Open browser:

```text
http://localhost:8080/ParkingManagementSystem/
```

---

# 🔮 Future Enhancements

* Online Payment Integration
* QR-Based Parking Entry
* Real-Time Slot Availability
* AI-Based Parking Prediction
* Email/SMS Notifications
* Mobile Application Support

---

# 🤝 Contribution

Contributions are welcome.

If you want to contribute:

1. Fork the repository
2. Create a new branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

---

# 📄 License

This project is developed for educational and learning purposes.

---

# 👨‍💻 Author

**Pervaz Md Shoriful Hussain**

* GitHub: [https://github.com/Pervaz-Hussain](https://github.com/Pervaz-Hussain)

---

# ⭐ Support

If you like this project, give it a ⭐ on GitHub.
