using System;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OneGovernment
{
    public partial class HelpSupport : Page
    {
        protected global::System.Web.UI.WebControls.Panel pnlHelpAlert;
        protected global::System.Web.UI.WebControls.Literal litHelpAlert;
        protected global::System.Web.UI.WebControls.TextBox txtHelpName;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvHelpName;
        protected global::System.Web.UI.WebControls.TextBox txtHelpEmail;
        protected global::System.Web.UI.WebControls.CustomValidator cvHelpEmail;
        protected global::System.Web.UI.WebControls.DropDownList ddlHelpTopic;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvHelpTopic;
        protected global::System.Web.UI.WebControls.TextBox txtHelpPhone;
        protected global::System.Web.UI.WebControls.RegularExpressionValidator revHelpPhone;
        protected global::System.Web.UI.WebControls.TextBox txtHelpMessage;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvHelpMessage;
        protected global::System.Web.UI.WebControls.Button btnSubmitHelpTicket;

        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void cvHelpEmail_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string email = (args.Value ?? "").Trim();
            var validator = (CustomValidator)source;

            if (string.IsNullOrEmpty(email))
            {
                validator.ErrorMessage = "Email address is required.";
                args.IsValid = false;
                return;
            }

            string pattern = @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";
            if (!Regex.IsMatch(email, pattern))
            {
                validator.ErrorMessage = "Please enter a valid email address.";
                args.IsValid = false;
                return;
            }

            args.IsValid = true;
        }

        protected void btnSubmitHelpTicket_Click(object sender, EventArgs e)
        {
            Page.Validate("HelpSupportGroup");

            if (!Page.IsValid)
            {
                return;
            }

            string name = txtHelpName.Text.Trim();
            string email = txtHelpEmail.Text.Trim();
            string category = ddlHelpTopic.SelectedValue;
            string phone = txtHelpPhone.Text.Trim();
            string message = txtHelpMessage.Text.Trim();
            string subject = "Help Request: " + category;

            try
            {
                bool saved = OneGovernment.Models.DbHelper.SaveContactInquiry(name, email, phone, category, subject, message);
                string ticketNo = "TKT-" + new Random().Next(100000, 999999);

                pnlHelpAlert.Visible = true;
                pnlHelpAlert.Style["background"] = "#ecfdf5";
                pnlHelpAlert.Style["border"] = "1px solid #a7f3d0";
                pnlHelpAlert.Style["color"] = "#065f46";
                litHelpAlert.Text = "<strong>Support Ticket Created! (#" + ticketNo + ")</strong><br />Thank you " + Server.HtmlEncode(name) + ", your request has been logged. Our helpdesk will email you at <strong>" + Server.HtmlEncode(email) + "</strong> shortly.";

                txtHelpName.Text = "";
                txtHelpEmail.Text = "";
                txtHelpPhone.Text = "";
                ddlHelpTopic.SelectedIndex = 0;
                txtHelpMessage.Text = "";
            }
            catch (Exception ex)
            {
                pnlHelpAlert.Visible = true;
                pnlHelpAlert.Style["background"] = "#fef2f2";
                pnlHelpAlert.Style["border"] = "1px solid #fecaca";
                pnlHelpAlert.Style["color"] = "#991b1b";
                litHelpAlert.Text = "Could not submit support request: " + Server.HtmlEncode(ex.Message);
            }
        }
    }
}
