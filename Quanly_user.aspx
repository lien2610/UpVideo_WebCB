<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Quanly_user.aspx.cs" Inherits="BTL_LTWeb.Quanly_user" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link
      rel="stylesheet"
      href="https://fonts.googleapis.com/icon?family=Material+Icons"
    />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link rel="stylesheet" type="text/css" href="css/TrangQuanLy_user.css?v=1.1" /> 
    <title>Trang quản lý</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="welcome">𝓚𝓱𝓪́𝓶 𝓹𝓱𝓪́ 𝓿𝓲𝓭𝓮𝓸 𝓷𝓰𝓪̆́𝓷, 𝓬𝓱𝓲𝓪 𝓼𝓮̉ 𝓶𝓸̣𝓲 𝓴𝓱𝓸𝓪̉𝓷𝓱 𝓴𝓱𝓪̆́𝓬</div>
        <header>
            <div>
            <div class="logo">Videomotion</div>
            </div>
            <div class="search-box">
            <input type="text" id="searchInput" runat="server" placeholder="Search Here What You Need..." />
            <button id="searchBtn" runat="server" onserverclick="btnSearch_Click"><i class="material-icons">search</i></button>
            </div>

            <div>
                <asp:LinkButton ID="btnUsername" CssClass="name" runat="server" OnClientClick="toggleDropdown(); return false;">
                    <asp:Literal ID="listUsername" runat="server"></asp:Literal>
                </asp:LinkButton>
                <asp:Panel ID="pnlDropdown" runat="server" CssClass="dropdown" style="display:none;">
                    <asp:LinkButton ID="btnAdmin" runat="server" OnClick="Admin_Click">Quản trị viên</asp:LinkButton>
                    <asp:LinkButton ID="btnLogout" runat="server" OnClick="btnLogout_Click">Đăng Xuất</asp:LinkButton>
                </asp:Panel>
            </div>
        </header>
        <hr />
        <main>
            <div class="container">
                <div class="Sidebar">
                    <a href="Trangchu.aspx"><i class="fas fa-home fa-fw"></i><span class="text" />Trang chủ</a>
                    <a href="TrangUpVideo.aspx"><i class="fas fa-video fa-fw"></i><span class="text" />Tải lên video</a>
                    <a href="TrangCaNhan.aspx"><i class="fas fa-user fa-fw"></i><span class="text" />Trang cá nhân</a>
                    <hr />
                    <asp:Label ID="message" runat="server" Text="Đăng nhập để đăng video và bình luận!" CssClass="login-message"></asp:Label>
                    <asp:LinkButton ID="btn_Login" runat="server" style="color: white;" CssClass="login" OnClick="btnLogin">Login</asp:LinkButton>
                </div>

                <div class="main-content">
                    <h1>Tài khoản người dùng</h1>
                    <div class="menu">
                        <a href="Quanly_user.aspx">Quản lý tài khoản</a>
                        <a href="QuanLy_Video.aspx">Quản lý video</a>
                        <a href="Quanly_Cmt.aspx">Quản lý bình luận</a>
                    </div>
                    <div class="form-container">
                        <label for="txtUsername">Username:</label>
                        <asp:TextBox ID="txtUsername" CssClass="text" runat="server"></asp:TextBox><br />

                        <label for="txtEmail">Email:</label>
                        <asp:TextBox ID="txtEmail" CssClass="text" runat="server"></asp:TextBox><br />

                        <label for="txtPassword">Mật khẩu:</label>
                        <asp:TextBox ID="txtPassword" CssClass="text" runat="server"></asp:TextBox><br />

                        <label for="txtcheckmk">Nhập lại mật khẩu:</label>
                        <asp:TextBox ID="txtcheckmk" CssClass="text" runat="server"></asp:TextBox><br />

                       

                        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" />
    
                        <div>
                             <asp:Button ID="btnAddUser" runat="server" Text="Thêm" OnClick="btnAddUser_Click" />
                        </div>

                         <h3>Tài khoản hiện có</h3>
                         <div>
                             <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false" OnRowDeleting="gvUsers_RowDeleting" DataKeyNames="Email">
                                <Columns>
                                    <asp:BoundField DataField="Username" HeaderText="Tên người dùng" />
                                    <asp:BoundField DataField="Email" HeaderText="Email" />
                                    <asp:BoundField DataField="Password" HeaderText="Mật khẩu" />
                                    <asp:TemplateField HeaderText="Xóa">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" Text="Xóa"
                                                OnClientClick="return confirm('Bạn có chắc chắn muốn xóa tài khoản này không?');" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                         </div>
                    </div>
                </div>

            </div>
        </main>

        
     </form>
<script>
    function toggleDropdown() {
        var dropdown = document.getElementById('<%= pnlDropdown.ClientID %>');
        if (dropdown.style.display === 'none' || dropdown.style.display === '') {
            dropdown.style.display = 'block'; // Hiển thị menu thả xuống
        } else {
            dropdown.style.display = 'none'; // Đóng menu thả xuống
        }
    }

    // Đóng menu khi người dùng nhấp ra ngoài
    document.onclick = function (e) {
        var dropdown = document.getElementById('<%= pnlDropdown.ClientID %>'); 
        var btn = document.getElementById('<%= btnUsername.ClientID %>');
        if (!dropdown.contains(e.target) && !btn.contains(e.target)) {
            dropdown.style.display = 'none'; // Đóng menu nếu nhấp ra ngoài
        }
    };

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
</script>
</body>
</html>
