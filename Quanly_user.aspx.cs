using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL_LTWeb
{
    public partial class Quanly_user : System.Web.UI.Page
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
                LoadUsers();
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

        private void LoadUsers()
        {
            List<Account> AccountList = Application["AccountList"] as List<Account>;
            gvUsers.DataSource = AccountList;
            gvUsers.DataBind();
        }

        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            List<Account> AccountList = Application["AccountList"] as List<Account>;

            // Kiểm tra xem email đã tồn tại hay chưa
            var newEmail = txtEmail.Text;
            if (AccountList.Any(p => p.Email == newEmail))
            {
                // Hiển thị thông báo lỗi
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Email này đã được sử dụng.');", true);
                return; // Không thực hiện thêm sản phẩm
            }

            // Thêm người dùng mới
            Account newUser = new Account
            {
                UserName = txtUsername.Text,
                Email = newEmail,
                Password = txtPassword.Text
            };

            AccountList.Add(newUser);
            Application["Accounts"] = AccountList;
            txtUsername.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtPassword.Text = string.Empty;
            txtcheckmk.Text = string.Empty;
            txtUsername.Focus();
            // Tải lại bảng
            LoadUsers();
            // Lưu tài khoản vào tệp
            Global.SaveAccountToFile(AccountList);
        }

        
        protected void gvUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            // Retrieve the list of users
            List<Account> AccountList = Application["AccountList"] as List<Account>;
            string emailToDelete = gvUsers.DataKeys[e.RowIndex].Value.ToString();

            // Find and remove the user
            Account userToDelete = AccountList.FirstOrDefault(u => u.Email == emailToDelete);
            if (userToDelete != null)
            {
                AccountList.Remove(userToDelete);
                Application["AccountList"] = AccountList;

                // Save the updated list to a file
                Global.SaveAccountToFile(AccountList);

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Đã xóa tài khoản người dùng!!');", true);

                

                // Reload the GridView
                LoadUsers();
            }
        }



    }

}
