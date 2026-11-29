using System;
using OneGovernment.Models;

namespace OneGovernment.Admin
{
    public partial class AdminSettings : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSettings();
            }
        }

        private void LoadSettings()
        {
            txtSiteName.Text = DbHelper.GetPortalSetting("PortalName", "One Government");
            txtSystemEmail.Text = DbHelper.GetPortalSetting("SupportEmail", "portal-admin@gov.in");
            txtHelpdeskPhone.Text = DbHelper.GetPortalSetting("SupportPhone", "1800-125-4507");
            txtOfficeAddress.Text = DbHelper.GetPortalSetting("Address", "Ministry of Digital Governance, Shanti Path, New Delhi, 110021");
        }

        protected void btnSaveGeneral_Click(object sender, EventArgs e)
        {
            DbHelper.SavePortalSetting("PortalName", txtSiteName.Text.Trim());
            DbHelper.SavePortalSetting("SupportEmail", txtSystemEmail.Text.Trim());
            DbHelper.SavePortalSetting("SupportPhone", txtHelpdeskPhone.Text.Trim());
            DbHelper.SavePortalSetting("Address", txtOfficeAddress.Text.Trim());

            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('General portal settings saved to database successfully!', 'ok');", true);
        }
    }
}
