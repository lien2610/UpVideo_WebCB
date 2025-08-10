using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Optimization;
using System.Web.Routing;
using System.Web.Security;
using System.Web.SessionState;

namespace BTL_LTWeb
{
    public class Global : HttpApplication
    {
        public static List<Video> VideoList = new List<Video>();
        public static List<Account> AccountList = new List<Account>();
        public static List<Comment> CommentList = new List<Comment>();

        void Application_Start(object sender, EventArgs e)
        {
            // Code that runs on application startup
            LoadAccounts();
            LoadVideos();
            LoadComments();
            
        }
        private void LoadAccounts()
        {
            string filePath = HttpContext.Current.Server.MapPath("~/App_Data/accounts.txt");

            // Kiểm tra xem file có tồn tại không
            if (File.Exists(filePath))
            {
                using (StreamReader reader = new StreamReader(filePath))
                {
                    string line;
                    while ((line = reader.ReadLine()) != null)
                    {
                        var parts = line.Split(',');
                        if (parts.Length == 3) // Đảm bảo có 3 phần
                        {
                            AccountList.Add(new Account
                            {
                                UserName = parts[0],
                                Email = parts[1],
                                Password = parts[2] // Cân nhắc mã hóa mật khẩu
                            });
                        }
                    }
                }
            }
            else
            {
                // Nếu file không tồn tại, khởi tạo một tài khoản mặc định
                AccountList.Add(new Account { UserName = "admin", Email = "admin@gmail.com", Password = "password" });
            }

            // Lưu trữ tài khoản trong trạng thái Application
            Application["AccountList"] = AccountList;
        }

        private void LoadVideos()
        {
            string filePath = HttpContext.Current.Server.MapPath("~/App_Data/videos.txt");

            // Khởi tạo danh sách video
            VideoList = new List<Video>();

            // Kiểm tra xem file video có tồn tại không
            if (File.Exists(filePath))
            {
                // Nếu file tồn tại, đọc dữ liệu từ file
                using (StreamReader reader = new StreamReader(filePath))
                {
                    string line;
                    while ((line = reader.ReadLine()) != null)
                    {
                        var parts = line.Split(',');
                        if (parts.Length == 7) // Đảm bảo có 7 phần
                        {
                            string urlVideo = parts[4].Replace("~", "");
                            VideoList.Add(new Video
                            {
                                Id = parts[0],
                                UserName = parts[1], 
                                Title = parts[2],
                                Description = parts[3],
                                UrlVideo = urlVideo,
                                Share = int.Parse(parts[5]),
                                Like = int.Parse(parts[6]),

                            });
                        }
                    }
                }
            }
            else
            {
            }
            // Lưu trữ danh sách video trong trạng thái Application
            Application["VideoList"] = VideoList;
        }

        private void LoadComments()
        {
            string filePath = HttpContext.Current.Server.MapPath("~/App_Data/comments.txt");

            // Khởi tạo danh sách Cmt
            CommentList = new List<Comment>();

            // Kiểm tra xem file cmt có tồn tại không
            if (File.Exists(filePath))
            {
                // Nếu file tồn tại, đọc dữ liệu từ file
                using (StreamReader reader = new StreamReader(filePath))
                {
                    string line;
                    while ((line = reader.ReadLine()) != null)
                    {
                        var parts = line.Split(',');
                        if (parts.Length == 5) // Đảm bảo có 5 phần
                        {
                            CommentList.Add(new Comment
                            {
                                CmtId = parts[0],
                                videoId = parts[1],
                                Author = parts[2],
                                Content = parts[3],
                                Date = DateTime.Now
                            }) ;
                        }
                    }
                }
            }
            else
            {


            }

            // Lưu trữ danh sách cmt trong trạng thái Application
            Application["CommentList"] = CommentList;
        }


        // Phương thức để lưu danh sách tất cả tài khoản vào file
        public static void SaveAccountToFile(List<Account> accounts)
        {
            string filePath = HttpContext.Current.Server.MapPath("~/App_Data/accounts.txt");

            // Ghi lại toàn bộ danh sách tài khoản vào file (xóa file cũ và ghi lại)
            using (StreamWriter writer = new StreamWriter(filePath, false)) // 'false' để ghi đè file
            {
                foreach (Account account in accounts)
                {
                    writer.WriteLine($"{account.UserName},{account.Email},{account.Password}");
                }
            }
        }

        public static void SaveVideoToFile(List<Video> videos)
        {
            string filePath = HttpContext.Current.Server.MapPath("~/App_Data/videos.txt");

            // Ghi toàn bộ danh sách sản phẩm vào file
            using (StreamWriter writer = new StreamWriter(filePath, false)) // false để ghi đè file
            {
                foreach (var video in videos)
                {
                    writer.WriteLine($"{video.Id},{video.UserName},{video.Title},{video.Description},{video.UrlVideo},{video.Share},{video.Like}");
                }
            }
        }

        public static void SaveCmtToFile(List<Comment> comments)
        {
            string filePath = HttpContext.Current.Server.MapPath("~/App_Data/comments.txt");

            // Ghi toàn bộ danh sách sản phẩm vào file
            using (StreamWriter writer = new StreamWriter(filePath, false)) // false để ghi đè file
            {
                foreach (var cmt in comments)
                {
                    writer.WriteLine($"{cmt.CmtId},{cmt.videoId},{cmt.Author},{cmt.Content},{cmt.Date}");
                }
            }
        }
    }
}