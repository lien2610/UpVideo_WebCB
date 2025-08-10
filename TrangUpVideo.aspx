<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TrangUpVideo.aspx.cs" Inherits="BTL_LTWeb.TrangUpVideo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Up Video</title>
    <link
  rel="stylesheet"
  href="https://fonts.googleapis.com/icon?family=Material+Icons"
/>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link rel="stylesheet" type="text/css" href="css/TrangUpVideo.css?v=1.1" /> 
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
                <a href="Trangupvideo.aspx"><i class="fas fa-video fa-fw"></i><span class="text" />Tải lên video</a>
                <a href="TrangCaNhan.aspx"><i class="fas fa-user fa-fw"></i><span class="text" />Trang cá nhân</a>
                <hr />
                <asp:Label ID="message" runat="server" Text="Đăng nhập để đăng video và bình luận!" CssClass="login-message"></asp:Label>
                <asp:LinkButton ID="btn_Login"  runat="server" style="color: white;"  CssClass="login" OnClick="btnLogin">Login</asp:LinkButton>
            </div>

            <div class="main-content">
                <h1>Tải video</h1>
                <hr />
                <asp:Label ID="username" CssClass="username" runat="server"></asp:Label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="title" Placeholder="Title"></asp:TextBox>
                <asp:TextBox ID="txtDescription" runat="server" CssClass="description" Placeholder="Hãy mô tả ngắn gọn nội dung video của bạn!"></asp:TextBox>
                <br />
                <div class="video-thumbnail">
                  <asp:FileUpload ID="fileUploadVideo" OnChange="previewVideo()" runat="server" />
                </div>
                <br />
                <div class="thumbnail">
                    <video id="videoPreview" controls="controls" style="display: none;"></video>
                </div>
                <asp:Button ID="btnUpload" runat="server" CssClass="btn_Up" Text="Đăng" OnClick="UploadVideo" OnClientClick="return validateFile()"  />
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
    function previewVideo() {
        var fileInput = document.getElementById("<%= fileUploadVideo.ClientID %>");
        var video = document.getElementById("videoPreview");

        if (fileInput.files && fileInput.files[0]) {
            var file = fileInput.files[0];//lấy file đầu tiên mà người dùng chọn

            // Kiểm tra xem file có phải video không
            if (file.type.startsWith("video/")) {
                var videoURL = URL.createObjectURL(file);//Tạo URL tạm thời cho video để có thể hiển thị bản xem trước
                video.src = videoURL;//gán URL tạm thời cho thẻ video để phát video
                video.style.display = "block";//Hiển thị video khi file video hợp lệ được chọn
            } else {
                alert("Vui lòng chọn một file video.");
                video.style.display = "none";
                fileInput.value = ""; // Xóa file không hợp lệ
            }
        }
    }

    function validateFile() {
        var fileInput = document.getElementById("<%= fileUploadVideo.ClientID %>");
        var video = document.getElementById("videoPreview");

        var file = fileInput.files[0];

        // Kiểm tra nếu không có file nào được chọn
        if (!file) {
            alert("Vui lòng chọn một file để tải lên.");
            return false;
        }

        // Kiểm tra nếu file không phải là video
        if (!file.type.startsWith("video/")) {
            alert("Chỉ chấp nhận tải lên các file video.");
            fileInput.value = ""; // Xóa file đã chọn
            video.style.display = "none";
            return false;
        }

        // Kiểm tra kích thước file, giới hạn 70MB
        var maxSize = 70 * 1024 * 1024; // 70MB
        if (file.size > maxSize) {
            alert("Kích thước video quá lớn. Vui lòng chọn video dưới 70MB.");
            fileInput.value = ""; // Xóa file đã chọn
            video.style.display = "none";
            return false;
        }

        // Nếu tất cả các kiểm tra đều thành công, cho phép tải lên
        return true;
    }

    
</script>
</body>
</html>
