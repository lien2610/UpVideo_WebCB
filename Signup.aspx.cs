using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL_LTWeb
{
    public partial class Signup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void Register(object sender, EventArgs e)
        {
            string user = Request.Form.Get("username");
            string email = Request.Form.Get("email");
            string password = Request.Form.Get("password");
            string confirmMk = Request.Form.Get("confirm_pass");

            // Kiểm tra xem tài khoản đã tồn tại hay chưa
            if (Global.AccountList.Any(account => account.Email == email))
            {
                lbl_Err1.Text = "Email này đã được sử dụng để đăng ký.";
                lbl_Err1.Visible = true;
            }
            else
            {
                var newAccount = new Account
                {
                    UserName = user,
                    Email = email,
                    Password = password
                };

                // Thêm tài khoản mới vào danh sách
                Global.AccountList.Add(newAccount);


                // Lưu tài khoản vào file
                Global.SaveAccountToFile(Global.AccountList);

                // Hiển thị thông báo đăng ký thành công
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Đăng ký thành công!');" +
                    " setTimeout(function() { window.location = 'Login.aspx'; }, 1000);", true);
            }
        }

    }
}