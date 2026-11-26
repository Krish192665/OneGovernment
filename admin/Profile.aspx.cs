using System;

namespace OneGovernment.Admin
{
    public partial class AdminProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            // In-Memory Temporary demonstration update (No Database)
            Session["AdminName"] = txtFullName.Text.Trim();
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Profile updated successfully (demo)', 'ok');", true);
        }
    }
}
