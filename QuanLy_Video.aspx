<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QuanLy_Video.aspx.cs" Inherits="BTL_LTWeb.QuanLy_Video" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link
      rel="stylesheet"
      href="https://fonts.googleapis.com/icon?family=Material+Icons"
    />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
        <link rel="stylesheet" type="text/css" href="css/TrangQuanLy_user.css?v=1.1" /> 
    <style>
        @media(max-width:768px){

        }
    </style>
    <title>Quản lý Video</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="welcome">𝓚𝓱𝓪́𝓶 𝓹𝓱𝓪́ 𝓿𝓲𝓭𝓮𝓸 𝓷𝓰𝓪̆́𝓷, 𝓬𝓱𝓲𝓪 𝓼𝓮̉ 𝓶𝓸̣𝓲 𝓴𝓱𝓸𝓪̉𝓷𝓱 𝓴𝓱𝓪̆́𝓬</div>
        <header>
            <div>
            <div class="logo">Videomotion</div>
            </div>
            <div class="search-box">
            <input type="text" id="searchInput" runat="server" placeholder="Search Here What You Need..." style="display: flex; align-content: center; justify-content: center;" />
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
                    <h1>Video</h1>
                    <div class="menu">
                        <a href="Quanly_user.aspx">Quản lý tài khoản</a>
                        <a href="QuanLy_Video.aspx">Quản lý video</a>
                        <a href="Quanly_Cmt.aspx">Quản lý bình luận</a>
                    </div>
                    <div class="form-container">
                         <h3>Video hiện có</h3>
                         <asp:GridView ID="gvVideos" runat="server" AutoGenerateColumns="false" OnRowDeleting="gvVideos_RowDeleting" DataKeyNames="Id">
                             <Columns>
                                 <asp:BoundField DataField="Id" HeaderText="Id" />
                                 <asp:BoundField DataField="UserName" HeaderText="Username" />
                                 <asp:BoundField DataField="Title" HeaderText="Title" />
                                 <asp:BoundField DataField="Description" HeaderText="Description" />
                                 <asp:BoundField DataField="UrlVideo" HeaderText="UrlVideo" />
                                 <asp:BoundField DataField="Share" HeaderText="Share_count" />
                                 <asp:BoundField DataField="Like" HeaderText="Like_count" />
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
</script>
</body>
</html>
