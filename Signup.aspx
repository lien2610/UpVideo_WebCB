<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="BTL_LTWeb.Signup" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sign up</title>
      <link rel="stylesheet" href="css/signup.css" />
</head>
<body>
  <div class="box" runat="server">
    <span class="borderLine"></span>
    <form method="post" runat="server">
      <h2>Sign in</h2>
      <div class="inputBox">
        <input type="email" name="" id="email" required="required" runat="server" />
        <span>Email</span>
        <i></i>
      </div>
      <div class="inputBox">
        <input type="text" name="" id="username" onblur="validateUsername()" required="required" runat="server" />
        <span>Username</span>
        <i></i>
      </div>
      <asp:Label ID="lbl_Err1" runat="server" CssClass="error-message" ForeColor="Red" Visible="true"></asp:Label>
      <div class="inputBox">
        <input type="password" name="" id="password" onblur="validate_mk()" required="required" runat="server" />
        <span>Password</span>
        <i></i>
      </div>
      <div id="lbl_Err2" runat="server" class="error-message" style="display:none; color:red;"></div>
      <div class="inputBox">
        <input type="password" name="" id="confirm_pass" onblur="validate_mk()" required="required" runat="server" />
        <span>Comfirm</span>
        <i></i>
      </div>
      <div id="lbl_Err3" runat="server" class="error-message" style="display:none; color:red;"></div>
      <div class="links">
          <a href="Login.aspx">You had an account? Sign in</a>
      </div>
      <div class="btnlogin">
        <asp:Button ID="btnRegister" CssClass="login" runat="server" Text="Login" OnClick="Register" OnClientClick="return validateForm();" />
      </div>
    </form>
  </div>
<script>
    function validateUsername() {
        var user = document.getElementById('username').value;
        err_username = document.getElementById('lbl_Err1');
        if (user.length < 5) {
            err_username.innerHTML ='Tên đăng nhập phải ít nhất 5 ký tự.';
            err_username.style.display = "block";
        }
        else {
            err_username.innerHTML = '';
            err_username.style.display = "none";
        }
    }

    function validate_mk() {
        // Lấy ID động của mật khẩu và mật khẩu nhập lại
        var matkhau = document.getElementById('password');
        var confirmmk = document.getElementById('confirm_pass');

        var errorLabel1 = document.getElementById('lbl_Err2');
        var errorLabel2 = document.getElementById('lbl_Err3');

        var password = matkhau.value;
        var confirmPassword = confirmmk.value;

        // Kiểm tra độ dài mật khẩu
        if (password.length < 8) {
            errorLabel1.innerText = "Mật khẩu phải có ít nhất 8 ký tự.";
            errorLabel1.style.display = "block"; // Hiện lỗi
        } else {
            errorLabel1.innerText = "";
            errorLabel1.style.display = "none"; // Ẩn lỗi
        }

        // Kiểm tra mật khẩu nhập lại
        if (password !== confirmPassword) {
            errorLabel2.innerText = "Mật khẩu nhập lại không khớp.";
            errorLabel2.style.display = "block"; // Hiện lỗi
        } else {
            errorLabel2.innerText = "";
            errorLabel2.style.display = "none"; // Ẩn lỗi
        }
    }
    function validateForm() {
        var isValid = true; // Biến kiểm tra hợp lệ

        // Gọi các hàm xác thực và kiểm tra từng trường

        validateUsername();
        validate_mk();

        // Kiểm tra các thông báo lỗi
        var errorLabels = document.querySelectorAll('.error-message');
        errorLabels.forEach(function (label) {
            if (label.style.display === "block") {
                isValid = false; // Nếu có lỗi, gán isValid là false
            }
        });

        return isValid; // Trả về true hoặc false
    }
</script>
</body>
    
</html>
