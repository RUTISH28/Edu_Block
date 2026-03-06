<%@ page import="java.sql.*, connection.Dbconnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Integer id = (Integer) session.getAttribute("id");

    if (id == null) {
%>
        <script>
            alert("Session expired! Please login again!");
            window.location = "College_Login.jsp";
        </script>
<%
        return;
    }

    ResultSet rs = null;
    PreparedStatement ps = null;
    Connection conn = null;

    try {
        Dbconnection db = new Dbconnection();
        conn = db.getConnection();

        ps = conn.prepareStatement("SELECT * FROM student_documents WHERE college_id=?");
        ps.setInt(1, id);

        rs = ps.executeQuery();

%>

<!DOCTYPE html>
<html>
<head>
    <title>Uploaded Student Documents</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
     <link rel="stylesheet" href="assets/css/style.css">
    <style>
      

        .card-custom {
            border-radius:16px;
            padding:20px;
            background:white;
            box-shadow:0 4px 25px rgba(0,0,0,0.15);
            margin-bottom:25px;
        }

        .header-text {
            color:#0d6efd;
            font-weight:800;
            letter-spacing:1px;
        }

        .student-photo {
            width:140px;
            height:140px;
            border-radius:50%;
            object-fit:cover;
            border:4px solid #0d6efd;
            margin-bottom:10px;
        }

        .label-title {
            font-weight:bold;
            color:#003566;
        }
    </style>
</head>

<body>
    
    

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
            <a class="nav-link <%= request.getRequestURI().contains("College_home") ? "active" : "" %>" href="College_home.jsp">
                <i class="bi bi-house-door"></i> Home
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("Upload_student_details") ? "active" : "" %>" href="Upload_student_details.jsp">
                  Upload Student Documents
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("View_company_req") ? "active" : "" %>" href="View_company_req.jsp">
               View Company Req
            </a>
        </li>
          <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("View_Students") ? "active" : "" %>" href="View_Students.jsp">
               View Students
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

<div class="container mt-5">

    <h3 class="text-center header-text mb-4">Uploaded Student Certificates</h3>

    <!-- 🔍 Search Filter Box -->
    <div class="container mb-4">
        <div class="card p-3 shadow-sm">
            <label class="fw-bold">Search by University Roll Number:</label>
            <input type="text" id="searchRoll" class="form-control" placeholder="Enter roll number to filter...">
        </div>
    </div>

<%
    int count = 0;

    while (rs.next()) {
        count++;

        String student_name = rs.getString("student_name");
        String uni_roll = rs.getString("uni_roll_no");
        String branch = rs.getString("branch");
        String passed_out = rs.getString("passedout_yr");
        String institute = rs.getString("institution");
        String doc_type = rs.getString("doc_type");
        String student_mail = rs.getString("email");
        String student_id = rs.getString("student_id");
        String record_id = rs.getString("id");
%>

    <!-- Student Card -->
    <div class="card card-custom student-card" data-roll="<%= uni_roll %>">

        <div class="row">

            <!-- Left: Photo -->
            <div class="col-md-4 text-center">
                <img src="student_image.jsp?name=<%= student_id %>" class="student-img mb-3">
                <h5 class="mt-2"><%= student_name %></h5>
                <p class="text-muted"><%= student_mail %></p>
            </div>

            <!-- Right: Details -->
            <div class="col-md-8">

                <table class="table table-bordered">
                    <tr>
                        <th class="label-title">University Roll No</th>
                        <td><%= uni_roll %></td>
                    </tr>
                    <tr>
                        <th class="label-title">Branch</th>
                        <td><%= branch %></td>
                    </tr>
                    <tr>
                        <th class="label-title">Passed Out Year</th>
                        <td><%= passed_out %></td>
                    </tr>
                    <tr>
                        <th class="label-title">Institution</th>
                        <td><%= institute %></td>
                    </tr>
                    <tr>
                        <th class="label-title">Document Type</th>
                        <td><%= doc_type %></td>
                    </tr>
                </table>

                <!-- Buttons -->
                <a href="view_document?id=<%= record_id %>" target="_blank" class="btn btn-primary btn-lg me-2">🔍 View</a>
                <a href="download_document?id=<%= record_id %>" class="btn btn-success btn-lg">⬇️ Download</a>

            </div>
        </div>
    </div>

<%
    } // END LOOP

    if (count == 0) {
        out.print("<h4 class='text-center text-danger mt-4'>No documents uploaded yet.</h4>");
    }
%>

</div>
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

        

        <!-- Bottom Bar -->
        <div class="text-center pb-3">
            
        </div>
    </div>
</footer>


<script>
document.getElementById("searchRoll").addEventListener("keyup", function () {
    let value = this.value.toLowerCase().trim();
    let cards = document.querySelectorAll(".student-card");
    let found = false;

    cards.forEach(card => {
        let roll = card.getAttribute("data-roll").toLowerCase();

        if (roll.includes(value)) {
            card.style.display = "block";
            found = true;
        } else {
            card.style.display = "none";
        }
    });

    let msgBox = document.getElementById("noResultMsg");

    if (!found && value !== "") {
        if (!msgBox) {
            let msg = document.createElement("h4");
            msg.id = "noResultMsg";
            msg.className = "text-center text-danger mt-4";
            msg.innerText = "No matching roll numbers found!";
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

<%
        rs.close();
        ps.close();
        conn.close();

    } catch (Exception e) {
        out.print("<div class='alert alert-danger'>ERROR : " + e + "</div>");
    }
%>
