using System;
using System.Data.Entity;
using System.Diagnostics;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.Mvc;
using System.Web.Security;
using Web_Fashion.Models;

namespace Web_Fashion.Controllers
{
    [Authorize]
    public class AccountController : Controller
    {
        private readonly Fashion_ShopDbContext db = new Fashion_ShopDbContext();

        // GET: /Account/Login
        [AllowAnonymous]
        public ActionResult Login()
        {
            return View();
        }

        // POST: /Account/Login
        // POST: /Account/Login
        [HttpPost]
        [AllowAnonymous]
        [ValidateAntiForgeryToken]
        public ActionResult Login(LoginViewModel model)
        {
            // Tìm người dùng trong cơ sở dữ liệu theo UserName
            var user = db.Users.SingleOrDefault(u => u.UserName == model.UserName);

            // Kiểm tra mật khẩu nếu người dùng tồn tại
            bool isValidUser = user != null && !string.IsNullOrEmpty(user.Password) && BCrypt.Net.BCrypt.Verify(model.Password, user.Password);

            // Nếu người dùng hợp lệ
            if (isValidUser)
            {
                // Truy vấn bảng UserRolesMapping để lấy Role của người dùng
                var userRoleMapping = db.UserRolesMappings
                   .Include(u => u.User)
                   .Include(u => u.Role)
                   .FirstOrDefault(u => u.User.UserName == model.UserName);

                // Kiểm tra xem Role có tồn tại không
                if (userRoleMapping != null)
                {
                    // Thiết lập cookie xác thực cho người dùng
                    var authTicket = new FormsAuthenticationTicket(
                        1,
                        model.UserName, // Tên đăng nhập
                        DateTime.Now,
                        DateTime.Now.AddMinutes(30), // Hết hạn sau 30 phút
                        true,
                        userRoleMapping.Role.Name // Thông tin Role
                    );

                    string encryptedTicket = FormsAuthentication.Encrypt(authTicket);
                    var authCookie = new HttpCookie(FormsAuthentication.FormsCookieName, encryptedTicket)
                    {
                        HttpOnly = true // Đảm bảo bảo mật
                    };
                    Response.Cookies.Add(authCookie);

                    // Kiểm tra Role của người dùng và chuyển hướng tương ứng
                    if (userRoleMapping.Role.Name == "Admin" || userRoleMapping.Role.Name == "User")
                    {
                        return RedirectToAction("Index", "Home", new { area = "Admin" });
                    }
                    else
                    {
                        return RedirectToAction("Index", "Home");
                    }
                }
                else
                {
                    ModelState.AddModelError("", "Tên đăng nhập hoặc mật khẩu không đúng.");
                }
            }

            // Nếu không hợp lệ, trả về view
            return View(model); // Đảm bảo trả về View khi không hợp lệ
        }



        // GET: /Account/Register
        [AllowAnonymous]
        public ActionResult Register()
        {
            return View();
        }

        // POST: /Account/Register
        [HttpPost]
        [AllowAnonymous]
        [ValidateAntiForgeryToken]
        public async Task<ActionResult> Register(RegisterViewModel model)
        {
            if (ModelState.IsValid)
            {
                var user = new User
                {
                    Id = Guid.NewGuid().ToString(), // Tạo GUID cho Id
                    UserName = model.UserName,
                    Password = BCrypt.Net.BCrypt.HashPassword(model.Password),
                };

                db.Users.Add(user);
                await db.SaveChangesAsync();
                return RedirectToAction("Login");
            } else
            {
                return View(model);
            }
        }

        // GET: Account/LogOff
        public ActionResult LogOff()
        {
            FormsAuthentication.SignOut();
            return RedirectToAction("Index", "Home");
        }
    }
}
