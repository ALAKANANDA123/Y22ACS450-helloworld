<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Registration Form</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #f2f2f2;
      padding: 20px;
    }
    .container {
      background: #fff;
      padding: 30px;
      max-width: 400px;
      margin: auto;
      border-radius: 8px;
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }
    input[type="text"], input[type="email"], input[type="password"], select {
      width: 100%;
      padding: 10px;
      margin: 8px 0 16px;
      border: 1px solid #ccc;
      border-radius: 4px;
    }
    input[type="submit"] {
      background-color: #4CAF50;
      color: white;
      padding: 12px;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      width: 100%;
    }
    input[type="submit"]:hover {
      background-color: #45a049;
    }
    .error {
      color: red;
      font-size: 0.9em;
    }
  </style>
</head>
<body>

<div class="container">
  <h2>Registration Form</h2>
  <form id="regForm" onsubmit="return validateForm()">
    <label for="name">Full Name</label>
    <input type="text" id="name" name="name" placeholder="Your full name">

    <label for="email">Email</label>
    <input type="email" id="email" name="email" placeholder="Your email">

    <label for="password">Password</label>
    <input type="password" id="password" name="password" placeholder="Choose a password">

    <label for="gender">Gender</label>
    <select id="gender" name="gender">
      <option value="">--Select--</option>
      <option value="male">Male</option>
      <option value="female">Female</option>
      <option value="other">Other</option>
    </select>

    <input type="submit" value="Register">
    <p class="error" id="errorMsg"></p>
  </form>
</div>

<script>
  function validateForm() {
    const name = document.getElementById("name").value.trim();
    const email = document.getElementById("email").value.trim();
    const password = document.getElementById("password").value;
    const gender = document.getElementById("gender").value;
    const errorMsg = document.getElementById("errorMsg");

    if (!name || !email || !password || !gender) {
      errorMsg.textContent = "Please fill in all fields.";
      return false;
    }

    if (password.length < 6) {
      errorMsg.textContent = "Password must be at least 6 characters.";
      return false;
    }

    errorMsg.textContent = "";
    alert("Registration successful!");
    return true;
  }
</script>

</body>
</html>
