<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TrangCaNhan.aspx.cs" Inherits="BTL_LTWeb.TrangCaNhan" EnableEventValidation="false" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link
      rel="stylesheet"
      href="https://fonts.googleapis.com/icon?family=Material+Icons"
    />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link rel="stylesheet" type="text/css" href="css/TrangCaNhan.css?v=1.1" /> 
    <title>Trang cá nhân</title>
    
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

                <div class="profile-container">
                    <!-- Thông tin người dùng -->
                    <div class="profile-info">
                        <h2>Thông tin cá nhân</h2>
                        <asp:Label ID="username" CssClass="username" runat="server"></asp:Label>
                        <asp:Label ID="mail" CssClass="mail" runat="server"></asp:Label>
                        <h2><a href="EditUser.aspx" class="edit-link">Sửa</a></h2>
                    </div>
                    <h2>Danh sách Video đã tải lên</h2>
                    <!-- Danh sách các video đã tải lên -->
                    <div class="uploaded-videos">
                        <asp:Repeater ID="videoRepeater" runat="server">
                            <ItemTemplate>
                                <div class="video-item">
                                    <div class="video-thumbnail">
                                        <video src='<%# Eval("UrlVideo") %>' controls="controls" alt="Video Thumbnail" />
                                    </div>
                                    <div class="video-info">
                                        <h3><%# Eval("Title") %></h3>
                                        <p><%# Eval("Description") %></p>
                                        <asp:Button ID="btnEditVideo" runat="server" Text="Sửa" OnClick="EditVideo_Click" CommandArgument='<%# Eval("Id") %>' />
                                        <asp:Button ID="btnDelete" runat="server" Text="Xóa" OnClick="DeleteVideo_Click" CommandArgument='<%# Eval("Id") %>' CssClass="btn-delete" 
                                            OnClientClick="return confirm('Bạn có chắc chắn muốn xóa video này không?');"/>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                     <p><a href="#" style="font-style: italic">Về đầu trang</a></p>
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
