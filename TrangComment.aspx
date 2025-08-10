<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TrangComment.aspx.cs" Inherits="BTL_LTWeb.TrangComment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link
      rel="stylesheet"
      href="https://fonts.googleapis.com/icon?family=Material+Icons"
    />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link rel="stylesheet" type="text/css" href="css/TrangCmt.css?v=1.1" /> 
    <title>Trang Bình Luận</title>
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
                <asp:LinkButton ID="btnUsername" CssClass="username" runat="server" OnClientClick="toggleDropdown(); return false;">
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
                    <a href="Trangupvideo.aspx"><i class="fas fa-video fa-fw"></i><span class="text" />Tải lên video</a>
                    <a href="TrangCaNhan.aspx"><i class="fas fa-user fa-fw"></i><span class="text" />Trang cá nhân</a>
                    <hr />
                    <asp:Label ID="message" runat="server" Text="Đăng nhập để đăng video và bình luận!" CssClass="login-message"></asp:Label>
                    <asp:LinkButton ID="btn_Login" runat="server" style="color: white;" CssClass="login" OnClick="btnLogin">Login</asp:LinkButton>
                </div>

    <div class="main-container">
        <!-- Thông tin Video -->
        <div class="video-info">
            <h2 class="video-title"><asp:Literal ID="videoTitle" runat="server"></asp:Literal></h2>
            <p class="video-description"><asp:Literal ID="videoDescription" runat="server"></asp:Literal></p>
            <div class="video-container">
                <video id="videoPlayer" runat="server" controls="controls" width="600"></video>
            </div>
        </div>

        <!-- Danh sách bình luận -->
        <div class="comments-section">
            <h3>Bình luận</h3>
            <asp:Repeater ID="commentRepeater" runat="server">
                <ItemTemplate>
                    <div class="comment">
                        <div class="comment-author"><%# Eval("Author") %></div>
                        <div class="comment-text"><%# Eval("Content") %></div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Thêm bình luận mới -->
        <div class="add-comment">
            <h3>Thêm Bình luận của bạn</h3>
            <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" placeholder="Nhập bình luận của bạn..."></asp:TextBox>
            <br />
            <asp:Button ID="btnAddComment" runat="server" Text="Gửi bình luận" OnClick="btnAddComment_Click" />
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
