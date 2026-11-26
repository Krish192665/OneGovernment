using System;

namespace OneGovernment.Admin
{
    public partial class AdminSettings : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSaveGeneral_Click(object sender, EventArgs e)
        {
            // In-Memory demonstration update (No Database)
            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('General settings updated successfully (demo)', 'ok');", true);
        }
    }
}
