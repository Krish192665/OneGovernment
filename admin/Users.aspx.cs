using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using OneGovernment.Models;

namespace OneGovernment.Admin
{
    public partial class Users : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            var list = DbHelper.GetAllUsers();
            rptUsers.DataSource = list;
            rptUsers.DataBind();
        }

        protected void btnOpenAddUser_Click(object sender, EventArgs e)
        {
            hdnModalUserId.Value = "";
            userModalTitle.InnerText = "Add New User";
            txtModalUserName.Text = "";
            txtModalUserEmail.Text = "";
            txtModalUserPhone.Text = "";
            txtModalUserPassword.Text = "";
            ddlModalUserRole.SelectedValue = "Citizen";
            ddlModalUserStatus.SelectedValue = "Active";

            ClientScript.RegisterStartupScript(this.GetType(), "openModal", "openAdminModal('addUserModal');", true);
        }

        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteUser")
            {
                bool deleted = DbHelper.DeleteUser(userId);
                LoadUsers();
                string msg = deleted ? $"User #{userId} was deleted successfully from database." : "Could not delete user.";
                string status = deleted ? "ok" : "err";
                ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{msg}', '{status}');", true);
            }
            else if (e.CommandName == "EditUser")
            {
                var users = DbHelper.GetAllUsers();
                var user = users.FirstOrDefault(u => u.UserId == userId);
                if (user != null)
                {
                    hdnModalUserId.Value = user.UserId.ToString();
                    userModalTitle.InnerText = $"Edit User (#{user.UserId})";
                    txtModalUserName.Text = user.Name;
                    txtModalUserEmail.Text = user.Email;
                    txtModalUserPhone.Text = user.PhoneNumber ?? "";
                    txtModalUserPassword.Text = "";

                    if (ddlModalUserRole.Items.FindByValue(user.Role) != null)
                        ddlModalUserRole.SelectedValue = user.Role;

                    if (ddlModalUserStatus.Items.FindByValue(user.Status) != null)
                        ddlModalUserStatus.SelectedValue = user.Status;

                    string script = "document.getElementById('pwdHint').innerText = '(Leave blank to keep current password)'; openAdminModal('addUserModal');";
                    ClientScript.RegisterStartupScript(this.GetType(), "openModal", script, true);
                }
            }
        }

        protected void btnSaveUser_Click(object sender, EventArgs e)
        {
            string name = txtModalUserName.Text.Trim();
            string email = txtModalUserEmail.Text.Trim();
            string phone = txtModalUserPhone.Text.Trim();
            string password = txtModalUserPassword.Text.Trim();
            string role = ddlModalUserRole.SelectedValue;
            string status = ddlModalUserStatus.SelectedValue;

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Full Name and Email are required.', 'err');", true);
                return;
            }

            bool success;
            string actionText;
            string errorMsg = "";

            if (int.TryParse(hdnModalUserId.Value, out int userId) && userId > 0)
            {
                success = DbHelper.UpdateUserAdmin(userId, name, email, role, status, phone, password, out errorMsg);
                actionText = "updated";
            }
            else
            {
                if (string.IsNullOrEmpty(password))
                {
                    password = "Password123!";
                }
                success = DbHelper.CreateUserAdmin(name, email, role, status, password, phone, out errorMsg);
                actionText = "created";
            }

            if (success)
            {
                LoadUsers();
                string toastMsg = $"User {actionText} successfully in database!";
                string script = $"closeAdminModal('addUserModal'); showAdminToast('{toastMsg}', 'ok');";
                ClientScript.RegisterStartupScript(this.GetType(), "toast", script, true);
            }
            else
            {
                string toastMsg = !string.IsNullOrEmpty(errorMsg) ? errorMsg : $"Failed to {actionText} user.";
                string script = $"showAdminToast('{toastMsg.Replace("'", "\\'")}', 'err'); openAdminModal('addUserModal');";
                ClientScript.RegisterStartupScript(this.GetType(), "toast", script, true);
            }
        }
    }
}
