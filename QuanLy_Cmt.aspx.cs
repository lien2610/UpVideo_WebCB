using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL_LTWeb
{
    public partial class QuanLy_Cmt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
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
                LoadUserComments();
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

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string searchKeyword = searchInput.Value.Trim();
            if (!string.IsNullOrEmpty(searchKeyword))
            {
                // Chuyển hướng đến Trangchu.aspx với từ khóa tìm kiếm
                Response.Redirect($"Trangchu.aspx?search={Server.UrlEncode(searchKeyword)}");
            }
        }


        private void LoadUserComments()
        {
            List<Comment> CommentList = Application["CommentList"] as List<Comment>;
            gvCmts.DataSource = CommentList;
            gvCmts.DataBind();
        }

        protected void gvCmts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            // Retrieve the list of users
            List<Comment> CommentList = Application["CommentList"] as List<Comment>;
            string IdToDelete = gvCmts.DataKeys[e.RowIndex].Value.ToString();

            // Find and remove the user
            Comment CmtToDelete = CommentList.FirstOrDefault(u => u.CmtId == IdToDelete);
            if (CmtToDelete != null)
            {
                CommentList.Remove(CmtToDelete);
                Application["CommentList"] = CommentList;

                // Save the updated list to a file
                Global.SaveCmtToFile(CommentList);

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Đã xóa bình luận!!');", true);

                // Reload the GridView
                LoadUserComments();
            }
        }
    }
}