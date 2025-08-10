using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL_LTWeb
{
    public partial class TrangComment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string videoId = Request.QueryString["videoId"];
                if (!string.IsNullOrEmpty(videoId))
                {
                    LoadVideoInfo(videoId);   // Tải thông tin video
                    LoadComments(videoId);    // Tải danh sách bình luận
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Không tìm thấy video!!!');", true);
                }
            }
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
                Response.Redirect("Quanly.aspx");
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

        private void LoadVideoInfo(string videoId)
        {
            List<Video> videoList = Application["VideoList"] as List<Video>;
            var video = videoList?.FirstOrDefault(v => v.Id == videoId);
            if (video != null)
            {
                videoTitle.Text = video.Title;
                videoDescription.Text = video.Description;
                // Gán giá trị cho video
                if (!string.IsNullOrEmpty(video.UrlVideo))
                {
                    videoPlayer.Attributes["src"] = video.UrlVideo; // Gán URL video vào thuộc tính src
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Không tìm thấy đường dẫn video.');", true);
                }
            }
        }

        private void LoadComments(string videoId)
        {
            List<Comment> commentList = Application["CommentList"] as List<Comment>;
            var videoComments = commentList?.Where(c => c.videoId == videoId).ToList();
            commentRepeater.DataSource = videoComments;
            commentRepeater.DataBind();
        }

        protected void btnAddComment_Click(object sender, EventArgs e)
        {
            // Kiểm tra xem người dùng đã đăng nhập chưa
            if (Session["UserName"] == null)
            {
                // Thông báo yêu cầu đăng nhập nếu chưa đăng nhập
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Bạn cần đăng nhập để đăng bình luận.');", true);
                txtComment.Text = string.Empty;
                return;
            }

            // Lấy videoId từ QueryString
            string videoId = Request.QueryString["videoId"];

            // Kiểm tra videoId và nội dung bình luận
            if (!string.IsNullOrEmpty(videoId) && !string.IsNullOrEmpty(txtComment.Text))
            {
                // Lấy danh sách bình luận từ Application hoặc khởi tạo danh sách mới
                List<Comment> commentList = Application["CommentList"] as List<Comment> ?? new List<Comment>();

                // Tạo bình luận mới
                string CmtId = Path.GetRandomFileName().Replace(".", "").Substring(0, 8);            // Thêm video mới vào danh sách
                Comment newComment = new Comment
                {
                    CmtId = CmtId,
                    videoId = videoId,
                    Author = Session["UserName"].ToString(),
                    Content = txtComment.Text,
                    Date = DateTime.Now
                };
                // Thêm bình luận mới vào danh sách
                commentList.Add(newComment);
                Application["CommentList"] = commentList;
                // Lưu danh sách bình luận vào file
                Global.SaveCmtToFile(commentList);
                // Xóa nội dung ô nhập liệu và tải lại danh sách bình luận
                txtComment.Text = string.Empty;
                LoadComments(videoId);
            }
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