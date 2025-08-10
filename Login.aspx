<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="BTL_LTWeb.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <link rel="stylesheet" href="css/login.css" />
</head>
<body>
  <div class="box" runat="server">
    <span class="borderLine"></span>
    <form runat="server" method="post" onsubmit="return validateCaptcha()" >
      <h2>Sign in</h2>
      <div class="inputBox">
        <input type="text" name="" id="username" required="required" runat="server" />
        <span>Username</span>
        <i></i>
      </div>
      <div class="inputBox">
        <input type="password" name="" id="password" required="required" runat="server" />
        <span>Password</span>
        <i></i>
      </div>
      <asp:Label ID="lbl_Err" runat="server" CssClass="error-message" ForeColor="Red" Visible="false"></asp:Label>

    <label for="captchaInput" style="color: white;">Nhập mã xác nhận:</label>
    <asp:TextBox ID="captchaInput" runat="server" MaxLength="6"></asp:TextBox>
    <span id="captchaError" class="error" style="color: red;"></span><br><br>

      <div class="links">
        <a href="Signup.aspx">You don't have an account? Sign up</a>
      </div>
      <div class="btnlogin">
<asp:Button ID="btnLogin" CssClass="login" runat="server" Text="Login" OnClick="Signin"  OnClientClick="return validateCaptcha();" />
      </div>
    </form>
      
  </div>
    <h3 style="color: white;">Danh sách mã xác nhận:</h3>
  <ul id="captchaList">
      <% 
          var accountList = Application["AccountList"] as List<string>;
          if (accountList != null)
          {
              int index = 1;
              foreach (var captcha in accountList)
              { 
      %>
                  <li><%= index++ %>. <%= captcha %></li>
      <% 
              }
          }
      %>
  </ul>
<script>
    function validateCaptcha() {
        const captcha = document.getElementById('<%= captchaInput.ClientID %>').value;
        let digitCount = 0;

        for (let i = 0; i < captcha.length; i++) {
            if (!isNaN(captcha[i]) && captcha[i] !== ' ') {
                digitCount++;
            }
        }

        const captchaError = document.getElementById("captchaError");
        if (digitCount !== 2) {
            captchaError.textContent = "Mã xác nhận phải chứa đúng 2 chữ số.";
            return false;
        }
        captchaError.textContent = "";
        return true;
    }
</script>
</body>
</html>
