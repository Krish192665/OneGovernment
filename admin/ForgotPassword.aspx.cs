using System;

namespace OneGovernment.Admin
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSendReset_Click(object sender, EventArgs e)
        {
            // Demonstration only - no real email sent
            pnlForgotAlert.Visible = true;
            litForgotAlert.Text = "Demonstration: Reset link simulated for " + txtResetEmail.Text.Trim();
        }
    }
}
