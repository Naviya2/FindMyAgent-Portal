# 🏡 FindMyAgent Portal

<p align="center">
  <img src="src/main/webapp/images/admin.png" alt="FindMyAgent Logo" width="100"/>
</p>

<p align="center">
  <strong>A Full-Stack Real Estate Agent Finder, Property Showcase & Appointment Management System</strong>
</p>

<p align="center">
  <a href="#-key-features"><img src="https://img.shields.io/badge/Architecture-MVC%20Jakarta%20EE-blue.svg" alt="Architecture"/></a>
  <a href="#-tech-stack"><img src="https://img.shields.io/badge/Java-21-orange.svg" alt="Java 21"/></a>
  <a href="#-tech-stack"><img src="https://img.shields.io/badge/Servlet%20API-6.1.0-brightgreen.svg" alt="Servlet 6.1.0"/></a>
  <a href="#-tech-stack"><img src="https://img.shields.io/badge/JSTL-3.0.1-blueviolet.svg" alt="JSTL 3.0.1"/></a>
  <a href="#-tech-stack"><img src="https://img.shields.io/badge/Frontend-Bootstrap%205.3-purple.svg" alt="Bootstrap 5.3"/></a>
  <a href="#-license"><img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License"/></a>
</p>

---

## 📖 Table of Contents

- [Overview](#-overview)
- [Key Features](#-key-features)
  - [Client / User Experience](#1-client--user-experience)
  - [Real Estate Agent Suite](#2-real-estate-agent-suite)
  - [System Administrator Control Center](#3-system-administrator-control-center)
- [Data Structures & Algorithms (DSA)](#-data-structures--algorithms-dsa)
- [System Architecture](#-system-architecture)
- [File-Based Database Schema](#-file-based-database-schema)
- [Project Directory Structure](#-project-directory-structure)
- [URL Routing & Servlet Mappings](#-url-routing--servlet-mappings)
- [Prerequisites & Requirements](#-prerequisites--requirements)
- [Installation & Setup Guide](#-installation--setup-guide)
- [Configuration & Hardcoded Paths](#-configuration--hardcoded-paths-important)
- [Demo Credentials](#-demo-credentials)
- [Future Roadmap](#-future-roadmap)
- [License & Authors](#-license--authors)

---

## 🌟 Overview

**FindMyAgent Portal** is an end-to-end web portal engineered with **Java EE / Jakarta Servlets**, **JSP (JavaServer Pages)**, and **Bootstrap 5**. It bridges property seekers, licensed real estate agents, and system moderators within a unified, interactive platform.

The system emphasizes core **Object-Oriented Programming (OOP)** principles and custom **Data Structures & Algorithms (DSA)**, employing a **Binary Search Tree (BST)** for agent record serialization and **Selection Sort** algorithms for dynamic agent rating queries.

```text
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                                   FINDMYAGENT PORTAL                                   │
└───────────────────────────────────┬────────────────────────────────────────────────────┘
                                    │
    ┌───────────────────────────────┼───────────────────────────────┐
    │                               │                               │
    ▼                               ▼                               ▼
┌─────────────────────────┐   ┌──────────────────────────┐   ┌───────────────────────────┐
│     CLIENT / USER       │   │    REAL ESTATE AGENT     │   │       ADMINISTRATOR       │
├─────────────────────────┤   ├──────────────────────────┤   ├───────────────────────────┤
│ • Discover & browse     │   │ • Register profile       │   │ • System-wide metrics     │
│ • Sort by rating (DSA)  │   │ • Online/Offline toggle  │   │ • Onboard & delete users  │
│ • Book appointments     │   │ • Accept/update bookings │   │ • Vet & manage agents     │
│ • Review agents (1-5★)  │   │ • Property listing (CRUD)│   │ • Moderate appointments   │
│ • Explore properties    │   │ • Track review breakdown │   │ • Admin role provisioning │
└───────────┬─────────────┘   └────────────┬─────────────┘   └─────────────┬─────────────┘
            │                              │                               │
            └──────────────────────────────┼───────────────────────────────┘
                                           │
                                           ▼ HTTP Requests / Forms
                              ┌───────────────────────────┐
                              │    JAKARTA SERVLETS 6.0   │
                              │   (MVC Controller Layer)  │
                              └─────────────┬─────────────┘
                                            │
                                            ▼ Calls Handlers
                              ┌───────────────────────────┐
                              │  BUSINESS LOGIC & DSA     │
                              │ • Binary Search Tree (BST)│
                              │ • Selection Sort (Rating) │
                              │ • Rating Score Updater    │
                              └─────────────┬─────────────┘
                                            │
                                            ▼ I/O Operations
                              ┌───────────────────────────┐
                              │   FLAT-FILE DATABASE      │
                              │ (Pipe-Delimited .txt files)│
                              │ • users.txt • agents.txt  │
                              │ • admins.txt• props.txt   │
                              │ • appts.txt • reviews.txt │
                              └───────────────────────────┘
```

<details>
<summary><b>Click to view Mermaid Diagram syntax</b></summary>

```mermaid
graph TD
    User([Clients / Property Seekers]) -->|Book Appointments, Review Agents, Browse Listings| Portal[FindMyAgent Web Portal]
    Agent([Real Estate Agents]) -->|Manage Listings, Respond to Bookings, Track Ratings| Portal
    Admin([System Administrators]) -->|Platform Analytics, User / Agent / Booking Moderation| Portal
    Portal -->|MVC Routing| Servlets[Jakarta Servlets 6.0]
    Servlets -->|Business Logic & BST / SelectionSort| Handlers[File Handlers & DSA Layer]
    Handlers -->|Pipe-Delimited Flat Storage| Storage[(app-data File DB)]
```

</details>

---

## ✨ Key Features

### 1. Client / User Experience
- **Agent Discovery & Directory:** Browse qualified real estate professionals featuring profiles, agencies, contact information, spoken languages, and locations.
- **Algorithm-Powered Sorting:** Rank agents dynamically based on client review ratings in both **Highest Rated** and **Lowest Rated** orders.
- **Direct Appointment Scheduling:** Book consultation sessions (`In-Person Viewing`, `Virtual Tour`, etc.) with preferred agents, complete with date, time, urgency priority (`Normal` / `Urgent`), and custom notes.
- **Client Appointment Center:** Track scheduled appointments, monitor status (`Pending`, `Confirmed`, `Completed`, `Cancelled`), and cancel bookings when necessary.
- **Client Reviews & Star Ratings:** Submit verified feedback for agents after property transactions (`Sale`, `Purchase`, `Rental`) with 1-to-5 star ratings that dynamically update agent score averages.
- **Property Showcase:** Explore properties with filters for bedrooms, bathrooms, square footage, amenities, and agent representations.

### 2. Real Estate Agent Suite
- **Comprehensive Agent Registration:** Streamlined onboarding featuring license numbers, broker agency affiliations, service locations, sales track records, spoken languages, specializations, and profile image uploads.
- **Live Activity Tracking:** Presence is automatically marked **Online** upon logging in and reset to **Offline** on logout.
- **Agent Performance Dashboard:** Metric cards reporting incoming appointments, verified client reviews, and active property listings.
- **Booking Management:** Review incoming user booking requests, inspect contact details, and update statuses (`Pending`, `Confirmed`, `Completed`, `Cancelled`).
- **Property Listing Management:** Add and manage property listings with multi-attribute specifications (title, type, price, status, location, bedrooms, bathrooms, area, construction year, multi-select amenities, and property photos).
- **Review & Rating Breakdown:** Inspect client feedback with analytical star distribution counts (5-star, 4-star, 3-star, and 1-2 star breakdowns).

### 3. System Administrator Control Center
- **System-Wide Metrics:** Real-time counters showing total registered users, total agents, currently active (online) agents, and total scheduled appointments.
- **User Management:** Onboard users manually or remove existing accounts by User ID.
- **Agent Management:** Register vetted agents with credential inspection and photo uploads, or delete agent accounts.
- **Appointment Oversight:** Audit all booked sessions across the portal and remove invalid or expired bookings.
- **Administrator Role Management:** Provision new Administrator and Moderator credentials.

---

## 🧠 Data Structures & Algorithms (DSA)

This project features custom data structure and algorithmic implementations:

### 1. Binary Search Tree (BST) for Agent Data (`AgentTree` & `AgentNode`)
- **Key Extraction:** Agents are keyed in the BST by extracting their numeric ID segment from their alphanumeric identifier (`AG-XXXX`).
- **Insert Operation:** `insertNewAgent(Agent agent)` inserts new agent nodes while maintaining binary search tree invariants (`left < current <= right`).
- **Tree Traversals:**
  - **In-Order Traversal (`InOrder`):** Traverses agents in ascending numeric key order and writes clean, sorted records to disk storage.
  - **Pre-Order Traversal (`preOrder`):** Root-first traversal.
  - **Post-Order Traversal (`postOrder`):** Children-first traversal.

```text
                                [ AG-5112 (Root) ]
                                /                \
                     (Key < 5112)                (Key > 5112)
                               /                  \
                    [ AG-1245 ]                    [ AG-7485 ]
                    /         \                    /         \
         (Key < 1245)     (Key > 1245)  (Key < 7485)     (Key > 7485)
                  /             \            /                 \
            [ AG-1160 ]     [ AG-2228 ]  [ AG-6439 ]       [ AG-8948 ]

  ┌────────────────────────────────────────────────────────────────────────┐
  │                           TREE TRAVERSAL MODES                         │
  ├────────────────────────────────────────────────────────────────────────┤
  │ • In-Order   (Left -> Root -> Right): 1160, 1245, 2228, 5112, 6439,    │
  │                                       7485, 8948 (Sorted Order to Disk)│
  │ • Pre-Order  (Root -> Left -> Right): 5112, 1245, 1160, 2228, 7485,    │
  │                                       6439, 8948                       │
  │ • Post-Order (Left -> Right -> Root): 1160, 2228, 1245, 6439, 8948,    │
  │                                       7485, 5112                       │
  └────────────────────────────────────────────────────────────────────────┘
```

<details>
<summary><b>Click to view Mermaid Diagram syntax</b></summary>

```mermaid
graph TD
    root["AG-5112 (Root)"]
    root --> left["AG-1245 (< 5112)"]
    root --> right["AG-7485 (> 5112)"]
    left --> ll["AG-1160 (< 1245)"]
    left --> lr["AG-2228 (> 1245)"]
    right --> rl["AG-6439 (< 7485)"]
    right --> rr["AG-8948 (> 7485)"]
```

</details>

### 2. Selection Sort Algorithm (`SelectionSort`)
- **`sortByHighestOrder(String[] agentsList)`:** Custom sorting pass comparing pipe-delimited agent rating indices (`rating` at index 10) to order agents from highest to lowest score.
- **`sortByLowestOrder(String[] agentsList)`:** Orders agents from lowest to highest score for filtering.

---

## 🏗 System Architecture

The project follows the standard **Model-View-Controller (MVC)** architectural design:

```text
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                               1. PRESENTATION LAYER (VIEW)                             │
│                                                                                        │
│   • index.jsp              • UserDashboard.jsp         • AgentDashboard.jsp            │
│   • UserAppointments.jsp   • AgentAppointments.jsp     • AdminDashboard.jsp            │
│   • UserProperties.jsp     • AgentProperties.jsp       • AgentReviews.jsp              │
│   • Bootstrap 5.3 UI Components, Modals, Forms & SVG Icons                             │
└───────────────────────────────────────────┬────────────────────────────────────────────┘
                                            │ ▲
               HTTP Request (GET / POST)    │ │ HTML / JSP Forward
               Form submissions & Actions   │ │ (Attributes & Session State Loaded)
                                            ▼ │
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                              2. CONTROLLER LAYER (SERVLETS)                            │
│                                                                                        │
│   • HomeServlet               • UserDashboardServlet     • AgentDashboardServlet       │
│   • UserAppointmentsServlet   • AgentAppointmentServlet  • AdminDashboardServlet       │
│   • UserPropertiesServlet     • AgentPropertiesServlet   • AgentReviewsServlet         │
│   • UserLogin / UserSignup    • AgentLogin / AgentSignup • AdminLoginServlet           │
└───────────────────────────────────────────┬────────────────────────────────────────────┘
                                            │ ▲
               Invokes Business Logic       │ │ Returns Domain Models,
               & Algorithmic Methods        │ │ Collections & HashMaps
                                            ▼ │
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                              3. MODEL & DATA STRUCTURES LAYER                          │
│                                                                                        │
│   Domain Entities:             Custom Algorithms:          File Handler DAOs:          │
│   • User / Agent / Admin       • AgentTree (BST)           • LoginHandler              │
│   • Property                   • AgentNode                 • AppointmentsFileHandler   │
│   • Appointment                • SelectionSort             • PropertiesFileHandler     │
│   • Review                     • StatsHandler              • ReviewsFileHandler        │
└───────────────────────────────────────────┬────────────────────────────────────────────┘
                                            │ ▲
               Buffered Write / Append      │ │ BufferedReader Streams
               Pipe-Delimited Records       │ │ Split by "|" Delimiter
                                            ▼ │
┌────────────────────────────────────────────────────────────────────────────────────────┐
│                               4. PERSISTENCE LAYER (APP-DATA)                          │
│                                                                                        │
│   • users.txt        • agents.txt       • admins.txt                                   │
│   • properties.txt   • appointments.txt • reviews.txt                                  │
└────────────────────────────────────────────────────────────────────────────────────────┘
```

<details>
<summary><b>Click to view Mermaid Diagram syntax</b></summary>

```mermaid
flowchart LR
    subgraph View ["Presentation (JSP & Web)"]
        V1[index.jsp]
        V2[UserDashboard.jsp]
        V3[AgentDashboard.jsp]
        V4[AdminDashboard.jsp]
        V5[Bootstrap 5 UI Components]
    end

    subgraph Controller ["Controller Layer (Jakarta Servlets)"]
        C1[HomeServlet]
        C2[UserDashboardServlet]
        C3[AgentAppointmentServlet]
        C4[AgentPropertiesServlet]
        C5[AdminDashboardServlet]
        C6[Auth Servlets]
    end

    subgraph Model ["Model & Logic Layer"]
        M1[User / Agent / Admin Models]
        M2[Property / Appointment / Review Models]
        M3[AgentTree / SelectionSort DSA]
        M4[File Handlers Layer]
    end

    subgraph Database ["Persistence Layer (app-data)"]
        D1[(users.txt)]
        D2[(agents.txt)]
        D3[(admins.txt)]
        D4[(properties.txt)]
        D5[(appointments.txt)]
        D6[(reviews.txt)]
    end

    View -->|HTTP Request / Form Data| Controller
    Controller -->|Invoke Business Logic & Models| Model
    Model -->|Read / Write Delimited Data| Database
    Database -->|Raw Stream / Records| Model
    Model -->|Domain Objects & Collections| Controller
    Controller -->|Set Attributes & Forward| View
```

</details>

---

## 🗄 File-Based Database Schema

The persistence layer uses pipe-separated (`|`) flat text files stored under `src/app-data/`.

| File | Delimited Schema | Description |
| :--- | :--- | :--- |
| `users.txt` | `userId \| name \| email \| password \| contactNumber \| date` | Client / user profiles |
| `agents.txt` | `agentId \| name \| email \| password \| licenseNumber \| agency \| location \| propertiesSold \| experience \| bio \| rating \| contactNumber \| languages \| specializations \| agentImage \| date \| status` | Agent profiles, ratings & credentials |
| `admins.txt` | `adminId \| name \| email \| password \| contactNumber \| role \| date` | Administrative logins & roles |
| `properties.txt` | `title \| propertyType \| addedByAgent \| price \| status \| address \| city \| province \| bedroomCount \| bathroomCount \| size \| builtYear \| amenities \| propertyImage` | Listed properties & details |
| `appointments.txt` | `appointmentId \| agentName \| userName \| type \| priority \| date \| time \| notes \| status` | Scheduled bookings |
| `reviews.txt` | `title \| content \| userName \| agentName \| transactionType \| date \| starsCount` | Client feedback & ratings |

---

## 📁 Project Directory Structure

```text
FindMyAgent-Portal/
├── pom.xml                                   # Maven configuration (Java 21, Servlet 6, JSTL 3)
├── mvnw / mvnw.cmd                           # Cross-platform Maven Wrapper scripts
├── README.md                                 # Project documentation
└── src/
    ├── app-data/                             # Flat-file database storage
    │   ├── admins.txt
    │   ├── agents.txt
    │   ├── appointments.txt
    │   ├── properties.txt
    │   ├── reviews.txt
    │   └── users.txt
    └── main/
        ├── java/org/example/realstateagentfindersystem/
        │   ├── dataStructures/               # Custom Data Structures & Algorithms
        │   │   ├── AgentNode.java            # BST Node representation for Agents
        │   │   ├── AgentTree.java            # Binary Search Tree with tree traversals
        │   │   └── SelectionSort.java        # Custom Selection Sort implementation
        │   ├── fileHandlers/                 # I/O Handlers & Database abstraction
        │   │   ├── AdminDashboardFileHandler.java
        │   │   ├── AgentDashboardFileHandler.java
        │   │   ├── AgentRegistrationFileHandler.java
        │   │   ├── AppointmentsFileHandler.java
        │   │   ├── FileHandlerForSorting.java
        │   │   ├── LoginHandler.java
        │   │   ├── PropertiesFileHandler.java
        │   │   ├── RegistrationHandler.java
        │   │   ├── ReviewsFileHandler.java
        │   │   ├── StatsHandler.java
        │   │   └── UserDashboardSessionHandler.java
        │   ├── models/                       # Object-Oriented Domain Entities
        │   │   ├── Admin.java                # Extends User
        │   │   ├── Agent.java                # Extends User
        │   │   ├── Appointment.java
        │   │   ├── Property.java
        │   │   ├── Review.java
        │   │   └── User.java                 # Base User Entity
        │   └── servlets/                     # Controller Layer (HTTP Controllers)
        │       ├── AdminDashboardServlet.java
        │       ├── AdminLoginServlet.java
        │       ├── AgentAppointmentServlet.java
        │       ├── AgentDashboardServlet.java
        │       ├── AgentLoginServlet.java
        │       ├── AgentPropertiesServlet.java
        │       ├── AgentReviewsServlet.java
        │       ├── AgentSignupServlet.java
        │       ├── HomeServlet.java
        │       ├── UserAppointmentsServlet.java
        │       ├── UserDashboardServlet.java
        │       ├── UserLoginServlet.java
        │       ├── UserPropertiesServlet.java
        │       ├── UserReviewsServlet.java
        │       └── UserSignupServlet.java
        └── webapp/                           # Web presentation resources
            ├── WEB-INF/
            │   └── web.xml                   # Web application deployment descriptor
            ├── images/                       # Uploaded agent avatars & property media
            │   ├── agents/
            │   └── properties/
            ├── index.jsp                     # Public homepage & hero landing
            ├── login.html                    # Unified role selector for Login
            ├── signup.html                   # Unified role selector for Signup
            ├── UserLogin.jsp                 # Client authentication
            ├── UserSignup.jsp                # Client registration
            ├── UserDashboard.jsp             # Client dashboard & agent browser
            ├── UserAppointments.jsp          # Client appointment scheduling
            ├── UserProperties.jsp            # Client property showcase
            ├── AgentLogin.jsp                # Agent authentication
            ├── AgentSignup.jsp               # Agent registration & portfolio setup
            ├── AgentDashboard.jsp            # Agent dashboard & analytics
            ├── AgentAppointments.jsp         # Agent appointment management
            ├── AgentProperties.jsp           # Agent property listing management
            ├── AgentReviews.jsp              # Agent rating analytics
            ├── AdminLogin.jsp                # Administrator login
            └── AdminDashboard.jsp            # Admin control panel
```

---

## 🧭 URL Routing & Servlet Mappings

| URL Pattern | Servlet Name | HTTP Methods | Description |
| :--- | :--- | :--- | :--- |
| `/home` | `HomeServlet` | `GET` | Landing page with featured agents & stats |
| `/login.html` | Static HTML | `GET` | Role selector portal (User, Agent, Admin) |
| `/signup.html` | Static HTML | `GET` | Role selector portal for registration |
| `/user-login` | `UserLoginServlet` | `GET`, `POST` | User login and session initiation |
| `/user-signup` | `UserSignupServlet` | `GET`, `POST` | User account creation |
| `/user-dashboard` | `UserDashboardServlet` | `GET`, `POST` | Agent directory, sorting, review submissions |
| `/user-appointments` | `UserAppointmentsServlet` | `GET`, `POST` | View, book, or cancel client appointments |
| `/user-properties` | `UserPropertiesServlet` | `GET` | Catalog of listed real estate properties |
| `/agent-login` | `AgentLoginServlet` | `GET`, `POST` | Agent login (sets Online) / Logout (sets Offline) |
| `/agent-signup` | `AgentSignupServlet` | `GET`, `POST` | Agent onboarding & photo upload |
| `/agent-dashboard` | `AgentDashboardServlet` | `GET` | Agent performance metrics & portal hub |
| `/agent-appointments`| `AgentAppointmentServlet` | `GET`, `POST` | Accept, update, or cancel bookings |
| `/agent-properties` | `AgentPropertiesServlet` | `GET`, `POST` | Upload, publish, and delete properties |
| `/agent-reviews` | `AgentReviewsServlet` | `GET` | Agent rating statistics and reviews |
| `/admin-login` | `AdminLoginServlet` | `GET`, `POST` | Administrator sign-in |
| `/admin-dashboard` | `AdminDashboardServlet` | `GET`, `POST` | Full administrative control & account manager |

---

## 💻 Tech Stack

- **Backend:** Java 21, Jakarta EE 10 (Jakarta Servlet 6.1.0, JSTL 3.0.0 / GlassFish 3.0.1)
- **Architecture:** MVC (Model-View-Controller)
- **Persistence:** Custom Flat-File Storage with Pipe (`|`) delimiters
- **Data Structures:** Custom Binary Search Tree (`AgentTree`), Selection Sort algorithm
- **Frontend:** JSP, Bootstrap 5.3.2, Bootstrap Icons 1.11.1, Google Fonts (Poppins)
- **Build & Dependency Tool:** Apache Maven 3.8+ (WAR packaging)
- **Server Runtime:** Apache Tomcat 10.1+ / Eclipse Jetty 12+ / GlassFish 7+

---

## ⚙️ Prerequisites & Requirements

Before deploying the application, ensure your environment meets the following requirements:

1. **Java Development Kit (JDK):** Version 21 or higher installed and added to your system `PATH`.
   ```bash
   java -version
   ```
2. **Apache Maven:** Version 3.8+ (or use the included Maven wrapper `./mvnw` / `mvnw.cmd`).
   ```bash
   mvn -version
   ```
3. **Servlet Container / Application Server:** **Apache Tomcat 10.1+** (required for `jakarta.*` namespace compatibility; Tomcat 9 and earlier use `javax.*` and are **not** compatible).
4. **IDE (Optional):** IntelliJ IDEA (Ultimate recommended for Tomcat integration) or Eclipse IDE for Enterprise Java.

---

## 🚀 Installation & Setup Guide

### 1. Clone the Repository
```bash
git clone https://github.com/Naviya2/FindMyAgent-Portal.git
cd FindMyAgent-Portal
```

### 2. Configure File Storage Paths
> [!IMPORTANT]
> The project currently contains absolute file paths configured for file operations and image uploads. Before starting the server, adjust these paths to match your local repository directory. Refer to the [Configuration & Hardcoded Paths](#-configuration--hardcoded-paths-important) section below.

### 3. Build the WAR Package
Compile and package the project into a deployable Web Application Archive (`.war`):

```bash
# Using local Maven
mvn clean package

# Or using Maven Wrapper (Windows)
.\mvnw.cmd clean package

# Or using Maven Wrapper (Linux / macOS)
./mvnw clean package
```

The compiled artifact will be generated in `target/RealStateAgentFinderSystem.war`.

### 4. Deploying to Apache Tomcat 10.1+

#### Option A: Direct Deployment via Tomcat `webapps`
1. Copy `target/RealStateAgentFinderSystem.war` into your Tomcat installation's `webapps/` folder.
2. Start Tomcat using `<TOMCAT_HOME>/bin/startup.bat` (Windows) or `<TOMCAT_HOME>/bin/startup.sh` (Linux/macOS).
3. Access the application in your browser:
   ```
   http://localhost:8080/RealStateAgentFinderSystem/home
   ```

#### Option B: Running from IntelliJ IDEA
1. Open the project in IntelliJ IDEA.
2. Navigate to **Run** > **Edit Configurations...** > **+** > **Tomcat Server** > **Local**.
3. Select your Apache Tomcat 10.1+ installation directory.
4. Under the **Deployment** tab, click **+** > **Artifact...** and select `RealStateAgentFinderSystem:war exploded`.
5. Set the Application Context to `/` or `/RealStateAgentFinderSystem`.
6. Click **Apply** and **Run**.

---

## ⚠️ Configuration & Hardcoded Paths (Important)

In the current version, file handlers and servlet upload routines reference an absolute local path:

```java
"D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\..."
```

### Files Requiring Path Updates
To run the project on your machine, perform a search and replace for this base path across the following files:

| Layer | Source Files | Purpose |
| :--- | :--- | :--- |
| **File Handlers** | `AdminDashboardFileHandler.java`<br>`AgentDashboardFileHandler.java`<br>`AgentRegistrationFileHandler.java`<br>`AppointmentsFileHandler.java`<br>`FileHandlerForSorting.java`<br>`LoginHandler.java`<br>`PropertiesFileHandler.java`<br>`RegistrationHandler.java`<br>`ReviewsFileHandler.java`<br>`StatsHandler.java`<br>`UserDashboardSessionHandler.java` | Reading and writing user, agent, admin, property, appointment, and review data |
| **Servlets** | `AdminDashboardServlet.java`<br>`AgentPropertiesServlet.java`<br>`AgentSignupServlet.java` | Target directories for uploaded agent avatars and property photos |

> [!TIP]
> **Recommended Refactoring:** To make the application fully environment-independent, refactor the file lookups to use `getServletContext().getRealPath("/")` or load database files via the classpath using `ClassLoader.getResourceAsStream()`.

---

## 🔑 Demo Credentials

You can use the existing preloaded records in `src/app-data/` to test each role:

### 👑 Administrator Account
- **Email:** `navindudilmin@gmail.com`
- **Password:** `12345678`
- **Role:** Moderator / Super Admin
- **Alternative Admin:** `senaweerasasindu@gmaill.com` / `12345678`

### 🏢 Real Estate Agent Account
- **Email:** `abcd@gmail.com`
- **Password:** `1223456789`
- **Name:** abcd (Agency: Leo, Location: Matara)
- **Alternative Agent:** `email@gmail.com` / `456456456`

### 👤 Client / User Account
- **Email:** `senaweera@gmail.com`
- **Password:** `987654321`
- **Name:** Sasindu Senaweera
- **Alternative User:** `Sachi@gmail.com` / `987654321`

---

## 🗺 Future Roadmap

- [ ] **Relational Database Migration:** Migrate file-based text persistence to MySQL / PostgreSQL using Hibernate or Spring Data JPA.
- [ ] **Password Hashing:** Integrate BCrypt or Argon2 password hashing in place of plaintext credentials.
- [ ] **Dynamic Path Resolution:** Replace absolute system paths with relative servlet context paths or environment variables (`APP_DATA_DIR`).
- [ ] **Real-time Notifications:** Add WebSocket-based instant appointment alerts between users and agents.
- [ ] **Interactive Map Integration:** Integrate Google Maps API / Leaflet for geographic property exploration.

---

## 📄 License & Authors

- **Author / Developer:** Navindu Dilmin ([@Naviya2](https://github.com/Naviya2))
- **Repository:** [FindMyAgent-Portal](https://github.com/Naviya2/FindMyAgent-Portal)
- **License:** Open-source for educational and demonstration purposes under the [MIT License](LICENSE).
