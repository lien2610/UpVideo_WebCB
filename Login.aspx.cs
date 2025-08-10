using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL_LTWeb
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Global.AccountList == null || !Global.AccountList.Any())
                {
                    lbl_Err.Text = "Danh sách tài khoản không có dữ liệu.";
                    lbl_Err.Visible = true;
                }
            }
        }
        protected void Signin(object sender, EventArgs e)
        {
            string user = Request.Form.Get("username");
            string mk = Request.Form.Get("password");

            // Kiểm tra thông tin từ danh sách tài khoản toàn cục (Global.Accounts)
            var account = Global.AccountList.FirstOrDefault(a => a.UserName == user && a.Password == mk);

            if (account != null)
            {
                // Đăng nhập thành công
                Session["Username"] = account.UserName; // Lưu tên người dùng vào Session
                Response.Redirect("Trangchu.aspx");
            }
            else
            {
                // Thông báo lỗi
                lbl_Err.Text = "Tên đăng nhập hoặc mật khẩu không đúng!";
                lbl_Err.Visible = true;
            }

            string captcha = captchaInput.Text.Trim();

            // Kiểm tra xem mã xác nhận có chứa đúng 3 chữ cái viết hoa không
            int uppercaseCount = 0;
            foreach (char c in captcha)
            {
                if (char.IsUpper(c))
                {
                    uppercaseCount++;
                }
            }

            if (uppercaseCount == 3)
            {
                // Lấy danh sách từ Application và thêm mã xác nhận
                var accountList = Application["Accountlist"] as List<string>;
                if (accountList != null && !string.IsNullOrEmpty(captcha))
                {
                    accountList.Add(captcha);
                }
            }
            else
            {
                
            }

            // Đặt lại TextBox sau khi kiểm tra
            captchaInput.Text = "";
        }

        protected void SubmitCaptcha(object sender, EventArgs e)
        {
            string captcha = captchaInput.Text.Trim();

            // Thêm mã xác nhận vào danh sách accountlist
            var accountList = Application["accountlist"] as List<string>;
            if (accountList != null && !string.IsNullOrEmpty(captcha))
            {
                accountList.Add(captcha);
            }

            // Đặt lại TextBox
            captchaInput.Text = "";
        }
    }
}