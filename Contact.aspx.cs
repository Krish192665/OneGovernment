using System;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OneGovernment
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void cvCitizenEmail_ServerValidate(object source, ServerValidateEventArgs args)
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

        protected void btnSubmitInquiry_Click(object sender, EventArgs e)
        {
            Page.Validate("ContactGroup");

            if (!Page.IsValid)
            {
                return;
            }

            string name = txtCitizenName.Text.Trim();
            string email = txtCitizenEmail.Text.Trim();
            string category = ddlDepartment.SelectedValue;
            string phone = txtCitizenPhone.Text.Trim();
            string subject = txtCitizenSubject.Text.Trim();
            string message = txtCitizenMessage.Text.Trim();

            try
            {
                bool saved = OneGovernment.Models.DbHelper.SaveContactInquiry(name, email, phone, category, subject, message);
                string ticketNo = "OG-" + new Random().Next(100000, 999999);

                pnlContactAlert.Visible = true;
                pnlContactAlert.CssClass = "form-alert-success";
                litContactAlert.Text = "<strong>Thank you, " + Server.HtmlEncode(name) + "!</strong> Your inquiry has been successfully submitted to the One Government desk. Your reference ticket ID is <strong>#" + ticketNo + "</strong>. Our support officer will contact you at " + Server.HtmlEncode(email) + " shortly.";

                // Clear input fields
                txtCitizenName.Text = "";
                txtCitizenEmail.Text = "";
                txtCitizenPhone.Text = "";
                txtCitizenSubject.Text = "";
                txtCitizenMessage.Text = "";
            }
            catch (Exception ex)
            {
                pnlContactAlert.Visible = true;
                pnlContactAlert.CssClass = "field-error";
                litContactAlert.Text = "An error occurred while saving your inquiry: " + Server.HtmlEncode(ex.Message);
            }
        }
    }
}
