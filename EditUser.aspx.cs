using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL_LTWeb
{
    public partial class EditUser : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserName"] == null)
                {
                    Response.Redirect("Login.aspx");
                }
                else
                {
                    // Retrieve current user information
                    List<Account> accountList = Application["AccountList"] as List<Account>;
                    string username = Session["UserName"].ToString();
                    var userAccount = accountList.FirstOrDefault(a => a.UserName == username);

                    if (userAccount != null)
                    {
                        txtUsername.Text = userAccount.UserName;
                        txtEmail.Text = userAccount.Email;
                    }
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            List<Account> accountList = Application["AccountList"] as List<Account>;
            string username = Session["UserName"].ToString();
            var userAccount = accountList.FirstOrDefault(a => a.UserName == username);

            if (userAccount != null)
            {
                // Kiểm tra mật khẩu cũ
                if (userAccount.Password != txtOldPassword.Text)
                {
                    lblMessage.Text = "Mật khẩu cũ không đúng.";
                    lblMessage.CssClass = "message error";
                    return;
                }

                // Kiểm tra độ dài mật khẩu mới
                if (!string.IsNullOrWhiteSpace(txtPassword.Text) && txtPassword.Text.Length < 8)
                {
                    lblMessage.Text = "Mật khẩu mới cần trên 8 ký tự.";
                    lblMessage.CssClass = "message error";
                    return;
                }

                // Cập nhật thông tin người dùng
                userAccount.Email = txtEmail.Text;

                if (!string.IsNullOrWhiteSpace(txtPassword.Text))
                {
                    userAccount.Password = txtPassword.Text; // Consider hashing in a real application
                }

                // Lưu thông tin tài khoản đã cập nhật
                Global.SaveAccountToFile(accountList);

                // Đăng xuất người dùng và chuyển hướng đến trang đăng nhập
                Session.Clear();
                Session.Abandon();
                Response.Redirect("Login.aspx");
            }
            else
            {
                lblMessage.Text = "Không tìm thấy thông tin người dùng.";
                lblMessage.CssClass = "message error";
            }
        }
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("TrangCaNhan.aspx");
        }
    }
}