using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using OneGovernment.Models;

namespace OneGovernment.Admin
{
    public partial class Forms : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadForms();
            }
        }

        private void LoadForms()
        {
            var list = DbHelper.GetAllForms();
            rptForms.DataSource = list;
            rptForms.DataBind();
        }

        protected void btnOpenAddForm_Click(object sender, EventArgs e)
        {
            hdnModalFormId.Value = "";
            formModalTitle.InnerText = "Add New Form";
            txtModalFormName.Text = "";
            ddlModalFormService.SelectedIndex = 0;
            ddlModalFormStatus.SelectedValue = "Active";

            ClientScript.RegisterStartupScript(this.GetType(), "openModal", "openAdminModal('addFormModal');", true);
        }

        protected void rptForms_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int formId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteForm")
            {
                bool deleted = DbHelper.DeleteForm(formId);
                LoadForms();
                string msg = deleted ? $"Form #{formId} deleted successfully." : "Could not delete form.";
                string status = deleted ? "ok" : "err";
                ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{msg}', '{status}');", true);
            }
            else if (e.CommandName == "EditForm")
            {
                var forms = DbHelper.GetAllForms();
                var frm = forms.FirstOrDefault(f => f.FormId == formId);
                if (frm != null)
                {
                    hdnModalFormId.Value = frm.FormId.ToString();
                    formModalTitle.InnerText = $"Edit Form ({frm.FormCode})";
                    txtModalFormName.Text = frm.FormName;

                    if (ddlModalFormService.Items.FindByValue(frm.AssociatedService) != null)
                        ddlModalFormService.SelectedValue = frm.AssociatedService;

                    if (ddlModalFormStatus.Items.FindByValue(frm.Status) != null)
                        ddlModalFormStatus.SelectedValue = frm.Status;

                    ClientScript.RegisterStartupScript(this.GetType(), "openModal", "openAdminModal('addFormModal');", true);
                }
            }
        }

        protected void btnSaveForm_Click(object sender, EventArgs e)
        {
            string name = txtModalFormName.Text.Trim();
            string service = ddlModalFormService.SelectedValue;
            string status = ddlModalFormStatus.SelectedValue;

            if (string.IsNullOrEmpty(name))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Form Name is required.', 'err');", true);
                return;
            }

            bool success;
            string actionText;

            if (int.TryParse(hdnModalFormId.Value, out int id) && id > 0)
            {
                success = DbHelper.UpdateForm(id, name, service, status);
                actionText = "updated";
            }
            else
            {
                success = DbHelper.CreateForm(name, service, status);
                actionText = "created";
            }

            LoadForms();
            string toastMsg = success ? $"Form {actionText} successfully!" : $"Failed to {actionText} form.";
            string toastType = success ? "ok" : "err";
            ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{toastMsg}', '{toastType}');", true);
        }
    }
}
