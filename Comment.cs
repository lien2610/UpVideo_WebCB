using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BTL_LTWeb
{
    public class Comment
    {
        public string videoId {  get; set; }
        public string CmtId { get; set; }
        public string  Author { get; set; }
        public string Content { get; set; }
        public DateTime Date { get; set; }
    }
}