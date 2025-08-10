using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL_LTWeb
{
    public partial class TrangUpVideo : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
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
                    btn_Login.Visible = false;
                    message.Visible = false;
                }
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


        protected void UploadVideo(object sender, EventArgs e)
        {
            // Kiểm tra nếu người dùng chưa đăng nhập
            if (Session["UserName"] == null)
            {
                // Hiển thị thông báo yêu cầu đăng nhập
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Vui lòng đăng nhập để tải lên video!');", true);

                // Kết thúc phương thức để ngăn không cho thực hiện các hành động tiếp theo
                return;
            }

            // Lấy danh sách video từ Application
            List<Video> videos = Application["VideoList"] as List<Video>;
            if (videos == null)
            {
                // Khởi tạo danh sách nếu chưa tồn tại
                videos = new List<Video>();
                Application["VideoList"] = videos;
            }

            // Lưu liên kết video
            string UrlVideo = "";
            if (fileUploadVideo.HasFile)
            {
                UrlVideo = "~/video/" + fileUploadVideo.FileName;
                fileUploadVideo.SaveAs(Server.MapPath(UrlVideo));
            }
            // Sinh ID cho video
            string videoID = Path.GetRandomFileName().Replace(".", "").Substring(0, 8);            // Thêm video mới vào danh sách
            Video newvideo = new Video
            {
                Id = videoID,
                UserName = Session["UserName"].ToString(),
                Description = txtDescription.Text,
                Title = txtTitle.Text,
                UrlVideo = UrlVideo,
                Share = 0,
                Like = 0,
            };

            videos.Add(newvideo);
            txtDescription.Text = string.Empty;
            txtTitle.Text = string.Empty;

            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Đã tải lên video thành công!!!');", true);

            Global.SaveVideoToFile(videos);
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
    }
}