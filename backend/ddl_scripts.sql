

# Smart Plot Investment Portal

## Database DDL Scripts

### Project

**Smart Plot Investment Portal (SPIP)**

### Technologies

* Backend: Node.js + Express.js
* Database: MySQL
* Version Control: GitHub

---

# 1. Introduction

This document defines the **Data Definition Language (DDL) scripts** used to create the database schema for the **Smart Plot Investment Portal**.

The database is responsible for storing:

* User information
* Plot details
* Investment records
* Payment transactions

The schema ensures **data integrity, scalability, and efficient relational mapping** between system entities.

---

# 2. Create Database

```sql
CREATE DATABASE spip;

USE spip;
```

This command creates the main database used by the backend server.

---

# 3. Users Table

The **users table** stores registered users of the system.

```sql
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Attributes

| Column     | Description                     |
| ---------- | ------------------------------- |
| user_id    | Unique identifier for each user |
| name       | Full name of the user           |
| email      | User login email                |
| password   | Encrypted password              |
| phone      | Contact number                  |
| created_at | Account creation timestamp      |

---

# 4. Plots Table

The **plots table** stores details of land plots available for investment.

```sql
CREATE TABLE plots (
    plot_id INT AUTO_INCREMENT PRIMARY KEY,
    plot_number VARCHAR(50) NOT NULL,
    location VARCHAR(150),
    size DECIMAL(10,2),
    price DECIMAL(12,2),
    status VARCHAR(20) DEFAULT 'AVAILABLE'
);
```

### Attributes

| Column      | Description               |
| ----------- | ------------------------- |
| plot_id     | Unique plot identifier    |
| plot_number | Plot reference number     |
| location    | Location of the plot      |
| size        | Plot size (square meters) |
| price       | Plot price                |
| status      | Plot availability         |

---

# 5. Investments Table

The **investments table** records investments made by users in plots.

```sql
CREATE TABLE investments (
    investment_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    plot_id INT,
    investment_amount DECIMAL(12,2),
    investment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (plot_id) REFERENCES plots(plot_id)
);
```

### Relationship

* A **user can invest in multiple plots**
* A **plot can receive investments from multiple users**

---

# 6. Payments Table

The **payments table** stores payment transaction details related to investments.

```sql
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    investment_id INT,
    amount DECIMAL(12,2),
    payment_method VARCHAR(50),
    payment_status VARCHAR(20),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (investment_id) REFERENCES investments(investment_id)
);
```

### Attributes

| Column         | Description                |
| -------------- | -------------------------- |
| payment_id     | Unique payment transaction |
| investment_id  | Associated investment      |
| amount         | Payment amount             |
| payment_method | Payment mode               |
| payment_status | Status of payment          |
| payment_date   | Transaction timestamp      |

---

# 7. Database Relationships

| Entity                 | Relationship |
| ---------------------- | ------------ |
| Users → Investments    | One-to-Many  |
| Plots → Investments    | One-to-Many  |
| Investments → Payments | One-to-Many  |

---

# 8. Schema Summary

The database schema contains **four core tables**:

1. `users`
2. `plots`
3. `investments`
4. `payments`

These tables form the foundation for the backend services of the **Smart Plot Investment Portal**, enabling:

* User registration and authentication
* Plot management
* Investment tracking
* Payment processing

---

# 9. Backend Connectivity

The backend server connects to the database using the **mysql2 driver** in a **Node.js + Express** environment.

Example connection configuration:

```javascript
const mysql = require("mysql2");

const connection = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "your_password",
  database: "spip",
  port: 3305
});
```

---

# 10. Conclusion

This DDL script establishes the core database schema required to support the functionality of the **Smart Plot Investment Portal**.
The schema ensures proper relational mapping between users, plots, investments, and payments while maintaining referential integrity through foreign key constraints.

---

