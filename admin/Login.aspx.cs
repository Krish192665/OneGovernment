using System;

namespace OneGovernment.Admin
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnAdminLogin_Click(object sender, EventArgs e)
        {
            string email = txtAdminEmail.Text.Trim();
            string password = txtAdminPassword.Text;

            // In-Memory Demo Authentication (No Database)
            if (!string.IsNullOrEmpty(email) && !string.IsNullOrEmpty(password))
            {
                Session["AdminUser"] = email;
                Session["AdminName"] = "Admin User";
                Session["AdminRole"] = "Super Administrator";
                Response.Redirect("Dashboard.aspx");
            }
            else
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Please enter valid email and password.";
            }
        }
    }
}
