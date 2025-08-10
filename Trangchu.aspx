<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Trangchu.aspx.cs" Inherits="BTL_LTWeb.Trangchu" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link
      rel="stylesheet"
      href="https://fonts.googleapis.com/icon?family=Material+Icons"
    />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link rel="stylesheet" type="text/css" href="css/Trangchu.css?v=1.1" /> 
    <title>Trang chủ</title>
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
        
        <div class="video-grid">
        <asp:Repeater ID="videoRepeater" runat="server">
            <ItemTemplate>
                <div class="video-card">
                    <div class="channel-info">
                        <div class="channel-details">
                            <h3 class="channel-name"><%# Eval("UserName") %></h3>
                        </div>
                    </div>
                    <h4 class="video-title"><%# Eval("Title") %></h4>
                    <p class="video-description"><%# Eval("Description") %></p>
                    <div class="video-thumbnail">
                        <video src='<%# Eval("UrlVideo") %>' controls="controls"></video>
                    </div>
                    <div class="video-actions">
                            <div class="heart">
                                <asp:LinkButton ID="btnHeart" runat="server" CssClass="action-btn" CommandArgument='<%# Eval("Id") %>' OnClick="btnHeart_Click">
                                       <i class="fas fa-heart"></i>
                                </asp:LinkButton>
                                <span class="like-count"><%# Eval("Like") %></span>  
                            </div>
                            <asp:LinkButton ID="btnComment" CssClass="action-btn" runat="server" PostBackUrl='<%# "TrangComment.aspx?videoId=" + Eval("Id") %>'>
                                <i class="fas fa-comment"></i>
                            </asp:LinkButton>                       
                        <div class="share">
                            <asp:LinkButton ID="btnShare" runat="server" CssClass="action-btn"
                                            CommandArgument='<%# Eval("Id") %>' 
                                            OnClientClick='<%# "copyToClipboard(\"" + Eval("UrlVideo") + "\");" %>'
                                            OnClick="btnShare_Click">
                                <i class="fas fa-share"></i>
                            </asp:LinkButton>
                            <span class="share-count"><%# Eval("Share") %></span> 
                        </div>                       
                    </div>
                </div>
                <hr />
            </ItemTemplate>
        </asp:Repeater>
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

    function copyToClipboard(url) {
        // Tạo một phần tử input tạm thời để chứa URL
        var tempInput = document.createElement("input");
        tempInput.value = url;
        document.body.appendChild(tempInput); //thêm input vào DOM để có thể thực hiện chọn or sao chép
        // Chọn và sao chép nội dung của phần tử input
        tempInput.select();
        tempInput.setSelectionRange(0, 99999); // Cho các thiết bị di động

        document.execCommand("copy");

        // Xóa phần tử tạm thời
        document.body.removeChild(tempInput);

        // Thông báo cho người dùng
        alert("Liên kết đã được sao chép vào bộ nhớ tạm!");
    }
</script>
</body>
</html>
