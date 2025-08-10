<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditUser.aspx.cs" Inherits="BTL_LTWeb.EditUser" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="stylesheet" type="text/css" href="css/EditUser.css" />
    <title>Form sửa thông tin cá nhân</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Chỉnh sửa thông tin cá nhân</h2>
            <label for="txtUsername">Tên người dùng:</label>
            <asp:TextBox ID="txtUsername" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>

            <label for="txtEmail">Email:</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>

            <label for="txtOldPassword">Mật khẩu cũ:</label>
            <asp:TextBox ID="txtOldPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>

            <label for="txtPassword">Mật khẩu mới:</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>

            <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>
            <asp:Button ID="btnSave" runat="server" Text="Lưu thay đổi" OnClick="btnSave_Click" CssClass="btn-save" />
            <asp:Button ID="btnCancel" runat="server" Text="Hủy bỏ" OnClick="btnCancel_Click" CssClass="btn-cancel" />
        </div>
    </form>
</body>
</html>
