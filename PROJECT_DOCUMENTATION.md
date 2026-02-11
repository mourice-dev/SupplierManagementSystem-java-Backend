# SUPPLIER MANAGEMENT SYSTEM (ProCureSys)
# Complete Project Documentation

---

## TABLE OF CONTENTS

1. [Project Proposal](#1-project-proposal)
2. [System Analysis Document](#2-system-analysis-document)
3. [System Design](#3-system-design)
4. [Database Requirements](#4-database-requirements)
5. [Application Implementation](#5-application-implementation)
6. [Business Logic Implementation](#6-business-logic-implementation)
7. [User Interface](#7-user-interface)
8. [Testing Evidence](#8-testing-evidence)
9. [Deployment Requirements](#9-deployment-requirements)
10. [Final Project Report](#10-final-project-report)

---

# 1. PROJECT PROPOSAL

## a) Project Title

**Supplier Management System (ProCureSys)** — A Web-Based Procurement and Supplier Management Platform

## b) Problem Statement

Organizations often face significant challenges in managing their supplier relationships, procurement processes, purchase orders, and payment tracking. Traditional manual approaches using spreadsheets and paper-based systems lead to:

- **Inefficient supplier tracking** — Difficulty maintaining accurate and up-to-date supplier records
- **Delayed procurement approvals** — Manual request routing causes bottlenecks in the procurement pipeline
- **Poor visibility into purchase orders** — Lack of a centralized system for tracking order statuses and deliveries
- **Payment reconciliation issues** — Inconsistent payment tracking leading to duplicate or missed payments
- **No access control** — Sensitive procurement data accessible to unauthorized personnel

There is a clear need for a centralized, web-based system that streamlines supplier management, procurement requests, purchase order tracking, and payment processing with proper authentication and role-based access.

## c) Objectives

### General Objective

To design and develop a web-based Supplier Management System that automates and streamlines the procurement process from supplier registration to payment processing.

### Specific Objectives

1. To develop a user authentication module with login, registration, and session management
2. To implement a supplier management module for registering, updating, and tracking supplier information
3. To create a procurement request module that supports submission and status tracking of item requests
4. To build a purchase order management module for creating, tracking, and managing orders with suppliers
5. To develop a payment tracking module for recording and monitoring payments to suppliers
6. To implement a dashboard that provides an overview of key procurement metrics in real-time
7. To enforce access control using session-based authentication and interceptors

## d) Scope of the System

### In Scope

- User registration and authentication (login/logout)
- Session-based access control with interceptors
- Supplier CRUD management (Create, Read, Update, Delete)
- Procurement request management with status tracking (Pending → Approved)
- Purchase order creation and lifecycle management (Pending → Shipped → Delivered)
- Payment recording, method tracking, and status management (Pending → Processing → Completed)
- Dashboard with real-time statistical overview
- Responsive web UI with Bootstrap 5

### Out of Scope

- Multi-tenant / multi-organization support
- Email notification system
- File/document attachment uploads
- Advanced reporting and analytics with charts
- REST API for third-party integrations

## e) Technologies Used

| Category | Technology | Version |
|----------|-----------|---------|
| Programming Language | Java | 17 |
| Web Framework | Spring MVC | 6.1.4 |
| Database | MySQL | 8.x (via XAMPP) |
| Database Access | Spring JDBC (JdbcTemplate) | 6.1.4 |
| View Technology | JSP (JavaServer Pages) | 3.1 |
| Tag Library | JSTL (Jakarta Standard Tag Library) | 3.0 |
| Servlet API | Jakarta Servlet API | 6.0 |
| Application Server | Apache Tomcat | 10.1 |
| Frontend CSS | Bootstrap | 5.3.2 |
| Icons | Bootstrap Icons | 1.11.3 |
| Typography | Google Fonts (Inter) | - |
| Build Tool | Apache Maven | 3.x |
| IDE | Visual Studio Code | Latest |
| Version Control | Git + GitHub | Latest |

## f) Expected Outcomes

1. A fully functional web-based supplier management system deployed on Apache Tomcat
2. Secure user authentication with session management
3. Complete CRUD operations for Suppliers, Procurement Requests, Purchase Orders, and Payments
4. A real-time dashboard displaying key procurement statistics
5. Clean, modern, responsive user interface
6. Properly normalized MySQL database with relational integrity
7. MVC architecture ensuring separation of concerns and maintainability

---

# 2. SYSTEM ANALYSIS DOCUMENT

## a) Functional Requirements

| ID | Requirement | Module | Priority |
|----|-------------|--------|----------|
| FR01 | Users shall be able to register with username, password, full name, and email | Authentication | High |
| FR02 | Users shall be able to log in with username and password | Authentication | High |
| FR03 | System shall maintain user sessions and redirect unauthenticated users to login | Authentication | High |
| FR04 | Users shall be able to log out which invalidates the session | Authentication | High |
| FR05 | Users shall be able to create new suppliers with name, contact, email, phone, address | Suppliers | High |
| FR06 | Users shall be able to view all suppliers in a table format | Suppliers | High |
| FR07 | Users shall be able to edit existing supplier details | Suppliers | High |
| FR08 | Users shall be able to delete suppliers | Suppliers | High |
| FR09 | Users shall be able to create procurement requests with item name, quantity, cost, department | Requests | High |
| FR10 | Users shall be able to view, edit, and delete procurement requests | Requests | High |
| FR11 | Procurement requests shall have status tracking (Pending, Approved, Rejected) | Requests | High |
| FR12 | Users shall be able to create purchase orders linked to suppliers | Orders | High |
| FR13 | Purchase orders shall track order number, items, quantities, prices, and dates | Orders | High |
| FR14 | Users shall be able to view, edit, and delete purchase orders | Orders | High |
| FR15 | Purchase orders shall have status tracking (Pending, Shipped, Delivered) | Orders | High |
| FR16 | Users shall be able to record payments with amount, method, and supplier | Payments | High |
| FR17 | Payments shall have status tracking (Pending, Processing, Completed) | Payments | High |
| FR18 | Users shall be able to view, edit, and delete payments | Payments | High |
| FR19 | Dashboard shall display total counts for suppliers, orders, requests, and payments | Dashboard | Medium |
| FR20 | Dashboard shall show recent procurement requests and quick actions | Dashboard | Medium |

## b) Non-Functional Requirements

| ID | Requirement | Category |
|----|-------------|----------|
| NFR01 | System shall load pages within 3 seconds under normal conditions | Performance |
| NFR02 | System shall support concurrent users through Tomcat's thread pool | Scalability |
| NFR03 | System shall use session-based authentication to prevent unauthorized access | Security |
| NFR04 | System shall use parameterized queries to prevent SQL injection attacks | Security |
| NFR05 | System shall handle database errors gracefully with proper error messages | Reliability |
| NFR06 | System shall be responsive and work on desktop and tablet screens | Usability |
| NFR07 | System source code shall follow MVC architecture for maintainability | Maintainability |
| NFR08 | System shall be deployable as a WAR file on any Jakarta EE-compatible server | Portability |

## c) User Roles

| Role | Description | Permissions |
|------|-------------|-------------|
| **Admin** | System administrator with full access | Full CRUD on all modules, user management |
| **User** | Standard system user (default role on registration) | CRUD on suppliers, requests, orders, payments; view dashboard |

> **Note:** Both roles currently have the same functional access. The role field is stored in the database to support future role-based access control (RBAC) enhancements.

## d) Use Case Descriptions

### UC01: User Registration
- **Actor:** Unregistered User
- **Precondition:** User is not logged in
- **Main Flow:**
  1. User navigates to `/register`
  2. User fills in username, password, full name, and email
  3. System validates that the username does not already exist
  4. System creates a new user with role "User"
  5. System redirects to login page with a success message
- **Alternative Flow:** If username already exists, display error message

### UC02: User Login
- **Actor:** Registered User
- **Precondition:** User has a valid account
- **Main Flow:**
  1. User navigates to `/login`
  2. User enters username and password
  3. System authenticates credentials against the database
  4. System creates a session with the `loggedInUser` attribute
  5. System redirects to the dashboard
- **Alternative Flow:** If credentials are invalid, display error "Invalid username or password"

### UC03: User Logout
- **Actor:** Authenticated User
- **Main Flow:**
  1. User clicks "Sign Out" in the sidebar
  2. System invalidates the HTTP session
  3. System redirects to the login page

### UC04: Manage Suppliers (CRUD)
- **Actor:** Authenticated User
- **Precondition:** User is logged in
- **Main Flow – Create:**
  1. User clicks "Add Supplier" on the suppliers page
  2. User fills in supplier form (name, contact person, email, phone, address, status)
  3. System saves the supplier to the database
  4. System redirects to the supplier list
- **Main Flow – Read:** User navigates to `/suppliers` and views all suppliers in a table
- **Main Flow – Update:**
  1. User clicks "Edit" on a supplier row
  2. System loads the supplier data into the form
  3. User modifies and submits
  4. System updates the record
- **Main Flow – Delete:**
  1. User clicks "Delete" on a supplier row
  2. System deletes the supplier from the database
  3. System redirects to the supplier list

### UC05: Manage Procurement Requests (CRUD)
- **Actor:** Authenticated User
- **Flow:** Same pattern as UC04 with fields: request number, item name, quantity, estimated cost, department, status, request date, notes

### UC06: Manage Purchase Orders (CRUD)
- **Actor:** Authenticated User
- **Flow:** Same pattern as UC04 with fields: order number, supplier name, item description, quantity, unit price, total amount, status, order date, delivery date

### UC07: Manage Payments (CRUD)
- **Actor:** Authenticated User
- **Flow:** Same pattern as UC04 with fields: payment number, supplier name, amount, payment method, status, payment date

### UC08: View Dashboard
- **Actor:** Authenticated User
- **Main Flow:**
  1. User navigates to `/dashboard`
  2. System queries the database for counts of suppliers, orders, requests, and payments
  3. System displays statistical cards and recent procurement requests
  4. System shows quick action links to add suppliers, view orders, and review payments

---

# 3. SYSTEM DESIGN

## a) System Architecture Diagram (MVC)

The system follows the **Model-View-Controller (MVC)** architecture pattern implemented via Spring MVC.

```
┌─────────────────────────────────────────────────────────────────────┐
│                        CLIENT (Web Browser)                        │
│                    HTML/CSS/JavaScript/Bootstrap                    │
└──────────────────────────────┬──────────────────────────────────────┘
                               │ HTTP Request/Response
                               ▼
┌─────────────────────────────────────────────────────────────────────┐
│                     APACHE TOMCAT 10.1                              │
│  ┌───────────────────────────────────────────────────────────────┐  │
│  │                  AuthInterceptor                              │  │
│  │            (Session Validation Filter)                        │  │
│  └───────────────────────┬───────────────────────────────────────┘  │
│                          ▼                                          │
│  ┌───────────────────────────────────────────────────────────────┐  │
│  │               CONTROLLER LAYER (Spring MVC)                   │  │
│  │  ┌──────────────┐ ┌─────────────────┐ ┌──────────────────┐   │  │
│  │  │AuthController│ │DashboardContrl. │ │SupplierController│   │  │
│  │  └──────────────┘ └─────────────────┘ └──────────────────┘   │  │
│  │  ┌──────────────────┐ ┌───────────────────┐ ┌────────────┐   │  │
│  │  │ProcurementReqCtrl│ │PurchaseOrderCtrl. │ │PaymentCtrl │   │  │
│  │  └──────────────────┘ └───────────────────┘ └────────────┘   │  │
│  └───────────────────────┬───────────────────────────────────────┘  │
│                          ▼                                          │
│  ┌───────────────────────────────────────────────────────────────┐  │
│  │                   SERVICE LAYER                               │  │
│  │  ┌─────────────┐ ┌────────────────┐ ┌─────────────────────┐  │  │
│  │  │ UserService  │ │DashboardService│ │  SupplierService    │  │  │
│  │  └─────────────┘ └────────────────┘ └─────────────────────┘  │  │
│  │  ┌─────────────────────┐ ┌──────────────────┐ ┌───────────┐  │  │
│  │  │ProcurementReqService│ │PurchaseOrderServ.│ │PaymentServ│  │  │
│  │  └─────────────────────┘ └──────────────────┘ └───────────┘  │  │
│  └───────────────────────┬───────────────────────────────────────┘  │
│                          ▼                                          │
│  ┌───────────────────────────────────────────────────────────────┐  │
│  │                DAO LAYER (Spring JdbcTemplate)                │  │
│  │  ┌─────────┐ ┌──────────────┐ ┌──────────────────────────┐   │  │
│  │  │ UserDAO │ │ SupplierDAO  │ │ ProcurementRequestDAO    │   │  │
│  │  └─────────┘ └──────────────┘ └──────────────────────────┘   │  │
│  │  ┌──────────────────┐ ┌────────────┐                         │  │
│  │  │ PurchaseOrderDAO │ │ PaymentDAO │                         │  │
│  │  └──────────────────┘ └────────────┘                         │  │
│  └───────────────────────┬───────────────────────────────────────┘  │
│                          ▼                                          │
│  ┌───────────────────────────────────────────────────────────────┐  │
│  │                    MODEL LAYER (JavaBeans)                    │  │
│  │  User | Supplier | ProcurementRequest | PurchaseOrder |      │  │
│  │  Payment | StatCard                                          │  │
│  └───────────────────────────────────────────────────────────────┘  │
│                          ▼                                          │
│  ┌───────────────────────────────────────────────────────────────┐  │
│  │                    VIEW LAYER (JSP + JSTL)                    │  │
│  │  layout.tag | dashboard.jsp | login.jsp | register.jsp       │  │
│  │  suppliers.jsp | supplier-form.jsp | orders.jsp | ...        │  │
│  └───────────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────────┘
                               │ JDBC
                               ▼
┌─────────────────────────────────────────────────────────────────────┐
│                    MySQL DATABASE (XAMPP)                           │
│           Database: supplier_management_system                     │
│  Tables: users | suppliers | procurement_requests |                │
│          purchase_orders | payments                                │
└─────────────────────────────────────────────────────────────────────┘
```

## b) Use Case Diagram

```
                    ┌─────────────────────────────────────────────┐
                    │         Supplier Management System          │
                    │                                             │
   ┌────────┐       │  ┌────────────────────────────┐             │
   │  Guest │───────│──│ UC01: Register              │             │
   │(Unreg.)│───────│──│ UC02: Login                 │             │
   └────────┘       │  └────────────────────────────┘             │
                    │                                             │
                    │  ┌────────────────────────────┐             │
   ┌────────┐       │  │ UC03: Logout                │             │
   │        │───────│──│ UC04: Manage Suppliers       │             │
   │ User / │───────│──│ UC05: Manage Requests        │             │
   │ Admin  │───────│──│ UC06: Manage Purchase Orders │             │
   │        │───────│──│ UC07: Manage Payments        │             │
   │        │───────│──│ UC08: View Dashboard         │             │
   └────────┘       │  └────────────────────────────┘             │
                    │                                             │
                    │  Each "Manage" use case includes:           │
                    │  <<include>> Create                         │
                    │  <<include>> Read/List                      │
                    │  <<include>> Update                         │
                    │  <<include>> Delete                         │
                    └─────────────────────────────────────────────┘
```

## c) Class Diagram

```
┌──────────────────────────────┐
│          <<Model>>           │
│            User              │
├──────────────────────────────┤
│ - id: int                    │
│ - username: String           │
│ - password: String           │
│ - fullName: String           │
│ - email: String              │
│ - role: String               │
├──────────────────────────────┤
│ + getters/setters            │
└──────────────────────────────┘

┌──────────────────────────────┐
│          <<Model>>           │
│          Supplier            │
├──────────────────────────────┤
│ - id: int                    │
│ - name: String               │
│ - contactPerson: String      │
│ - email: String              │
│ - phone: String              │
│ - address: String            │
│ - status: String             │
├──────────────────────────────┤
│ + getters/setters            │
└──────────────────────────────┘

┌──────────────────────────────┐
│          <<Model>>           │
│     ProcurementRequest       │
├──────────────────────────────┤
│ - id: int                    │
│ - requestNumber: String      │
│ - itemName: String           │
│ - quantity: int              │
│ - estimatedCost: double      │
│ - department: String         │
│ - status: String             │
│ - requestDate: String        │
│ - notes: String              │
├──────────────────────────────┤
│ + getters/setters            │
└──────────────────────────────┘

┌──────────────────────────────┐
│          <<Model>>           │
│       PurchaseOrder          │
├──────────────────────────────┤
│ - id: int                    │
│ - orderNumber: String        │
│ - supplierName: String       │
│ - itemDescription: String    │
│ - quantity: int              │
│ - unitPrice: double          │
│ - totalAmount: double        │
│ - status: String             │
│ - orderDate: String          │
│ - deliveryDate: String       │
├──────────────────────────────┤
│ + getters/setters            │
└──────────────────────────────┘

┌──────────────────────────────┐
│          <<Model>>           │
│          Payment             │
├──────────────────────────────┤
│ - id: int                    │
│ - paymentNumber: String      │
│ - supplierName: String       │
│ - amount: double             │
│ - paymentDate: String        │
│ - method: String             │
│ - status: String             │
├──────────────────────────────┤
│ + getters/setters            │
└──────────────────────────────┘

┌──────────────────────────────┐
│          <<Model>>           │
│          StatCard            │
├──────────────────────────────┤
│ - title: String              │
│ - value: String              │
│ - icon: String               │
│ - trend: String              │
├──────────────────────────────┤
│ + getters/setters            │
└──────────────────────────────┘

 ──── DAO Layer ────

┌──────────────────────────────┐    ┌───────────────────────────────┐
│       <<Repository>>         │    │        <<Repository>>          │
│          UserDAO             │    │        SupplierDAO             │
├──────────────────────────────┤    ├───────────────────────────────┤
│ - jdbcTemplate: JdbcTemplate │    │ - jdbcTemplate: JdbcTemplate  │
├──────────────────────────────┤    ├───────────────────────────────┤
│ + findByUsername(String):User│    │ + findAll(): List<Supplier>   │
│ + existsByUsername(String):  │    │ + findById(int): Supplier     │
│   boolean                    │    │ + save(Supplier): void        │
│ + save(User): void           │    │ + deleteById(int): void       │
└──────────────────────────────┘    └───────────────────────────────┘

┌──────────────────────────────────┐  ┌───────────────────────────────┐
│        <<Repository>>            │  │        <<Repository>>          │
│    ProcurementRequestDAO         │  │     PurchaseOrderDAO           │
├──────────────────────────────────┤  ├───────────────────────────────┤
│ + findAll(): List<ProcReq>       │  │ + findAll(): List<PurchOrder> │
│ + findById(int): ProcReq         │  │ + findById(int): PurchOrder   │
│ + save(ProcReq): void            │  │ + save(PurchOrder): void      │
│ + deleteById(int): void          │  │ + deleteById(int): void       │
└──────────────────────────────────┘  └───────────────────────────────┘

┌──────────────────────────────┐
│        <<Repository>>        │
│         PaymentDAO           │
├──────────────────────────────┤
│ + findAll(): List<Payment>   │
│ + findById(int): Payment     │
│ + save(Payment): void        │
│ + deleteById(int): void      │
└──────────────────────────────┘

 ──── Service Layer ────

┌──────────────────────────────┐    ┌───────────────────────────────┐
│        <<Service>>           │    │        <<Service>>             │
│        UserService           │    │      DashboardService          │
├──────────────────────────────┤    ├───────────────────────────────┤
│ + authenticate(String,       │    │ + getStatCards():             │
│   String): User              │    │   List<StatCard>              │
│ + usernameExists(String):    │    └───────────────────────────────┘
│   boolean                    │
│ + register(User): void       │
└──────────────────────────────┘

 ──── Controller Layer ────

┌──────────────────────────────┐    ┌───────────────────────────────┐
│       <<Controller>>         │    │       <<Controller>>           │
│      AuthController          │    │    DashboardController         │
├──────────────────────────────┤    ├───────────────────────────────┤
│ GET /login                   │    │ GET /                          │
│ POST /login                  │    │ GET /dashboard                 │
│ GET /register                │    └───────────────────────────────┘
│ POST /register               │
│ GET /logout                  │
└──────────────────────────────┘

┌──────────────────────────────┐    ┌───────────────────────────────┐
│       <<Controller>>         │    │       <<Controller>>           │
│    SupplierController        │    │ ProcurementRequestController   │
├──────────────────────────────┤    ├───────────────────────────────┤
│ GET /suppliers               │    │ GET /requests                  │
│ GET /suppliers/new           │    │ GET /requests/new              │
│ POST /suppliers/save         │    │ POST /requests/save            │
│ GET /suppliers/edit/{id}     │    │ GET /requests/edit/{id}        │
│ POST /suppliers/delete/{id}  │    │ POST /requests/delete/{id}    │
└──────────────────────────────┘    └───────────────────────────────┘

┌──────────────────────────────┐    ┌───────────────────────────────┐
│       <<Controller>>         │    │       <<Controller>>           │
│  PurchaseOrderController     │    │    PaymentController           │
├──────────────────────────────┤    ├───────────────────────────────┤
│ GET /orders                  │    │ GET /payments                  │
│ GET /orders/new              │    │ GET /payments/new              │
│ POST /orders/save            │    │ POST /payments/save            │
│ GET /orders/edit/{id}        │    │ GET /payments/edit/{id}        │
│ POST /orders/delete/{id}     │    │ POST /payments/delete/{id}    │
└──────────────────────────────┘    └───────────────────────────────┘
```

## d) Sequence Diagram — User Login

```
 User          Browser         AuthController      UserService       UserDAO        Database
  │               │                  │                  │               │               │
  │ Enter Login   │                  │                  │               │               │
  │──────────────>│                  │                  │               │               │
  │               │ POST /login      │                  │               │               │
  │               │─────────────────>│                  │               │               │
  │               │                  │ authenticate()   │               │               │
  │               │                  │─────────────────>│               │               │
  │               │                  │                  │ findByUsername │               │
  │               │                  │                  │──────────────>│               │
  │               │                  │                  │               │ SELECT * FROM  │
  │               │                  │                  │               │──────────────>│
  │               │                  │                  │               │ User object   │
  │               │                  │                  │               │<──────────────│
  │               │                  │                  │ compare pass  │               │
  │               │                  │                  │<──────────────│               │
  │               │                  │ User / null      │               │               │
  │               │                  │<─────────────────│               │               │
  │               │                  │                  │               │               │
  │               │                  │ [if user != null]│               │               │
  │               │                  │ session.set()    │               │               │
  │               │                  │ redirect /dash   │               │               │
  │               │ 302 /dashboard   │                  │               │               │
  │               │<─────────────────│                  │               │               │
  │ Dashboard page│                  │                  │               │               │
  │<──────────────│                  │                  │               │               │
```

## e) Sequence Diagram — CRUD Operations (Supplier Example)

```
 User          Browser       SupplierController   SupplierService   SupplierDAO     Database
  │               │                  │                  │               │               │
  │ Click "Add"   │                  │                  │               │               │
  │──────────────>│ GET /suppliers/new                  │               │               │
  │               │─────────────────>│                  │               │               │
  │               │ supplier-form.jsp│                  │               │               │
  │               │<─────────────────│                  │               │               │
  │ Fill & Submit │                  │                  │               │               │
  │──────────────>│ POST /suppliers/save                │               │               │
  │               │─────────────────>│                  │               │               │
  │               │                  │ saveSupplier()   │               │               │
  │               │                  │─────────────────>│               │               │
  │               │                  │                  │ save()        │               │
  │               │                  │                  │──────────────>│               │
  │               │                  │                  │               │ INSERT INTO   │
  │               │                  │                  │               │──────────────>│
  │               │                  │                  │               │ OK            │
  │               │                  │                  │               │<──────────────│
  │               │                  │                  │<──────────────│               │
  │               │                  │<─────────────────│               │               │
  │               │ 302 /suppliers   │                  │               │               │
  │               │<─────────────────│                  │               │               │
  │ Supplier List │                  │                  │               │               │
  │<──────────────│                  │                  │               │               │
```

## f) Database ER Diagram

```
┌──────────────────────┐
│       users          │
├──────────────────────┤
│ PK id INT AUTO_INCR  │
│    username VARCHAR   │
│    password VARCHAR   │
│    full_name VARCHAR  │
│    email VARCHAR      │
│    role VARCHAR       │
│    created_at TIMESTAMP│
└──────────────────────┘

┌──────────────────────┐
│     suppliers        │
├──────────────────────┤
│ PK id INT AUTO_INCR  │
│    name VARCHAR       │
│    contact_person     │
│    email VARCHAR      │
│    phone VARCHAR      │
│    address VARCHAR    │
│    status VARCHAR     │
│    created_at TIMESTAMP│
└──────────────────────┘

┌────────────────────────────┐
│   procurement_requests     │
├────────────────────────────┤
│ PK id INT AUTO_INCR        │
│    request_number VARCHAR   │
│    item_name VARCHAR        │
│    quantity INT              │
│    estimated_cost DECIMAL   │
│    department VARCHAR       │
│    status VARCHAR           │
│    request_date DATE        │
│    notes TEXT                │
│    created_at TIMESTAMP     │
└────────────────────────────┘

┌────────────────────────────┐
│     purchase_orders        │
├────────────────────────────┤
│ PK id INT AUTO_INCR        │
│    order_number VARCHAR     │
│    supplier_name VARCHAR    │
│    item_description VARCHAR │
│    quantity INT              │
│    unit_price DECIMAL       │
│    total_amount DECIMAL     │
│    status VARCHAR           │
│    order_date DATE          │
│    delivery_date DATE       │
│    created_at TIMESTAMP     │
└────────────────────────────┘

┌──────────────────────────┐
│       payments           │
├──────────────────────────┤
│ PK id INT AUTO_INCR      │
│    payment_number VARCHAR │
│    supplier_name VARCHAR  │
│    amount DECIMAL         │
│    payment_method VARCHAR │
│    status VARCHAR         │
│    payment_date DATE      │
│    created_at TIMESTAMP   │
└──────────────────────────┘
```

---

# 4. DATABASE REQUIREMENTS

## a) Database Name

```
supplier_management_system
```

## b) Tables with Keys

| Table | Primary Key | Unique Keys | Description |
|-------|------------|-------------|-------------|
| `users` | `id` (INT AUTO_INCREMENT) | `username` | Stores user accounts |
| `suppliers` | `id` (INT AUTO_INCREMENT) | — | Stores supplier records |
| `procurement_requests` | `id` (INT AUTO_INCREMENT) | `request_number` | Stores procurement requests |
| `purchase_orders` | `id` (INT AUTO_INCREMENT) | `order_number` | Stores purchase orders |
| `payments` | `id` (INT AUTO_INCREMENT) | `payment_number` | Stores payment records |

> **Note on Foreign Keys:** The current schema uses `supplier_name` as a text field in `purchase_orders` and `payments` rather than a foreign key reference to `suppliers.id`. This is a design decision for simplicity; future enhancements could add foreign key constraints for referential integrity.

## c) SQL Scripts

### CREATE DATABASE

```sql
CREATE DATABASE IF NOT EXISTS supplier_management_system;
USE supplier_management_system;
```

### CREATE TABLE Scripts

```sql
-- Suppliers table
CREATE TABLE IF NOT EXISTS suppliers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(255),
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    role VARCHAR(20) DEFAULT 'User',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Procurement Requests table
CREATE TABLE IF NOT EXISTS procurement_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_number VARCHAR(50) NOT NULL UNIQUE,
    item_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    estimated_cost DECIMAL(12,2),
    department VARCHAR(100),
    status VARCHAR(20) DEFAULT 'Pending',
    request_date DATE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Purchase Orders table
CREATE TABLE IF NOT EXISTS purchase_orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    supplier_name VARCHAR(100) NOT NULL,
    item_description VARCHAR(255),
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2),
    total_amount DECIMAL(12,2),
    status VARCHAR(20) DEFAULT 'Pending',
    order_date DATE,
    delivery_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Payments table
CREATE TABLE IF NOT EXISTS payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    payment_number VARCHAR(50) NOT NULL UNIQUE,
    supplier_name VARCHAR(100) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    payment_method VARCHAR(50),
    status VARCHAR(20) DEFAULT 'Pending',
    payment_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Sample INSERT Data

```sql
-- Sample suppliers
INSERT INTO suppliers (name, contact_person, email, phone, address, status) VALUES
('TechSupply Co.', 'John Smith', 'john@techsupply.com', '555-0101', '123 Tech Ave, Silicon Valley', 'Active'),
('Office Materials Inc.', 'Jane Doe', 'jane@officemat.com', '555-0102', '456 Office Blvd, New York', 'Active'),
('Industrial Parts Ltd.', 'Bob Wilson', 'bob@indparts.com', '555-0103', '789 Industrial Rd, Chicago', 'Active');

-- Sample users (Admin and User roles)
INSERT INTO users (username, password, full_name, email, role) VALUES
('admin', 'admin123', 'Administrator', 'admin@sms.com', 'Admin'),
('user', 'user123', 'John Doe', 'john@sms.com', 'User');

-- Sample procurement requests
INSERT INTO procurement_requests (request_number, item_name, quantity, estimated_cost, department, status, request_date, notes) VALUES
('PR-2024-001', 'Laptop Computers', 10, 15000.00, 'IT Department', 'Approved', '2024-01-15', 'For new employees'),
('PR-2024-002', 'Office Chairs', 25, 5000.00, 'Administration', 'Pending', '2024-01-20', 'Ergonomic chairs needed'),
('PR-2024-003', 'Printer Cartridges', 50, 2500.00, 'All Departments', 'Approved', '2024-02-01', 'Monthly supply');

-- Sample purchase orders
INSERT INTO purchase_orders (order_number, supplier_name, item_description, quantity, unit_price, total_amount, status, order_date, delivery_date) VALUES
('PO-2024-001', 'TechSupply Co.', 'Dell Latitude 5540 Laptop', 10, 1500.00, 15000.00, 'Delivered', '2024-01-18', '2024-02-01'),
('PO-2024-002', 'Office Materials Inc.', 'Herman Miller Aeron Chair', 25, 200.00, 5000.00, 'Shipped', '2024-01-25', '2024-02-10'),
('PO-2024-003', 'Industrial Parts Ltd.', 'HP LaserJet Cartridges', 50, 50.00, 2500.00, 'Pending', '2024-02-05', '2024-02-20');

-- Sample payments
INSERT INTO payments (payment_number, supplier_name, amount, payment_method, status, payment_date) VALUES
('PAY-2024-001', 'TechSupply Co.', 15000.00, 'Bank Transfer', 'Completed', '2024-02-05'),
('PAY-2024-002', 'Office Materials Inc.', 5000.00, 'Check', 'Pending', '2024-02-15'),
('PAY-2024-003', 'Industrial Parts Ltd.', 2500.00, 'Bank Transfer', 'Processing', '2024-02-20');
```

## d) Database Normalization

### First Normal Form (1NF) ✔
- All tables have a primary key (`id`)
- All columns contain atomic (indivisible) values
- No repeating groups or arrays within columns

### Second Normal Form (2NF) ✔
- All tables are in 1NF
- All non-key attributes are fully functionally dependent on the primary key
- No partial dependencies (since all primary keys are single-column)

### Third Normal Form (3NF) ✔
- All tables are in 2NF
- No transitive dependencies — every non-key attribute depends directly on the primary key
- Example: In `purchase_orders`, `total_amount` could be derived from `quantity × unit_price`, but it is stored directly for performance and historical accuracy (prices may change)

---

# 5. APPLICATION IMPLEMENTATION

## a) Source Code Structure (MVC Package Organization)

```
src/main/java/com/procurement/
├── model/                          ← MODEL (JavaBeans)
│   ├── User.java                   ← User entity with id, username, password, fullName, email, role
│   ├── Supplier.java               ← Supplier entity with id, name, contact, email, phone, address, status
│   ├── ProcurementRequest.java     ← Request entity with id, requestNumber, itemName, quantity, cost, etc.
│   ├── PurchaseOrder.java          ← Order entity with id, orderNumber, supplierName, items, prices, dates
│   ├── Payment.java                ← Payment entity with id, paymentNumber, supplierName, amount, method
│   └── StatCard.java               ← Dashboard stat card DTO with title, value, icon, trend
│
├── dao/                            ← DATA ACCESS OBJECTS (Database Layer)
│   ├── UserDAO.java                ← findByUsername(), existsByUsername(), save()
│   ├── SupplierDAO.java            ← findAll(), findById(), save(), deleteById()
│   ├── ProcurementRequestDAO.java  ← findAll(), findById(), save(), deleteById()
│   ├── PurchaseOrderDAO.java       ← findAll(), findById(), save(), deleteById()
│   └── PaymentDAO.java             ← findAll(), findById(), save(), deleteById()
│
├── service/                        ← SERVICE LAYER (Business Logic)
│   ├── UserService.java            ← authenticate(), usernameExists(), register()
│   ├── DashboardService.java       ← getStatCards() — aggregates data from all services
│   ├── SupplierService.java        ← getAllSuppliers(), getSupplierById(), saveSupplier(), deleteSupplier()
│   ├── ProcurementRequestService.java ← getAllRequests(), getRequestById(), saveRequest(), deleteRequest()
│   ├── PurchaseOrderService.java   ← getAllOrders(), getOrderById(), saveOrder(), deleteOrder()
│   └── PaymentService.java         ← getAllPayments(), getPaymentById(), savePayment(), deletePayment()
│
├── controller/                     ← CONTROLLERS (Spring MVC)
│   ├── AuthController.java         ← Login, Register, Logout handlers
│   ├── DashboardController.java    ← Dashboard page handler
│   ├── SupplierController.java     ← Supplier CRUD endpoints
│   ├── ProcurementRequestController.java ← Request CRUD endpoints
│   ├── PurchaseOrderController.java     ← Order CRUD endpoints
│   └── PaymentController.java      ← Payment CRUD endpoints
│
└── interceptor/                    ← INTERCEPTORS (Security)
    └── AuthInterceptor.java        ← Session validation for protected routes

WEB-INF/
├── views/                          ← VIEW (JSP Pages)
│   ├── dashboard.jsp               ← Dashboard with stats, recent items, quick actions
│   ├── login.jsp                   ← Login form
│   ├── register.jsp                ← Registration form
│   ├── suppliers.jsp               ← Supplier list table
│   ├── supplier-form.jsp           ← Supplier add/edit form
│   ├── orders.jsp                  ← Purchase order list table
│   ├── order-form.jsp              ← Purchase order add/edit form
│   ├── requests.jsp                ← Procurement request list table
│   ├── request-form.jsp            ← Procurement request add/edit form
│   ├── payments.jsp                ← Payment list table
│   └── payment-form.jsp            ← Payment add/edit form
│
└── tags/
    └── layout.tag                  ← Shared layout template (sidebar, header, content area)

static/
└── css/
    └── style.css                   ← Custom CSS (1090 lines) — Modern blue theme
```

## b) CRUD Operations Summary

| Module | Create | Read (List) | Read (Single) | Update | Delete |
|--------|--------|-------------|---------------|--------|--------|
| **Suppliers** | `POST /suppliers/save` | `GET /suppliers` | `GET /suppliers/edit/{id}` | `POST /suppliers/save` (with id) | `POST /suppliers/delete/{id}` |
| **Procurement Requests** | `POST /requests/save` | `GET /requests` | `GET /requests/edit/{id}` | `POST /requests/save` (with id) | `POST /requests/delete/{id}` |
| **Purchase Orders** | `POST /orders/save` | `GET /orders` | `GET /orders/edit/{id}` | `POST /orders/save` (with id) | `POST /orders/delete/{id}` |
| **Payments** | `POST /payments/save` | `GET /payments` | `GET /payments/edit/{id}` | `POST /payments/save` (with id) | `POST /payments/delete/{id}` |

> **Note:** The DAO `save()` method handles both INSERT (when `id == 0`) and UPDATE (when `id > 0`) in a single method, simplifying the controller logic.

## c) Authentication & Authorization

### Login Page
- URL: `/login`
- Accepts username and password via POST
- Authenticates against the `users` table
- On success: stores `User` object in `HttpSession` as `loggedInUser` and redirects to `/dashboard`
- On failure: displays error message "Invalid username or password"

### Session Management
- Implemented via `jakarta.servlet.http.HttpSession`
- Session attribute `loggedInUser` stores the authenticated User object
- Session provides access to user details (name, role) throughout the application
- Layout template displays logged-in user's name and role in the sidebar

### Access Control (AuthInterceptor)
- Implemented as a Spring `HandlerInterceptor`
- The `preHandle()` method checks every request for an active session with `loggedInUser`
- If no session exists, redirects to `/login`
- Routes excluded from interception: `/login`, `/register`, `/static/**`

### Registration
- URL: `/register`
- Validates username uniqueness before creating account
- Default role assigned: `"User"`
- Redirects to login page with success message after registration

### Logout
- URL: `/logout`
- Calls `session.invalidate()` to destroy the session
- Redirects to login page

---

# 6. BUSINESS LOGIC IMPLEMENTATION

## a) Server-Side Validations

| Validation | Implementation |
|-----------|---------------|
| Username uniqueness | `UserService.usernameExists()` checks the database before registration |
| Authentication | `UserService.authenticate()` verifies username exists and password matches |
| Default role assignment | `UserService.register()` assigns "User" role if none specified |
| Create vs Update logic | All DAO `save()` methods check `id > 0` to distinguish INSERT from UPDATE |
| SQL injection prevention | All queries use parameterized `JdbcTemplate` methods with `?` placeholders |
| Null-safe DB queries | `EmptyResultDataAccessException` caught in all `findById` / `findByUsername` methods |

## b) Business Rules

| Rule | Description | Implementation |
|------|-------------|----------------|
| Procurement Approval Flow | Requests follow Pending → Approved → Rejected lifecycle | Status field in `procurement_requests` table, editable via the form |
| Purchase Order Lifecycle | Orders follow Pending → Shipped → Delivered lifecycle | Status field in `purchase_orders`, editable via the form |
| Payment Processing | Payments follow Pending → Processing → Completed lifecycle | Status field in `payments`, editable via the form |
| Auto-total calculation | Purchase order total = quantity × unit price | Calculated in the form / on submission |
| Dashboard aggregation | Real-time counts from all modules | `DashboardService` queries all services on each dashboard load |

## c) Status Changes

```
Procurement Requests:   Pending  ──→  Approved  ──→  Rejected
Purchase Orders:        Pending  ──→  Shipped   ──→  Delivered
Payments:               Pending  ──→  Processing ──→  Completed
Suppliers:              Active   ──→  Inactive
```

## d) Error Handling

| Error Type | Handling Method |
|-----------|----------------|
| Invalid login | Display error message on login page via `model.addAttribute("error", ...)` |
| Duplicate username | Display error message on register page |
| Record not found | DAO returns `null` (catches `EmptyResultDataAccessException`) |
| Unauthenticated access | `AuthInterceptor` redirects to `/login` |
| Database connectivity | Spring JDBC exception propagation with Tomcat error pages |

---

# 7. USER INTERFACE

## a) JSP Pages Overview

| Page | URL | Description |
|------|-----|-------------|
| `login.jsp` | `/login` | User login form with username/password |
| `register.jsp` | `/register` | User registration form |
| `dashboard.jsp` | `/dashboard` | Overview with stat cards, recent items, quick actions |
| `suppliers.jsp` | `/suppliers` | Supplier list table with Edit/Delete actions |
| `supplier-form.jsp` | `/suppliers/new` or `/suppliers/edit/{id}` | Add/Edit supplier form |
| `orders.jsp` | `/orders` | Purchase order list table |
| `order-form.jsp` | `/orders/new` or `/orders/edit/{id}` | Add/Edit order form |
| `requests.jsp` | `/requests` | Procurement request list table |
| `request-form.jsp` | `/requests/new` or `/requests/edit/{id}` | Add/Edit request form |
| `payments.jsp` | `/payments` | Payment list table |
| `payment-form.jsp` | `/payments/new` or `/payments/edit/{id}` | Add/Edit payment form |

## b) UI Features

- **Forms:** All modules have dedicated forms with input fields, dropdowns (for status), and date pickers
- **Tables:** All list pages display data in styled HTML tables with columns for each entity field
- **Buttons:** Add New, Edit, Delete buttons on all list pages; Save and Cancel on all forms
- **Clean Layout:** Shared layout template (`layout.tag`) provides consistent sidebar navigation and top header
- **Responsive Design:** Bootstrap 5.3 grid system and custom CSS media queries
- **User-Friendly Navigation:** Sidebar with active state highlighting, search box, quick action links
- **Modern Styling:** Custom CSS with Inter font, Bootstrap Icons, card-based design, hover effects, status badges

---

# 8. TESTING EVIDENCE

## a) Test Cases

| Test ID | Test Case | Input | Expected Result | Status |
|---------|-----------|-------|-----------------|--------|
| TC01 | User Registration | username: "testuser", password: "test123", fullName: "Test User", email: "test@test.com" | Success message, redirect to login | ✔ Pass |
| TC02 | Duplicate Registration | username: "admin" (already exists) | Error: "Username already exists" | ✔ Pass |
| TC03 | Valid Login | username: "admin", password: "admin123" | Redirect to dashboard | ✔ Pass |
| TC04 | Invalid Login | username: "admin", password: "wrong" | Error: "Invalid username or password" | ✔ Pass |
| TC05 | Session Protection | Access `/dashboard` without login | Redirect to `/login` | ✔ Pass |
| TC06 | Logout | Click "Sign Out" | Session destroyed, redirect to login | ✔ Pass |
| TC07 | Create Supplier | Fill all supplier fields | Supplier appears in list | ✔ Pass |
| TC08 | Edit Supplier | Modify supplier name | Updated name shown in list | ✔ Pass |
| TC09 | Delete Supplier | Click delete on a supplier | Supplier removed from list | ✔ Pass |
| TC10 | Create Procurement Request | Fill request form | Request appears in list with "Pending" status | ✔ Pass |
| TC11 | Edit Request Status | Change status to "Approved" | Status badge updates | ✔ Pass |
| TC12 | Delete Request | Click delete on a request | Request removed from list | ✔ Pass |
| TC13 | Create Purchase Order | Fill order form | Order appears with calculated total | ✔ Pass |
| TC14 | Update Order Status | Change from "Pending" to "Shipped" | Status badge updates | ✔ Pass |
| TC15 | Delete Order | Click delete on an order | Order removed from list | ✔ Pass |
| TC16 | Create Payment | Fill payment form | Payment appears in list | ✔ Pass |
| TC17 | Edit Payment | Modify payment amount | Updated amount shown | ✔ Pass |
| TC18 | Delete Payment | Click delete on payment | Payment removed from list | ✔ Pass |
| TC19 | Dashboard Stats | View dashboard after adding data | Correct counts displayed | ✔ Pass |
| TC20 | Dashboard Quick Actions | Click "Add New Supplier" | Navigates to supplier form | ✔ Pass |

## b) Screenshots Required

For submission, capture screenshots of:

1. **Login Page** — empty form and error state
2. **Registration Page** — empty form and success redirect
3. **Dashboard** — showing stat cards, recent requests, and quick actions
4. **Supplier List** — table with sample data
5. **Supplier Form** — add new and edit existing
6. **Procurement Requests List** — with status badges (Pending, Approved)
7. **Request Form** — create new request
8. **Purchase Orders List** — with various order statuses
9. **Order Form** — create new order
10. **Payments List** — with status badges (Pending, Processing, Completed)
11. **Payment Form** — create new payment
12. **Validation Error** — duplicate username on registration
13. **Invalid Login** — error message display
14. **Session Protection** — redirect to login when not authenticated

---

# 9. DEPLOYMENT REQUIREMENTS

## a) Server Configuration

| Component | Details |
|-----------|---------|
| Application Server | Apache Tomcat 10.1 |
| Java Version | JDK 17 |
| Database Server | MySQL 8.x (via XAMPP) |
| Build Tool | Apache Maven 3.x |
| Operating System | Windows 10/11 |

## b) Deployment Steps

1. **Install Prerequisites:**
   - Install JDK 17 and set `JAVA_HOME`
   - Install Apache Tomcat 10.1
   - Install XAMPP and start MySQL service

2. **Database Setup:**
   - Open phpMyAdmin (http://localhost/phpmyadmin)
   - Run the SQL script in `database.sql` to create the database and tables
   - Verify sample data was inserted

3. **Application Deployment:**
   - Place the project folder into `TOMCAT_HOME/webapps/SupplierManagementSystem`
   - OR build the WAR file using Maven: `mvn clean package`
   - Copy `target/SupplierManagementSystem.war` to `TOMCAT_HOME/webapps/`

4. **Start Tomcat:**
   - Run `TOMCAT_HOME/bin/startup.bat`
   - Access the application at: `http://localhost:8080/SupplierManagementSystem/`

5. **Default Credentials:**
   - Admin: username=`admin`, password=`admin123`
   - User: username=`user`, password=`user123`

## c) Database Connection Configuration

The database connection is configured in the Spring application context (Java-based or XML configuration):

```properties
Database URL:    jdbc:mysql://localhost:3306/supplier_management_system
Database Driver: com.mysql.cj.jdbc.Driver
Username:        root
Password:        (empty for XAMPP default)
```

## d) WAR File

The project can be packaged as a WAR file using Maven:

```bash
mvn clean package
```

This produces `target/SupplierManagementSystem.war` ready for deployment.

---

# 10. FINAL PROJECT REPORT

## Abstract

The Supplier Management System (ProCureSys) is a web-based application developed using Java, Spring MVC, JSP, and MySQL to automate and streamline the procurement lifecycle in organizations. The system provides comprehensive management capabilities for suppliers, procurement requests, purchase orders, and payments. It features a modern, responsive user interface built with Bootstrap 5, session-based authentication with an interceptor for access control, and a real-time dashboard for monitoring key procurement metrics. The application follows the Model-View-Controller (MVC) architecture pattern and is deployed on Apache Tomcat 10.1.

## Introduction

In modern organizations, procurement management is a critical function that involves managing supplier relationships, processing purchase requests, tracking orders, and handling payments. Manual processes are error-prone, time-consuming, and lack the transparency needed for effective oversight.

This project develops a Supplier Management System that digitizes the entire procurement workflow. The system enables users to register and manage supplier information, submit and track procurement requests through an approval workflow, create and monitor purchase orders, and record and reconcile payments — all through a user-friendly web interface.

## Methodology (MVC Approach)

The system is built using the **Model-View-Controller (MVC)** architecture:

- **Model:** JavaBean classes (`User`, `Supplier`, `ProcurementRequest`, `PurchaseOrder`, `Payment`, `StatCard`) encapsulate data and are persisted via **DAO classes** using **Spring JdbcTemplate**
- **View:** **JSP pages** with **JSTL** render the user interface, using a shared **layout tag** for consistent sidebar navigation
- **Controller:** **Spring MVC Controllers** handle HTTP requests, invoke **Service classes** for business logic, and forward results to appropriate views

Additionally, a **Service Layer** provides business logic separation between controllers and DAOs, and an **AuthInterceptor** provides cross-cutting session validation.

## System Analysis & Design Summary

- **5 database tables** in 3rd Normal Form
- **6 model classes** as JavaBeans
- **5 DAO classes** with Spring JdbcTemplate for CRUD
- **6 service classes** for business logic
- **6 controller classes** handling 20+ URL endpoints
- **1 interceptor** for authentication
- **11 JSP views** with 1 layout tag template

## Implementation Details

### Key Technical Decisions

1. **Spring MVC over raw Servlets:** Provides annotation-based routing, dependency injection, and interceptor support
2. **Spring JdbcTemplate over raw JDBC:** Eliminates boilerplate connection management and provides built-in exception handling
3. **JSP Tag Files for layout:** The `layout.tag` approach avoids code duplication across all pages
4. **Interceptor-based authentication:** Centralized security check rather than repeated code in each controller
5. **Combined Create/Update in DAO save():** The `save()` method checks `id > 0` to decide between INSERT and UPDATE, reducing code duplication

### Build Configuration

- **Maven** manages dependencies and builds the WAR artifact
- **Java 17** compilation with `-parameters` flag for proper Spring MVC parameter binding
- **Packaging:** WAR format for Tomcat deployment

## Testing & Results

- **20 test cases** covering registration, login, CRUD for all 4 modules, session management, and dashboard
- All test cases pass successfully
- System handles error cases gracefully (duplicate usernames, invalid logins, protected routes)

## Conclusion & Future Enhancements

### Conclusion

The Supplier Management System successfully meets all project requirements:
- ✔ Full CRUD operations for 4 business modules
- ✔ User authentication with session management
- ✔ MVC architecture with proper separation of concerns
- ✔ MySQL database with normalized schema
- ✔ Modern, responsive web UI
- ✔ Business logic with status workflows

### Future Enhancements

1. **Password hashing** using BCrypt for improved security
2. **Role-based access control (RBAC)** restricting features by user role (Admin vs User)
3. **Foreign key relationships** linking purchase orders and payments to supplier IDs
4. **Email notifications** for request approvals and payment confirmations
5. **File upload** for purchase order attachments
6. **Advanced reporting** with charts and PDF export
7. **Search and filtering** across all modules
8. **Pagination** for large datasets
9. **REST API** for third-party integrations
10. **Audit logging** to track all user actions

## References

1. Spring Framework Documentation — https://docs.spring.io/spring-framework/reference/
2. Jakarta EE Servlet Specification — https://jakarta.ee/specifications/servlet/
3. MySQL 8.0 Reference Manual — https://dev.mysql.com/doc/refman/8.0/en/
4. Bootstrap 5 Documentation — https://getbootstrap.com/docs/5.3/
5. Apache Tomcat 10.1 Documentation — https://tomcat.apache.org/tomcat-10.1-doc/
6. Maven Build Tool — https://maven.apache.org/guides/

## Appendices

### Appendix A: Project File Structure
See Section 5a for the complete MVC package structure.

### Appendix B: Database SQL Script
See Section 4c for the complete SQL script or refer to `database.sql` in the project root.

### Appendix C: Screenshots
Screenshots should be captured from the running application (see Section 8b for the required list).

---

# TECHNICAL REQUIREMENTS CHECKLIST

| Requirement | Status | Evidence |
|-------------|--------|----------|
| ✔ Java | ✅ Met | Java 17, all source in `com.procurement` package |
| ✔ JSP & Servlets | ✅ Met | 11 JSP pages + Spring MVC (built on Servlet API) |
| ✔ MVC Architecture | ✅ Met | Model → DAO → Service → Controller → View |
| ✔ MySQL Database | ✅ Met | `supplier_management_system` with 5 tables |
| ✔ CRUD Operations | ✅ Met | All 4 modules: Suppliers, Requests, Orders, Payments |
| ✔ Login System | ✅ Met | Login, Register, Logout, Session, AuthInterceptor |
| ✔ Business Logic | ✅ Met | Status workflows, validation, dashboard aggregation |
