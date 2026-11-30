using System;
using System.Web.UI;
using OneGovernment.Models;

namespace OneGovernment
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                // Auto-fill logged-in citizen details if available
                if (Session["DisplayName"] != null)
                {
                    txtCitizenName.Text = Session["DisplayName"].ToString();
                }
                if (Session["Email"] != null)
                {
                    txtCitizenEmail.Text = Session["Email"].ToString();
                }
                if (Session["PhoneNumber"] != null)
                {
                    txtCitizenPhone.Text = Session["PhoneNumber"].ToString();
                }
            }
        }

        protected void btnSubmitInquiry_Click(object sender, EventArgs e)
        {
            Page.Validate("ContactGroup");
            if (!Page.IsValid)
            {
                return;
            }

            string name = (txtCitizenName.Text ?? "").Trim();
            string email = (txtCitizenEmail.Text ?? "").Trim();
            string phone = (txtCitizenPhone.Text ?? "").Trim();
            string category = ddlDepartment.SelectedValue;
            string subject = (txtCitizenSubject.Text ?? "").Trim();
            string message = (txtCitizenMessage.Text ?? "").Trim();

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(subject) || string.IsNullOrEmpty(message))
            {
                pnlContactAlert.Visible = true;
                pnlContactAlert.CssClass = "alert-box alert-danger";
                litContactAlert.Text = "Please fill in all required fields marked with *.";
                return;
            }

            try
            {
                bool saved = DbHelper.SaveContactInquiry(name, email, phone, category, subject, message);
                string ticketNo = "TKT-" + DateTime.Now.Year + "-" + new Random().Next(1000, 9999);

                pnlContactAlert.Visible = true;
                pnlContactAlert.CssClass = "alert-box alert-success";
                litContactAlert.Text = "<strong>Inquiry Submitted Successfully!</strong> Thank you, " + Server.HtmlEncode(name) + ". Your reference ticket is <strong>#" + ticketNo + "</strong>. Our support officer will get back to you at " + Server.HtmlEncode(email) + " shortly.";

                // Clear message & subject for clean state
                txtCitizenSubject.Text = "";
                txtCitizenMessage.Text = "";
            }
            catch (Exception ex)
            {
                pnlContactAlert.Visible = true;
                pnlContactAlert.CssClass = "alert-box alert-danger";
                litContactAlert.Text = "An error occurred while submitting your inquiry: " + Server.HtmlEncode(ex.Message);
            }
        }
    }
}
