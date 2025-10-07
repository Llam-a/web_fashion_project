using System;
using System.Threading.Tasks;
using Microsoft.Owin;
using Microsoft.Owin.Security.Cookies;
using Owin;
using Web_Fashion.Models;

[assembly: OwinStartupAttribute(typeof(Web_Fashion.Startup))]
namespace Web_Fashion
{
    public class Startup
    {
        public void Configuration(IAppBuilder app)
        {
            ConfigureAuth(app);
        }

        public void ConfigureAuth(IAppBuilder app)
        {


            // Tạo một DbContext cho mỗi request
            app.CreatePerOwinContext(Fashion_ShopDbContext.Create);

            // Cấu hình cookie xác thực
            app.UseCookieAuthentication(new CookieAuthenticationOptions
            {
                AuthenticationType = "ApplicationCookie",
                LoginPath = new PathString("/Account/Login"), // Đường dẫn trang đăng nhập
                LogoutPath = new PathString("/Account/LogOff"), // Đường dẫn trang đăng xuất
                ExpireTimeSpan = TimeSpan.FromMinutes(30), // Thời gian hết hạn cookie
                SlidingExpiration = true, // Tự động gia hạn cookie khi người dùng hoạt động
                Provider = new CookieAuthenticationProvider
                {
                    OnValidateIdentity = context =>
                    {
                        // Logic xác minh người dùng (nếu cần)
                        return Task.FromResult(0);
                    }
                }
            });
        }
    }
}
