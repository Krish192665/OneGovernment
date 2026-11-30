using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OneGovernment
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Disables unobtrusive JavaScript mode so ASP.NET Web Forms validation runs smoothly
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                EmailTextBox.Focus();
            }
        }

        protected void SignInButton_Click(object sender, EventArgs e)
        {
            // Run validation specifically for the LoginGroup controls
            Page.Validate("LoginGroup");

            // If any field is empty or invalid, stop processing
            if (!Page.IsValid)
            {
                return;
            }

            string email = EmailTextBox.Text.Trim();
            string password = PasswordTextBox.Text.Trim();

            try
            {
                OneGovernment.Models.User user = OneGovernment.Models.DbHelper.AuthenticateUser(email, password);

                if (user != null)
                {
                    Session["UserId"] = user.Id;
                    Session["DisplayName"] = user.FullName;
                    Session["Email"] = user.Email;
                    Session["Role"] = user.Role;
                    Session["Age"] = user.Age;
                    Session["PhoneNumber"] = user.PhoneNumber;

                    string jsName = HttpUtility.JavaScriptStringEncode(user.FullName ?? "");
                    string jsEmail = HttpUtility.JavaScriptStringEncode(user.Email ?? "");
                    string jsPhone = HttpUtility.JavaScriptStringEncode(user.PhoneNumber ?? "");
                    string jsRole = HttpUtility.JavaScriptStringEncode(user.Role ?? "Citizen");

                    string script = $@"
                        try {{
                            var cur = JSON.parse(localStorage.getItem('oneGovernmentProfile') || 'null');
                            var sameUser = cur && cur.email && cur.email.toLowerCase() === '{jsEmail.ToLower()}';
                            var updatedProfile = {{
                                name: '{jsName}',
                                email: '{jsEmail}',
                                mobile: '{jsPhone}',
                                age: '{user.Age}',
                                role: '{jsRole}',
                                category: (sameUser && cur.category) ? cur.category : 'General',
                                photo: (sameUser && cur.photo) ? cur.photo : ''
                            }};
                            localStorage.setItem('oneGovernmentProfile', JSON.stringify(updatedProfile));
                        }} catch(e) {{ }}
                        window.location.href = 'Home.aspx';";

                    ClientScript.RegisterStartupScript(this.GetType(), "UpdateProfileOnLogin", script, true);
                }
                else
                {
                    StatusLabel.Text = "<div style='color: #dc2626; background: #fee2e2; border: 1px solid #f87171; padding: 10px; border-radius: 6px; margin-bottom: 15px; font-size: 14px;'>Invalid email or password. Please try again.</div>";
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