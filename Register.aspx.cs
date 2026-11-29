using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OneGovernment
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Disables jQuery unobtrusive script dependency
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                NameTextBox.Focus();
            }
        }

        protected void RegisterButton_Click(object sender, EventArgs e)
        {
            // Validate controls belonging to RegisterGroup
            Page.Validate("RegisterGroup");

            if (!Page.IsValid)
            {
                return; // Stops execution if any validation fails
            }

            string name = NameTextBox.Text.Trim();
            string email = EmailTextBox.Text.Trim();
            string password = PasswordTextBox.Text.Trim();

            int age = 0;
            int.TryParse(AgeTextBox?.Text, out age);
            string role = RoleDropDown?.SelectedValue ?? "Citizen";

            try
            {
                // OOP Implementation: Instantiate Model
                var user = new OneGovernment.Models.User
                {
                    FullName = name,
                    Email = email,
                    PhoneNumber = "",
                    Age = age,
                    Role = role,
                    Password = password
                };

                string errorMessage;
                bool isSuccess = OneGovernment.Models.DbHelper.RegisterUser(user, out errorMessage);

                if (isSuccess)
                {
                    // Store user details in session
                    Session["UserId"] = user.Id;
                    Session["DisplayName"] = user.FullName;
                    Session["Email"] = user.Email;
                    Session["Age"] = user.Age;
                    Session["Role"] = user.Role;
                    Session["PhoneNumber"] = user.PhoneNumber;

                    // Redirect user to Home page
                    Response.Redirect("Home.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                else
                {
                    StatusLabel.Text = "<div style='color: #dc2626; background: #fee2e2; border: 1px solid #f87171; padding: 10px; border-radius: 6px; margin-bottom: 15px; font-size: 14px;'>" + Server.HtmlEncode(errorMessage) + "</div>";
                }
            }
            catch (Exception ex)
            {
                StatusLabel.Text = "<div style='color: #dc2626; background: #fee2e2; border: 1px solid #f87171; padding: 10px; border-radius: 6px; margin-bottom: 15px; font-size: 14px;'>Database error: " + Server.HtmlEncode(ex.Message) + "</div>";
            }
        }

        protected void EmailCustomValidator_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string email = (args.Value ?? "").Trim();
            var validator = (CustomValidator)source;

            if (string.IsNullOrEmpty(email))
            {
                validator.ErrorMessage = "Email is required.";
                args.IsValid = false;
                return;
            }

            string pattern = @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";
            if (!System.Text.RegularExpressions.Regex.IsMatch(email, pattern))
            {
                validator.ErrorMessage = "Please enter a valid email address.";
                args.IsValid = false;
                return;
            }

            args.IsValid = true;
        }
    }
}