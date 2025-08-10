using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL_LTWeb
{
    public partial class Trangchu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            List<Video> videoList = Application["VideoList"] as List<Video>;

            if (!IsPostBack) // Kiểm tra nếu không phải là postback
            {
                // Kiểm tra trạng thái đăng nhập
                if (Session["UserName"] == null)
                {
                    listUsername.Text = "<a href='Login.aspx' style='text-decoration: none;" +
                        " border: 1px solid #ccc; padding: 10px 20px;" +
                        " font-size: 18px; background: black; " +
                        " color: #f2bdd4; border-radius: 10px;'>Login</a>";
                }
                else
                {
                    // Hiển thị tên đăng nhập nếu có
                    listUsername.Text = Session["UserName"].ToString();
                    btn_Login.Visible = false;
                    message.Visible = false;
                }

                // Kiểm tra xem có từ khóa tìm kiếm không
                string searchKeyword = Request.QueryString["search"];

                // Tải và hiển thị danh sách video theo từ khóa
                LoadVideos(searchKeyword);
            }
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

        protected void LoadVideo()
        {
            List<Video> videoList = Application["VideoList"] as List<Video>;

            if(videoList != null)
            {
                videoRepeater.DataSource= videoList;
                videoRepeater.DataBind();

            }
            else
            {
                // Xử lý khi danh sách sản phẩm không tồn tại
                videoRepeater.DataSource = null; // Đảm bảo không có dữ liệu trống
                videoRepeater.DataBind();
            }


        }

        private void LoadVideos(string searchKeyword)
        {
            List<Video> videoList = Application["VideoList"] as List<Video>;
            if (videoList == null) return;

            List<Video> filteredVideos;
            if (!string.IsNullOrEmpty(searchKeyword))
            {
                // Lọc video theo từ khóa
                filteredVideos = videoList
                    .Where(v => v.Title.ToLower().Contains(searchKeyword.ToLower()))
                    .ToList();
            }
            else
            {
                // Hiển thị tất cả video nếu không có từ khóa
                filteredVideos = videoList;
            }

            DisplayVideos(filteredVideos);
        }

        // Phương thức DisplayVideos - Hiển thị danh sách video

        private void DisplayVideos(List<Video> videos)
        {
            videoRepeater.DataSource = videos;
            videoRepeater.DataBind();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            List<Video> videoList = Application["VideoList"] as List<Video>;

            string keyword = searchInput.Value.Trim().ToLower();

            // Tìm kiếm gần đúng theo Title
            LoadVideos(keyword);
        }

        protected void btnHeart_Click(object sender, EventArgs e)
        {
            // Lấy ID của video từ CommandArgument
            LinkButton btnHeart = (LinkButton)sender;
            string videoId = btnHeart.CommandArgument;

            // Lấy danh sách video từ Application
            List<Video> videoList = Application["VideoList"] as List<Video>;

            // Tìm video theo ID và tăng số lượt thích
            var video = videoList.FirstOrDefault(v => v.Id == videoId);
            if (video != null)
            {
                video.Like += 1;  // Tăng số lượt thích lên 1
            }

            // Lưu danh sách video lại vào Application
            Application["VideoList"] = videoList;
            Global.SaveVideoToFile(videoList);

            // Tải lại danh sách video lên giao diện
            LoadVideo();  // Hàm này cập nhật lại Repeater từ Application
        }


        protected void btnShare_Click(object sender, EventArgs e)
        {
            // Lấy ID của video từ CommandArgument
            LinkButton btnShare = (LinkButton)sender;
            string videoId = btnShare.CommandArgument;

            // Lấy danh sách video từ Application
            List<Video> videoList = Application["VideoList"] as List<Video>;

            // Tìm video theo ID và tăng số lượt thích
            var video = videoList.FirstOrDefault(v => v.Id == videoId);
            if (video != null)
            {
                video.Share += 1;  // Tăng số lượt thích lên 1
            }

            // Lưu danh sách video lại vào Application
            Application["VideoList"] = videoList;
            Global.SaveVideoToFile(videoList);

            // Tải lại danh sách video lên giao diện
            LoadVideo();  // Hàm này cập nhật lại Repeater từ Application
        }

        protected void btnCmt_Click(object sender, EventArgs e)
        {
            Response.Redirect("TrangComment.aspx");
        }

        
    }
}