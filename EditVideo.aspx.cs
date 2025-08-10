using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BTL_LTWeb
{
    public partial class EditVideo : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Lấy video ID từ query string
                string videoId = Request.QueryString["Id"];

                // Kiểm tra nếu videoId không rỗng và hợp lệ
                if (!string.IsNullOrEmpty(videoId))
                {
                    LoadVideoDetails(videoId);
                }
                else
                {
                    // Xử lý khi không tìm thấy videoId
                    Response.Write("<script>alert('Video không hợp lệ.');</script>");
                    Response.Redirect("TrangCaNhan.aspx"); // Chuyển hướng về trang cá nhân nếu không hợp lệ
                }
            }
        }

        private void LoadVideoDetails(string videoId)
        {
            // Lấy thông tin video từ biến toàn cục
            var video = Global.VideoList.FirstOrDefault(v => v.Id == videoId);
            if (video != null)
            {
                // Nếu tìm thấy video, cập nhật thông tin vào các trường nhập liệu
                txtTitle.Text = video.Title;
                txtDescription.Text = video.Description;
                txtUrl.Text = video.UrlVideo;
            }
            else
            {
                // Xử lý khi không tìm thấy video
                Response.Write("<script>alert('Không tìm thấy video.');</script>");
                Response.Redirect("TrangCaNhan.aspx");
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Lưu thông tin video đã chỉnh sửa
            string videoId = Request.QueryString["Id"];
            UpdateVideo(videoId, txtTitle.Text, txtDescription.Text, txtUrl.Text);

            // Chuyển hướng về trang cá nhân hoặc danh sách video
            Response.Redirect("TrangCaNhan.aspx");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            // Quay lại trang cá nhân mà không lưu thay đổi
            Response.Redirect("TrangCaNhan.aspx");
        }

        private void UpdateVideo(string videoId, string title, string description, string url)
        {
            List<Video> VideoList = Application["VideoList"] as List<Video>;

            // Tìm video trong danh sách và cập nhật thông tin
            Video video = VideoList.FirstOrDefault(u => u.Id == videoId);

            if (video != null)
            {
                video.Title = title;
                video.Description = description;
                video.UrlVideo = url;

                Application["VideoList"]= VideoList;
                Global.SaveVideoToFile(VideoList);
            }
            else
            {
                // Xử lý khi không tìm thấy video khi cập nhật
                Response.Write("<script>alert('Không tìm thấy video để cập nhật.');</script>");
            }
        }
    }
}