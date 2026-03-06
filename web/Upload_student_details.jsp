<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    // Check if college is logged in
    Integer college_id=(Integer)session.getAttribute("id");
    String  college_email=(String)session.getAttribute("email");
    String collegeName = (String) session.getAttribute("college_name");
    if (collegeName == null & college_id==null & college_email==null ) {
        response.sendRedirect("college_login.jsp");
        return;
    }
%>
<%
   

    // Attributes set by FetchStudentDetailsServlet when student found
    String found = (String) request.getAttribute("found"); // "true" or null
    String name = (String) request.getAttribute("name");
    String email = (String) request.getAttribute("email");
    String institution = (String) request.getAttribute("institution");
    String branch = (String) request.getAttribute("branch");
    String passedout = (String) request.getAttribute("passedout_yr");
    String uni = (String) request.getAttribute("uni_roll_no");
    Integer id=(Integer)request.getAttribute("id");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Upload Student Document</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
.container2 {
  max-width: 850px;
  margin: 60px auto;
  font-family: "Poppins", sans-serif;
}

.upload-card {
  background: #ffffff;
  transition: all 0.3s ease;
}

.upload-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
}

.form-title {
  font-weight: 700;
  letter-spacing: 0.5px;
  color: #0d6efd;
  position: relative;
}

.form-title::after {
  content: "";
  position: absolute;
  bottom: -8px;
  left: 50%;
  transform: translateX(-50%);
  width: 60px;
  height: 3px;
  border-radius: 2px;
  background: linear-gradient(90deg, #0d6efd, #00c6ff);
}

.input-custom {
  border-radius: 10px;
  border: 1px solid #dee2e6;
  transition: 0.3s;
}

.input-custom:focus {
  border-color: #0d6efd;
  box-shadow: 0 0 5px rgba(13, 110, 253, 0.3);
}

.btn-gradient {
  background: linear-gradient(90deg, #0d6efd, #00b4d8);
  color: #fff;
  border: none;
  border-radius: 8px;
  padding: 10px 18px;
  font-weight: 600;
  transition: 0.3s;
}

.btn-gradient:hover {
  background: linear-gradient(90deg, #007bff, #0096c7);
  box-shadow: 0 5px 15px rgba(13, 110, 253, 0.3);
}

.alert {
  border-radius: 10px;
  background: #e8f3ff;
  border: none;
}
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
<div class="container2">
    <div class="card p-4 shadow">
        <h4 class="mb-3">Upload Student Document</h4>

       
        <!-- STEP 1: Enter roll number -->
        <form action="fetch_student_details" method="post" class="mb-4">
            <div class="row">
                <div class="col-md-8">
                    <label>University Roll Number</label>
                    <input type="text" name="uni_roll_no" class="form-control" placeholder="Enter roll no" required value="<%= (uni!=null?uni:"") %>">
                </div>
                <div class="col-md-4 d-flex align-items-end">
                    <button type="submit" class="btn btn-primary w-100">Fetch Student</button>
                </div>
            </div>
        </form>

        <!-- If found, show read-only student details + upload form -->
        <% if ("true".equals(found)) { %>
            <form action="Upload_student_details" id="adddocument" method="post" enctype="multipart/form-data">
                <input type="hidden" name="uni_roll_no" id="roll_no" value="<%= uni %>">
                <div class="mb-2">
                    <label>Student Name</label>
                    <input type="text" name="student_name" id="student_name" class="form-control" value="<%= name %>" readonly>
                </div>
                <div class="mb-2">
                    <label>Email</label>
                    <input type="text" name="email" id="student_email" class="form-control" value="<%= email %>" readonly>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-2">
                        <label>Institution</label>
                        <input type="text" name="institution" id="institution" class="form-control" value="<%= institution %>" readonly>
                    </div>
                    <div class="col-md-3 mb-2">
                        <label>Branch</label>
                        <input type="text" name="branch" id="branch" class="form-control" value="<%= branch %>" readonly>
                    </div>
                    <div class="col-md-3 mb-2">
                        <label>Passed Out Year</label>
                        <input type="text" name="passedout_yr" class="form-control" value="<%= passedout %>" readonly>
                    </div>
                    <div class="col-md-3 mb-2">
                        
                        <input type="hidden" name="id" class="form-control" value="<%= id %>" readonly>
                    </div>
                    <div class="col-md-3 mb-2">
                        
                    <input type="hidden" name="college_id" class="form-control" value="<%= college_id %>" readonly>
                    </div>
                    <div class="col-md-3 mb-2">
                    <input type="hidden" name="college_email" class="form-control" value="<%= college_email %>" readonly>
                    </div>
                </div>
                    
                     <input type="hidden" id="cid_value" name="cid_value">

                <div class="mb-2">
                    <label>Document Type</label>
                    <select name="doc_type" class="form-select" required>
                        <option value="">-- Select --</option>
                        <option>Degree Certificate</option>
                        <option>Mark Sheet</option>
                        <option>Provisional Certificate</option>
                        <option>Transfer Certificate</option>
                    </select>
                </div>

                <div class="mb-3">
                    <label>Choose Document (PDF/JPG/PNG)</label>
                    <input type="file" name="document" id="Document" class="form-control" accept=".pdf,.jpg,.jpeg,.png" required>
                </div>

                <button type="submit" class="btn btn-primary">Upload & Generate SHA-512</button>
            </form>
        <% } else { %>
            <div class="alert alert-secondary">Enter a roll number and click <b>Fetch Student</b> to auto-fill details.</div>
        <% } %>
    </div>
</div>
            
<br>
<br>

<script>

            // Function to upload a file to IPFS
            async function uploadFileToIPFS(file) {
                const formData = new FormData();
                formData.append("file", file);

                const API_KEY = "9417fa86ad9ebfab6902";
                const SECRET_API_KEY = "c54a303860d86bc792ffb951d98af8d6f8e4484e420588e6e8a0f84a4100c2a0";

                try {
                    const response = await fetch("https://api.pinata.cloud/pinning/pinFileToIPFS", {
                        method: "POST",
                        headers: {
                            "pinata_api_key": API_KEY,
                            "pinata_secret_api_key": SECRET_API_KEY
                        },
                        body: formData
                    });

                    const result = await response.json();
                    return result.IpfsHash; // Return IPFS CID
                } catch (error) {
                    console.error("Error uploading file to IPFS:", error);
                    return null;
                }
            }

// Function to create and upload metadata JSON to IPFS
            async function uploadDetailsToIPFS() {
                const fileInput = document.getElementById('Document');
                if (fileInput.files.length === 0) {
                    alert("Please select a document to upload.");
                    return;
                }

                const file = fileInput.files[0];
                const fileHash = await uploadFileToIPFS(file);
                if (!fileHash) {
                    alert("Failed to upload document to IPFS.");
                    return;
                }

                // Collect form data
                const documentData = {
                    studentName: document.getElementById('student_name').value,
                    studentEmail: document.getElementById('student_email').value,
                   institution: document.getElementById('institution').value,
                    branch: document.getElementById('branch').value,
                    documentCID: fileHash, // Store file CID
                    roll_no: document.getElementById('roll_no').value
                };

                // Convert JSON object to Blob
                const jsonBlob = new Blob([JSON.stringify(documentData)], {type: "application/json"});

                // Upload JSON file to IPFS
                return await uploadFileToIPFS(jsonBlob);
            }

// Function to store document metadata CID on Blockchain
            async function uploadDocumentToBlockchain() {
                const jsonHash = await uploadDetailsToIPFS();
                if (!jsonHash) {
                    alert("Failed to upload metadata to IPFS.");
                    return;
                }
                console.log("JSON Metadata CID:", jsonHash);
                alert("Document details successfully stored on IPFS and Blockchain! CID: " + jsonHash);
                
                document.getElementById("cid_value").value = jsonHash;


            }

// Handle form submission
            document.getElementById('adddocument').onsubmit = async function (event) {
                event.preventDefault(); // Prevent default form submission

                // Add product to the blockchain
                await uploadDocumentToBlockchain();

                // Submit the form data to the server
                this.submit();
            };
        </script>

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
