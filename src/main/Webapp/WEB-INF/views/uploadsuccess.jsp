=<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <!DOCTYPE html>
 <html>
 <head>
     <title>Form Submitted Successfully</title>
     <style>
         /* Body & Background */
         body {
             font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
             background: linear-gradient(135deg, #667eea, #764ba2);
             display: flex;
             justify-content: center;
             align-items: center;
             min-height: 100vh;
             margin: 0;
             padding: 20px;
             color: #333;
         }

         /* Card Container */
         .card {
             background: white;
             padding: 30px 40px;
             border-radius: 15px;
             box-shadow: 0 15px 35px rgba(0,0,0,0.2);
             max-width: 500px;
             width: 100%;
             text-align: center;
             animation: fadeIn 0.8s ease-in-out;
         }

         h2 {
             color: #667eea;
             margin-bottom: 25px;
             font-size: 28px;
         }

         .user-info {
             text-align: left;
             margin-bottom: 25px;
         }

         .user-info p {
             margin: 10px 0;
             font-size: 16px;
             display: flex;
             justify-content: space-between;
         }

         .user-info p strong {
             color: #764ba2;
         }

         /* Profile Picture Styling */
         .profile-image img {
             width: 150px;
             height: 150px;
             border-radius: 50%;
             border: 3px solid #667eea;
             object-fit: cover;
         }

         /* Button Styling */
         .btn-home {
             display: inline-block;
             margin-top: 25px;
             padding: 10px 25px;
             background: #764ba2;
             color: white;
             text-decoration: none;
             font-weight: bold;
             border-radius: 8px;
             transition: background 0.3s;
         }

         .btn-home:hover {
             background: #5a2d91;
         }

         /* Animation */
         @keyframes fadeIn {
             from { opacity: 0; transform: translateY(-20px); }
             to { opacity: 1; transform: translateY(0); }
         }

         /* Responsive */
         @media(max-width: 600px){
             .card {
                 padding: 20px;
             }

             .user-info p {
                 flex-direction: column;
                 align-items: flex-start;
             }
         }

     </style>
 </head>
 <body>

 <div class="card">
     <h2>Form Submitted Successfully!</h2>

     <div class="user-info">
         <p><strong>Name:</strong> <span>${user.name}</span></p>
         <p><strong>Surname:</strong> <span>${user.surname}</span></p>
         <p><strong>Age:</strong> <span>${user.age}</span></p>
         <p><strong>Gender:</strong> <span>${user.gender}</span></p>
         <p><strong>Phone:</strong> <span>${user.number}</span></p>
         <p><strong>Email:</strong> <span>${user.email}</span></p>
         <p><strong>City:</strong> <span>${user.address.city}</span></p>
         <p><strong>PinCode:</strong> <span>${user.address.pinCode}</span></p>
     </div>

     <!-- Display profile image if it exists -->
     <c:if test="${not empty user.profileImagePath}">
         <p><strong>Profile Picture:</strong></p>
         <div class="profile-image">
             <img src="${pageContext.request.contextPath}${user.profileImagePath}" alt="Profile Picture"/>
         </div>
     </c:if>

     <a href="${pageContext.request.contextPath}/registrationForm" class="btn-home">Back to Form</a>
 </div>

 </body>
 </html>
