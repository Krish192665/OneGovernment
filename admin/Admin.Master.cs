using System;
using System.IO;

namespace OneGovernment.Admin
{
    public partial class AdminMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // In-memory demo session check
            if (Session["AdminUser"] == null && !Request.Url.AbsolutePath.EndsWith("Login.aspx", StringComparison.OrdinalIgnoreCase))
            {
                // Demo session initialization so pages can be directly browsed
                Session["AdminUser"] = "admin@onegovernment.gov.in";
                Session["AdminName"] = "Admin User";
                Session["AdminRole"] = "Super Administrator";
            }
        }

        public string GetActiveClass(string pageName)
        {
            string current = Path.GetFileNameWithoutExtension(Request.Url.AbsolutePath);
            return string.Equals(current, pageName, StringComparison.OrdinalIgnoreCase) ? "active" : "";
        }

        public string GetAdminAvatarUrl()
        {
            if (Session["AdminAvatar"] != null && !string.IsNullOrEmpty(Session["AdminAvatar"].ToString()))
            {
                return Session["AdminAvatar"].ToString();
            }

            try
            {
                string savedAvatar = OneGovernment.Models.DbHelper.GetPortalSetting("AdminAvatar", "");
                if (!string.IsNullOrEmpty(savedAvatar))
                {
                    Session["AdminAvatar"] = savedAvatar;
                    return savedAvatar;
                }
            }
            catch { }

            return ResolveUrl("~/admin/images/avatar.jpg");
        }

        protected void btnAdminLogout_Click(object sender, EventArgs e)
        {
            Session.Remove("AdminUser");
            Response.Redirect("Login.aspx");
        }
    }
}
