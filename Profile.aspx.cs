using System;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OneGovernment
{
    public partial class Profile : Page
    {
        public OneGovernment.Models.User CurrentUser { get; set; }

        protected global::System.Web.UI.WebControls.Label lblProfileStatus;
        protected global::System.Web.UI.WebControls.TextBox txtProfileName;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvProfileName;
        protected global::System.Web.UI.WebControls.TextBox txtProfileEmail;
        protected global::System.Web.UI.WebControls.CustomValidator cvProfileEmail;
        protected global::System.Web.UI.WebControls.TextBox txtProfilePhone;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvProfilePhone;
        protected global::System.Web.UI.WebControls.RegularExpressionValidator revProfilePhone;
        protected global::System.Web.UI.WebControls.TextBox txtProfileAge;
        protected global::System.Web.UI.WebControls.RequiredFieldValidator rfvProfileAge;
        protected global::System.Web.UI.WebControls.RangeValidator rvProfileAge;
        protected global::System.Web.UI.WebControls.DropDownList ddlProfileRole;
        protected global::System.Web.UI.WebControls.Button btnSaveProfile;

        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            string email = Session["Email"] as string;
            if (!string.IsNullOrEmpty(email))
            {
                try
                {
                    CurrentUser = OneGovernment.Models.DbHelper.GetUserByEmail(email);
                }
                catch { }
            }

            if (CurrentUser == null)
            {
                CurrentUser = new OneGovernment.Models.User
                {
                    FullName = Session["DisplayName"] as string ?? "Citizen",
                    Email = email ?? "citizen@gov.in",
                    Age = Session["Age"] is int a ? a : 0,
                    PhoneNumber = Session["PhoneNumber"] as string ?? "",
                    Role = Session["Role"] as string ?? "Citizen"
                };
            }

            if (!IsPostBack)
            {
                txtProfileName.Text = CurrentUser.FullName ?? "";
                txtProfileEmail.Text = CurrentUser.Email ?? "";
                txtProfilePhone.Text = CurrentUser.PhoneNumber ?? "";
                txtProfileAge.Text = CurrentUser.Age > 0 ? CurrentUser.Age.ToString() : "";
                
                if (!string.IsNullOrEmpty(CurrentUser.Role) && ddlProfileRole.Items.FindByValue(CurrentUser.Role) != null)
                {
                    ddlProfileRole.SelectedValue = CurrentUser.Role;
                }
            }
        }

        protected void cvProfileEmail_ServerValidate(object source, ServerValidateEventArgs args)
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

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            Page.Validate("ProfileGroup");

            if (!Page.IsValid)
            {
                return;
            }

            string name = txtProfileName.Text.Trim();
            string email = txtProfileEmail.Text.Trim();
            string phone = txtProfilePhone.Text.Trim();
            int age = 0;
            int.TryParse(txtProfileAge.Text.Trim(), out age);
            string role = ddlProfileRole.SelectedValue;

            var userToUpdate = new OneGovernment.Models.User
            {
                FullName = name,
                Email = email,
                PhoneNumber = phone,
                Age = age,
                Role = role
            };

            try
            {
                bool success = OneGovernment.Models.DbHelper.UpdateUserProfile(userToUpdate);

                // Update session
                Session["DisplayName"] = name;
                Session["Email"] = email;
                Session["PhoneNumber"] = phone;
                Session["Age"] = age;
                Session["Role"] = role;

                CurrentUser = userToUpdate;

                // Synchronize localStorage with newly updated profile
                string jsName = HttpUtility.JavaScriptStringEncode(name);
                string jsEmail = HttpUtility.JavaScriptStringEncode(email);
                string jsPhone = HttpUtility.JavaScriptStringEncode(phone);
                string jsRole = HttpUtility.JavaScriptStringEncode(role);
                string script = $@"
                    try {{
                        var p = JSON.parse(localStorage.getItem('oneGovernmentProfile') || '{{}}') || {{}};
                        p.name = '{jsName}';
                        p.email = '{jsEmail}';
                        p.mobile = '{jsPhone}';
                        p.age = '{age}';
                        p.role = '{jsRole}';
                        localStorage.setItem('oneGovernmentProfile', JSON.stringify(p));
                        if (typeof window.syncHeaderProfileAvatar === 'function') {{
                            window.syncHeaderProfileAvatar(p.photo);
                        }}
                    }} catch (e) {{ }}";
                ClientScript.RegisterStartupScript(this.GetType(), "UpdateLocalProfile", script, true);

                lblProfileStatus.Text = "<div style='color: #065f46; background: #ecfdf5; border: 1px solid #a7f3d0; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; font-size: 13px;'>Profile updated successfully in the database!</div>";
            }
            catch (Exception ex)
            {
                lblProfileStatus.Text = "<div style='color: #991b1b; background: #fef2f2; border: 1px solid #fecaca; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; font-size: 13px;'>Error updating profile: " + Server.HtmlEncode(ex.Message) + "</div>";
            }
        }
    }
}
