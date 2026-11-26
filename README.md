# Detecting Suspicious File Migration or Replication in the Cloud

 📌 Project Overview

Detecting Suspicious File Migration or Replication in the Cloud is a cloud security project designed to protect sensitive data stored in cloud environments.

Cloud storage provides flexibility and scalability, but unauthorized file migration and replication can create security risks. This project uses file fragmentation, secure fragment placement, controlled replication, and continuous monitoring to improve cloud data security.

The main objective is to prevent unauthorized file movement, detect suspicious activities, and ensure secure data storage and availability.

 🎯 Objectives

- Improve the security of files stored in cloud environments.
- Divide files into smaller fragments using a fragmentation technique.
- Store file fragments across different cloud storage nodes.
- Prevent unauthorized file migration and replication.
- Monitor file transfers and detect suspicious activities.
- Maintain data availability through controlled replication.

 🚀 Key Features

- **User Authentication:** Secure registration and login for users and data owners.
- **File Fragmentation:** Divides uploaded files into smaller fragments based on a specified threshold.
- **Secure Fragment Placement:** Uses T-Coloring techniques to avoid placing fragments of the same file on nearby nodes.
- **Controlled Replication:** Maintains data availability while controlling file replication.
- **Activity Monitoring:** Monitors file transfers and storage activities.
- **Suspicious Activity Detection:** Identifies unauthorized file migration or replication.
- **Database Management:** Maintains user, file, fragment, and storage-related information.

 🛠️ Technologies Used

| Category              | Technologies               |
| --------------------- | -------------------------- |
| Programming Language  | Java                       |
| Frontend              | HTML, CSS, JavaScript, JSP |
| Backend               | Java Servlets, J2EE        |
| Database              | MySQL                      |
| Database Connectivity | JDBC                       |
| Server                | Apache Tomcat              |
| IDE                   | NetBeans                   |

 📂 Project Modules

1. **Data Owner Module**

   - Register and log in.
   - Upload files.
   - Set fragmentation thresholds.
   - Manage uploaded files.

2. **User Module**

   - Register and log in.
   - View available files.
   - Select and download files.

3. **File Fragmentation Module**

   - Divides files into smaller fragments according to the specified threshold.

4. **Fragment Placement Module**

   - Uses the T-Coloring technique to distribute fragments across cloud storage nodes.

5. **Replication Module**

   - Creates controlled replicas to improve data availability and reduce access time.

6. **Monitoring and Detection Module**

   - Monitors file transfers.
   - Identifies suspicious migration or replication activities.
   - Generates alerts when unauthorized activities are detected.

## 🔄 Project Workflow

1. The data owner logs into the system.
2. The data owner uploads a file.
3. The uploaded file is divided into multiple fragments.
4. Fragments are securely distributed across cloud storage nodes.
5. Controlled replication is performed to maintain availability.
6. The monitoring system tracks file transfer activities.
7. Suspicious migration or replication activities are detected.
8. Alerts are generated when unauthorized activities are identified.

 🏗️ System Architecture

Data Owner / User
↓
Java Server Pages (JSP)
↓
Java Servlets
↓
JDBC Connectivity
↓
MySQL Database
↓
File Fragmentation
↓
Secure Fragment Placement
↓
Cloud Storage Nodes
↓
Monitoring and Suspicious Activity Detection
↓
Alert Generation

 💡 Advantages

- Enhances cloud data security.
- Reduces the risk of unauthorized file migration.
- Improves data availability through controlled replication.
- Provides continuous monitoring of file activities.
- Prevents storing complete files on a single storage node.

## 🔮 Future Enhancements

- Integrate advanced anomaly detection techniques.
- Implement real-time notification mechanisms.
- Enhance cloud storage integration.
- Introduce machine learning techniques for suspicious activity detection.
- Improve monitoring and reporting capabilities.

 Project Information

**Project Title:** Detecting Suspicious File Migration or Replication in the Cloud

**Project Type:** Final Year Academic Project

**Domain:** Cloud Computing and Security

**Programming Language:** Java

**Database:** SQL

## 📖 Conclusion

This project provides a security-focused approach to cloud file storage by combining file fragmentation, secure fragment placement, controlled replication, and monitoring. It aims to improve data confidentiality and availability while detecting unauthorized file migration and replication activities.
