<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditVideo.aspx.cs" Inherits="BTL_LTWeb.EditVideo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="stylesheet" type="text/css" href="css/EditVideo.css?v=1.1" /> 
    <title>EditVideo</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="edit-video-container">
            <h2>Chỉnh sửa Video</h2>
            <asp:Label ID="lblTitle" runat="server" Text="Tiêu đề:"></asp:Label>
            <asp:TextBox ID="txtTitle" runat="server"></asp:TextBox>
            <br />
            <asp:Label ID="lblDescription" runat="server" Text="Mô tả:"></asp:Label>
            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine"></asp:TextBox>
            <br />
            <asp:Label ID="lblUrl" runat="server" Text="URL Video:"></asp:Label>
            <asp:TextBox ID="txtUrl" runat="server" TextMode="MultiLine"></asp:TextBox>
            <br />
            <asp:Button ID="btnSave" runat="server" Text="Lưu" OnClick="btnSave_Click" />
            <asp:Button ID="btnCancel" runat="server" Text="Hủy" OnClick="btnCancel_Click" />
        </div>
    </form>
</body>
</html>
