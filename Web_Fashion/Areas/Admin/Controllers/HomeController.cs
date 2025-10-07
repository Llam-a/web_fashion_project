using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace Web_Fashion.Areas.Admin.Controllers
{
    
    public class HomeController : Controller
    {
        // GET: Admin/Home
        [Authorize(Roles = "Admin, User")]
        public ActionResult Index()
        {
            return View();
        }
    }
}