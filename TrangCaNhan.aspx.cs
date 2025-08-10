using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL_LTWeb
{
    public partial class TrangCaNhan : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            List<Account> AccountList = Application["AccountList"] as List<Account>;

            if (!IsPostBack) // Kiểm tra nếu không phải là postback
            {
                // Kiểm tra trạng thái đăng nhập
                if (Session["UserName"] == null)
                {

                    listUsername.Text = "<a href='Login.aspx' style='text-decoration: none;" +
                        "                                     border: 1px solid #ccc; padding: 10px 20px;" +
                        "                                     text-size: 18px; background: black; " +
                        "                                     color: #f2bdd4; border-radius: 10px;'>Login</a>";
                }
                else
                {
                    // Hiển thị tên đăng nhập nếu có
                    listUsername.Text = Session["UserName"].ToString();
                    username.Text = Session["UserName"].ToString();
                    string userName = Session["UserName"].ToString();

                    var userAccount = AccountList.FirstOrDefault(account => account.UserName == userName);

                    if (userAccount != null)
                    {
                        mail.Text = userAccount.Email; // Hiển thị email của người dùng
                    }
                    else
                    {
                        mail.Text = "Email not found.";
                    }
                    btn_Login.Visible = false;
                    message.Visible = false;
                }
            }
            LoadVideo();

        }

        protected void btnUsername_Click(object sender, EventArgs e)
        {
            // Không làm gì, chỉ dùng để kích hoạt menu thả xuống
        }
        protected void btnLogin(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Abandon(); // Xóa toàn bộ Session
            Response.Redirect("Login.aspx"); // Chuyển hướng về trang đăng nhập
        }
        protected void CheckAdmin(string username)
        {
            // Kiểm tra xem người dùng có phải là admin không
            if (username.Equals("admin", StringComparison.OrdinalIgnoreCase))
            {
                // Nếu là admin, điều hướng đến trang quản lý
                Response.Redirect("Quanly_user.aspx");
            }
            else
            {
                // Nếu không phải admin, sử dụng JavaScript để hiển thị thông báo
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Bạn không phải admin!!');", true);
            }
        }
        protected void Admin_Click(object sender, EventArgs e)
        {

            string username = listUsername.Text; // Lấy tên người dùng hiện tại
            CheckAdmin(username); // Gọi hàm kiểm tra admin

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string searchKeyword = searchInput.Value.Trim();
            if (!string.IsNullOrEmpty(searchKeyword))
            {
                // Chuyển hướng đến Trangchu.aspx với từ khóa tìm kiếm
                Response.Redirect($"Trangchu.aspx?search={Server.UrlEncode(searchKeyword)}");
            }
        }

        protected void LoadVideo()
        {
            // Lấy danh sách video từ Application
            List<Video> videoList = Application["VideoList"] as List<Video>;

            // Kiểm tra nếu UserName tồn tại trong Session
            if (Session["UserName"] != null)
            {
                string currentUserName = Session["UserName"].ToString();

                // Kiểm tra nếu danh sách video không rỗng và lọc video theo UserName
                if (videoList != null)
                {
                    // Lọc các video của người dùng hiện tại
                    var userVideos = videoList.Where(video => video.UserName == currentUserName).ToList();

                    // Gán danh sách video của người dùng vào Repeater
                    videoRepeater.DataSource = userVideos;
                    videoRepeater.DataBind();
                }
                else
                {
                    // Xử lý khi danh sách video không tồn tại
                    videoRepeater.DataSource = null;
                    videoRepeater.DataBind();
                }
            }
            else
            {
                // Xử lý khi người dùng chưa đăng nhập
                videoRepeater.DataSource = null;
                videoRepeater.DataBind();
            }
        }
        protected void EditUser_Click(object sender, EventArgs e)
        {
            // Lấy nút được nhấn
            Button btnEditUser = (Button)sender;

            // Lấy ID video từ CommandArgument của nút
            string email = btnEditUser.CommandArgument;

            // Chuyển hướng đến trang EditVideo.aspx và truyền ID video qua query string
            Response.Redirect($"EditVideo.aspx?id={email}");
        }

        protected void EditVideo_Click(object sender, EventArgs e)
        {
            // Lấy nút được nhấn
            Button btnEditVideo = (Button)sender;

            // Lấy ID video từ CommandArgument của nút
            string videoId = btnEditVideo.CommandArgument;

            // Chuyển hướng đến trang EditVideo.aspx và truyền ID video qua query string
            Response.Redirect($"EditVideo.aspx?id={videoId}");
        }

        protected void DeleteVideo_Click(object sender, EventArgs e)
        {
            Button btnDelete = (Button)sender;
            string videoId = btnDelete.CommandArgument;

            // Lấy danh sách video từ Application
            List<Video> videoList = Application["VideoList"] as List<Video>;

            if (videoList != null)
            {
                // Tìm và xóa video theo videoId
                Video videoToDelete = videoList.FirstOrDefault(v => v.Id.ToString() == videoId);

                if (videoToDelete != null)
                {
                    videoList.Remove(videoToDelete);

                    // Cập nhật Application với danh sách video đã được xóa
                    Application["VideoList"] = videoList;

                    Global.SaveVideoToFile(videoList);

                    // Tải lại danh sách video để hiển thị thay đổi
                    LoadVideo();
                }
            }
        }
    }
}