<%@ page import="java.sql.*, connection.Dbconnection" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    
    String companyEmail = (String) session.getAttribute("email");
    String companyName = (String) session.getAttribute("company_name");

    if (companyEmail == null) {
        response.sendRedirect("company_login.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement pst = null;
    ResultSet rs = null;
%>

<!DOCTYPE html> 
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Verified Student Documents | EduVerify</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
       
        h2 { font-weight:600; color:#0d47a1; }
        .card { border:none; border-radius:15px; box-shadow:0 6px 15px rgba(0,0,0,0.1); margin-bottom:25px; }
        .student-img { width:140px; height:140px; border-radius:50%; border:4px solid #0d47a1; object-fit:cover; }
        .hash-box { font-family:monospace; background:#f8f9fa; padding:10px; border-radius:6px; border:1px solid #dcdcdc; }
        .btn-view { background:#1565c0; color:#fff; border-radius:8px; }
        .btn-download { background:#2e7d32; color:#fff; border-radius:8px; }
        .btn-request { background:#f57c00; color:#fff; border-radius:8px; }
        .btn-request:hover { background:#ef6c00; }
    </style>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
        <script> alert("<%=msg%>");</script>
        <%
            }
            session.removeAttribute("msg");
        %>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg fixed-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <i class="bi bi-shield-lock-fill"></i> EduBlock
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="bi bi-list"></span>
            </button>
            
            
            
 <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto fw-semibold">
                    <!-- Student Dropdown -->
                     <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("Company_Home") ? "active" : "" %>" href="Company_Home.jsp">
                <i class="bi bi-house-door"></i> Home
            </a>
        </li>
          <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("Req_College") ? "active" : "" %>" href="Req_College.jsp">
                Initial Verification
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("company_verification_results") ? "active" : "" %>" href="company_verification_results.jsp">
                 View & Req Document
            </a>
        </li>
        
      
        <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("view_student_qr") ? "active" : "" %>" href="view_student_qr.jsp">
                View Final Verification
            </a>
        </li>
         <li class="nav-item">
                        <a class="nav-link <%= request.getRequestURI().contains("logout") ? "active" : "" %>" href="index.jsp">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </li>
        
                  
                    
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-content">
            <h1>Verify Academic Documents Instantly</h1>
            <p>EduVerify connects Students, Colleges, and Companies to securely verify academic documents using QR codes and hash values — ensuring authenticity and trust in real-time.</p>
            <a href="student_register.jsp">Get Started</a>
        </div>
    </section>
<div class="container py-4">
    <h2 class="text-center mb-4">Verified Student Documents</h2>
    <!-- Email Filter -->
<div class="card p-3 mb-4 shadow-sm">
    <label class="fw-bold">Search by Student Email:</label>
    <input type="text" id="emailFilter" class="form-control" placeholder="Enter student email...">
</div>


    <%
        try {
            Dbconnection db = new Dbconnection();
            conn = db.getConnection();

            pst = conn.prepareStatement(
                "SELECT * FROM company_verification_results WHERE company_email = ? ORDER BY sent_at DESC"
            );
            pst.setString(1, companyEmail);
            rs = pst.executeQuery();

            boolean found = false;
            while (rs.next()) {
                found = true;
    %>

    <div class="card p-4 shadow-sm student-card" data-email="<%= rs.getString("student_email") %>">

        <div class="row align-items-center">
            <div class="col-md-3 text-center">
                <img src="student_image.jsp?name=<%= rs.getInt("student_id") %>" 
                     class="student-img" alt="Student Image"
                     onerror="this.src='assets/default-user.png';">
                <h5 class="mt-2 text-primary"><%= rs.getString("student_name") %></h5>
                <p class="text-muted small"><%= rs.getString("student_email") %></p>
            </div>

            <div class="col-md-9">
                <table class="table table-borderless">
                    <tr><th>University Roll No</th><td><%= rs.getString("uni_roll_no") %></td>
                        <th>Branch</th><td><%= rs.getString("branch") %></td></tr>
                    <tr><th>Institution</th><td><%= rs.getString("institution") %></td>
                        <th>Passed Out</th><td><%= rs.getString("passedout_yr") %></td></tr>
                    <tr><th>Verified On</th><td colspan="3"><%= rs.getTimestamp("sent_at") %></td></tr>
                </table>

                <p><strong>Hash Value:</strong></p>
                <div class="hash-box"><%= rs.getString("hash_value") %></div>

                <div class="mt-3">
                    <a href="view_document?id=<%= rs.getString("doc_id") %>" target="_blank" class="btn btn-view me-2">🔍 View</a>
                    <a href="download_document?id=<%= rs.getString("doc_id") %>" class="btn btn-download me-2">⬇️ Download</a>

                    <!-- Request info button -->
                    <%
    // Fetch current request status from doc_requesting_mail table
    String status = "pending";

    try {
        Dbconnection dbr = new Dbconnection();
        Connection conStatus = dbr.getConnection();

        PreparedStatement psStatus = conStatus.prepareStatement(
            "SELECT status FROM doc_requesting_mail WHERE student_id=? AND company_email=? AND doc_id=? ORDER BY id DESC LIMIT 1"
        );
        psStatus.setInt(1, rs.getInt("student_id"));
        psStatus.setString(2, companyEmail);
        psStatus.setInt(3, rs.getInt("doc_id"));

        ResultSet rsStatus = psStatus.executeQuery();
        if (rsStatus.next()) {
            status = rsStatus.getString("status");
        }
    } catch (Exception ex) {
        ex.printStackTrace();
    }
%>

<!-- STATUS WISE BUTTONS -->
<div class="mt-3">

<% if ("pending".equals(status)) { %>

    <!-- SHOW REQUEST BUTTON -->
    <form action="Send_Request_To_Student" method="post" class="d-inline">
        <input type="hidden" name="student_id" value="<%= rs.getInt("student_id") %>">
        <input type="hidden" name="student_email" value="<%= rs.getString("student_email") %>">
        <input type="hidden" name="student_name" value="<%= rs.getString("student_name") %>">
        <input type="hidden" name="company_email" value="<%= companyEmail %>">
        <input type="hidden" name="company_name" value="<%= companyName %>">
        <input type="hidden" name="doc_type" value="<%= rs.getString("doc_type") %>">
        <input type="hidden" name="doc_id" value="<%= rs.getInt("doc_id") %>">
        <input type="hidden" name="hash_value" value="<%= rs.getString("hash_value") %>">

        <button type="submit" class="btn btn-warning btn-sm">
            📩 Document Req to Student
        </button>
    </form>

<% } else if ("requested".equals(status)) { %>

    <!-- AFTER REQUEST SENT -->
    <button class="btn btn-primary btn-sm" disabled>
        ✔ Requested
    </button>

<% } else if ("sent_to_company".equals(status)) { %>

    <!-- FUTURE FLOW -->
    <button class="btn btn-success btn-sm" disabled>
        ✔ Student Sent Document
    </button>

<% } %>

</div>

                </div>
            </div>
        </div>
    </div>

    <%
            }
            if (!found) {
    %>
        <div class="alert alert-info text-center mt-5">No verified student records found yet.</div>
    <%
            }
        } catch (Exception e) {
            out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
        } finally {
            if (rs != null) rs.close();
            if (pst != null) pst.close();
            if (conn != null) conn.close();
        }
    %>
</div>
<br>
            <br>
            <footer class="footer text-light pt-5">
    <div class="container">
        <div class="row gy-4">
            <!-- About Section -->
            <div class="col-lg-4 col-md-6">
                <h5 class="fw-bold mb-3">EduVerify</h5>
                <p>
                    EduVerify is a secure academic certificate verification platform connecting 
                    <strong>Students, Colleges,</strong> and <strong>Companies</strong> to ensure authenticity and transparency. 
                    We aim to eliminate fake credentials and build trust in education verification.
                </p>
            </div>

            <!-- Quick Links -->
            <div class="col-lg-2 col-md-6">
                <h6 class="fw-bold mb-3">Quick Links</h6>
                <ul class="list-unstyled">
                    <li><a href="#" class="footer-link">Home</a></li>
                    <li><a href="#" class="footer-link">About</a></li>
                    <li><a href="#" class="footer-link">How It Works</a></li>
                    <li><a href="#" class="footer-link">Contact</a></li>
                </ul>
            </div>

            <!-- Contact Info -->
            <div class="col-lg-3 col-md-6">
                <h6 class="fw-bold mb-3">Contact Us</h6>
                
                <p><i class="bi bi-envelope-fill me-2"></i>support@eduverify.com</p>
                <p><i class="bi bi-telephone-fill me-2"></i>+91 98765 43210</p>
            </div>

            <!-- Social Links -->
            <div class="col-lg-3 col-md-6">
                <h6 class="fw-bold mb-3">Follow Us</h6>
                <div class="social-links">
                    <a href="#"><i class="bi bi-facebook fs-4 me-3"></i></a>
                    <a href="#"><i class="bi bi-twitter fs-4 me-3"></i></a>
                    <a href="#"><i class="bi bi-linkedin fs-4 me-3"></i></a>
                    <a href="#"><i class="bi bi-instagram fs-4"></i></a>
                </div>
            </div>
        </div>

      
    </div>
</footer>
<script>
document.getElementById("emailFilter").addEventListener("keyup", function () {
    let value = this.value.toLowerCase().trim();
    let cards = document.querySelectorAll(".student-card");
    let found = false;

    cards.forEach(card => {
        let email = card.getAttribute("data-email").toLowerCase();

        if (email.includes(value)) {
            card.style.display = "block";
            found = true;
        } else {
            card.style.display = "none";
        }
    });

    // Show "No results" message
    let msgBox = document.getElementById("noEmailResults");

    if (!found && value !== "") {
        if (!msgBox) {
            let msg = document.createElement("h4");
            msg.id = "noEmailResults";
            msg.className = "text-center text-danger mt-4";
            msg.innerText = "No matching student emails found!";
            document.querySelector(".container").appendChild(msg);
        }
    } else {
        if (msgBox) msgBox.remove();
    }
});
</script>


    <!-- JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
