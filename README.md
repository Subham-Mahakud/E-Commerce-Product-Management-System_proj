# E-Commerce Product Management System

A monolithic Java web application for managing products with separate Admin and User modules, built using Core Java, Servlets, JSP, JDBC, and Oracle SQL. The application is deployed on Apache Tomcat and follows MVC architecture for clean separation of concerns.

---

## Table of Contents
- [Project Overview](#project-overview)
- [Technologies Used](#technologies-used)
- [Features](#features)
- [Architecture](#architecture)
- [Setup and Installation](#Setup-and-Installation)
- [Usage](#usage)
- [Database](#database)
- [Future Enhancements]
- [Author]

---

## Project Overview

This project is a role-based e-commerce product management system. Admin users can manage products, while regular users can view and purchase products. The system ensures secure authentication using HTTP sessions and cookies and provides a clean interface using JSP and Bootstrap.

The application demonstrates full CRUD (Create, Read, Update, Delete) operations for products and incorporates input validation and exception handling for robustness.

---

## Technologies Used

- **Programming Languages:** Core Java, JSP, HTML, CSS  
- **Web Technologies:** Servlets, Bootstrap (for UI)  
- **Database:** Oracle SQL  
- **Persistence:** JDBC  
- **Server:** Apache Tomcat  
- **Architecture:** MVC (Model-View-Controller)  

---

## Features

### Admin Module
- Login and secure authentication  
- Add, Update, Delete, and View products  
- Input validation for all product details  
- Error handling and informative messages for invalid operations  

### User Module
- User registration and login  
- Browse product catalog with detailed information  
- Select quantity and purchase products  
- View total cost and purchase summary  
- Secure session management  

### Common Features
- Role-based access control  
- Structured exception handling  
- Responsive UI with Bootstrap  
- Clear navigation for Home, Logout, and product pages  

---

## Architecture

The project follows the **MVC architecture**:

- **Model:** Java Beans (`CustomerBean`, `ProductBean`) represent data  
- **View:** JSP pages for front-end interface  
- **Controller:** Servlets handle HTTP requests, session management, and database interaction  
- **Database:** Oracle SQL stores product and user data  

---

## Setup & Installation

1. **Clone the Repository**  
   ```bash
   git clone <repository-url>

2. **Database Setup**  
   1. **Create an Oracle SQL Database**  
      Ensure your database instance is up and accessible.  
   2. **Run SQL Scripts**  
      - Execute the provided SQL scripts to create the following tables:
        - `Customer`
        - `Product`
      - Populate initial data if needed.  

3. **Configure JDBC**  
   - Open the `DBConnection` class.  
   - Update the Oracle database connection details:
     ```java
     String dbURL = "jdbc:oracle:thin:@<host>:<port>:<service_name>";
     String username = "<your-username>";
     String password = "<your-password>";
     ```

4. **Deploy on Tomcat**  
   1. Place the project folder in the `webapps` directory of Tomcat.  
   2. Start Tomcat using the startup script.  
   3. Access the application at:  
      ```
      http://localhost:8080/<project-name>

# Usage

1. **Admin Login**  
   - Use predefined credentials to manage products.

2. **User Registration/Login**  
   - Register as a new user and log in to browse products.

3. **Purchase Flow**  
   - Select the desired quantity, view total cost, and confirm the purchase.

4. **Logout**  
   - Safely log out to end the session.

# Database

## Tables

- **Customer** – stores user details.  
- **Product** – stores product information, including code, name, company, price, and quantity.

## Example SQL Query

```sql
SELECT p.productName, p.productPrice, c.firstName
FROM Product p
JOIN Customer c ON c.customerId = ?
WHERE p.productQuantity > 0;
      ```
# Future Enhancements

- Add product images for a better UI experience.  
- Implement order history for users.  
- Add an admin dashboard with analytics.  
- Introduce role-based access with more granular permissions.  
- Integrate a payment gateway for real transactions.  

# Author

**Subham Mahakud** – Developer