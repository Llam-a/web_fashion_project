using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using Web_Fashion.Models;

namespace Web_Fashion.Controllers
{
    [AllowAnonymous]
    public class HomeController : Controller
    {
        private readonly Fashion_ShopDbContext db = new Fashion_ShopDbContext();
        public ActionResult Index()
        {
            return View();
        }

        [AllowAnonymous]
        public ActionResult Partial_Subcrice()
        {
            return PartialView();
        }

        [HttpPost]
        [AllowAnonymous]
        public ActionResult Subscribe(string Email)
        {
            if (ModelState.IsValid)
            {
                // Kiểm tra nếu người dùng đã đăng ký trong vòng 5 phút
                var lastSubscription = db.Subscribes.Where(s => s.Email == Email)
                                                    .OrderByDescending(s => s.CreatedDate)
                                                    .FirstOrDefault();

                if (lastSubscription != null && (DateTime.Now - lastSubscription.CreatedDate).TotalMinutes < 5)
                {
                    return Json(new { Success = false, Message = "Bạn đã đăng ký quá nhanh, vui lòng thử lại sau 5 phút." });
                }

                //Lưu vào csdl
                db.Subscribes.Add(new Subscribe { Email = Email, CreatedDate = DateTime.Now });
                db.SaveChanges();
                // Gửi email
                bool emailSent = Common.Common.SendMail("Fashion Z", "Đăng ký nhận voucher mới nhất tại Fashion Z", "CSKH Ngọc Quyên: Cảm ơn bạn đã đăng ký thông báo về những ưu đãi web chúng tôi.", Email);
                if (emailSent)
                {
                    return Json(new { Success = true, Message = "Đăng ký thành công! Cảm ơn bạn." });
                }
                else
                {
                    return Json(new { Success = false, Message = "Có lỗi khi gửi email." });
                }
            }
            // Trả về kết quả Json nếu có lỗi
            return Json(new { Success = false, Message = "Có lỗi khi đăng ký" });
        }

        [AllowAnonymous]
        public ActionResult About()
        {
            ViewBag.Message = "Your application description page.";

            return View();
        }

        [AllowAnonymous]
        public ActionResult Contact()
        {
            var contactModel = new Contact
            {
                Name = "Công ty ABC",
                Email = "contact@abc.com",
                Phone = "0123456789"
            };

            return View(contactModel);
        }



    }
}