<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduVerify | Academic Document Verification Platform</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <link rel="stylesheet" href="assets/css/style.css">

    <style>
        .student{
            display:flex;
            justify-content:center;
            
            
        }
        
        
        .container2 {
            width: 620px;
            background: white;
            margin-top: 60px;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            align-items:center;
            
        }
        h2 {
            color: #0d47a1;
            text-align: center;
            margin-bottom: 20px;
        }
        .btn-custom {
            background-color: #0d47a1;
            color: white;
            width: 100%;
            border-radius: 25px;
        }
        .btn-custom:hover {
            background-color: #1565c0;
        }
        .form-label {
            color: #0d47a1;
            font-weight: 500;
        }
    </style>
     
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
            <a class="nav-link <%= request.getRequestURI().contains("index") ? "active" : "" %>" href="index.jsp">
                <i class="bi bi-house-door"></i> Home
            </a>
        </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle <%= request.getRequestURI().contains("student_") ? "active" : "" %>"
                            href="#" id="studentDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            Student
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("student_register") ? "active" : "" %>" href="student_register.jsp">
                                <i class="bi bi-person-plus"></i> Register</a></li>
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("student_login") ? "active" : "" %>" href="student_login.jsp">
                                <i class="bi bi-box-arrow-in-right"></i> Login</a></li>
                        </ul>
                    </li>

                    <!-- College Dropdown -->
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle <%= request.getRequestURI().contains("College_") ? "active" : "" %>"
                            href="#" id="collegeDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            College
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("College_register") ? "active" : "" %>" href="College_register.jsp">
                                <i class="bi bi-building-add"></i> Register</a></li>
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("College_login") ? "active" : "" %>" href="College_login.jsp">
                                <i class="bi bi-box-arrow-in-right"></i> Login</a></li>
                        </ul>
                    </li>

                    <!-- Company Dropdown -->
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle <%= request.getRequestURI().contains("Company_") ? "active" : "" %>"
                            href="#" id="companyDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            Company
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("Company_register") ? "active" : "" %>" href="Company_register.jsp">
                                <i class="bi bi-briefcase-fill"></i> Register</a></li>
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("Company_Login") ? "active" : "" %>" href="Company_Login.jsp">
                                <i class="bi bi-box-arrow-in-right"></i> Login</a></li>
                        </ul>
                    </li>

                    <!-- Logout -->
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

    <!-- Features Section -->
   <div class="student">
    <div class="container2">
        
        <h2>Student Registration</h2>
       <form action="student_register" method="post" enctype="multipart/form-data">

            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" class="form-control" name="name" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" class="form-control" name="email" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Username</label>
                <input type="text" class="form-control" name="username" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" class="form-control" name="password" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Date of Birth</label>
                <input type="date" class="form-control" name="dob" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Institution</label>
                <input type="text" class="form-control" name="institution" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Branch</label>
                <input type="text" class="form-control" name="branch" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Passed Out</label>
                <input type="text" class="form-control" name="passed_out" required>
            </div>
            <div class="mb-3">
                <label class="form-label">University Number</label>
                <input type="text" class="form-control" name="uni_num" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Mobile Number</label>
                <input type="text" class="form-control" name="Mobile_num" required>
            </div>
            <div class="mb-3">
           <label for="uploadimg">Profile Image</label>
    <input type="file" class="form-control" id="profile_image" name="profile_image"><br>
     <div class="form-text text-muted">Upload your recent passport-size photo (JPG, PNG only)</div>
     </div>
               <!-- ✅ Profile Image Upload -->
        

            <button type="submit" class="btn btn-custom">Register</button>

            <div class="text-center mt-3">
                <p>Already have an account? <a href="student_login.jsp">Login here</a></p>
            </div>
  
        </form>
    </div>
         </div>
    <br>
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

        

        <!-- Bottom Bar -->
        <div class="text-center pb-3">
            
        </div>
    </div>
</footer>


    <!-- JS --> 
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
