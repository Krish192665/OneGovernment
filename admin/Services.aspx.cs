using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using OneGovernment.Models;

namespace OneGovernment.Admin
{
    public partial class Services : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadServices();
            }
        }

        private void LoadServices()
        {
            var list = DbHelper.GetAllServicesAdmin();
            rptServices.DataSource = list;
            rptServices.DataBind();
        }

        protected void btnOpenAddService_Click(object sender, EventArgs e)
        {
            hdnModalServiceId.Value = "";
            serviceModalTitle.InnerText = "Add New Service";
            txtModalServiceName.Text = "";
            txtModalServiceKey.Text = "";
            txtModalServiceDesc.Text = "";
            ddlModalServiceStatus.SelectedValue = "True";

            ClientScript.RegisterStartupScript(this.GetType(), "openModal", "openAdminModal('addServiceModal');", true);
        }

        protected void rptServices_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int serviceId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteService")
            {
                bool deleted = DbHelper.DeleteServiceCategory(serviceId);
                LoadServices();
                string msg = deleted ? $"Service #{serviceId} deleted successfully." : "Could not delete service.";
                string status = deleted ? "ok" : "err";
                ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{msg}', '{status}');", true);
            }
            else if (e.CommandName == "EditService")
            {
                var services = DbHelper.GetAllServicesAdmin();
                var srv = services.FirstOrDefault(s => s.Id == serviceId);
                if (srv != null)
                {
                    hdnModalServiceId.Value = srv.Id.ToString();
                    serviceModalTitle.InnerText = $"Edit Service (#{srv.Id})";
                    txtModalServiceName.Text = srv.CategoryName;
                    txtModalServiceKey.Text = srv.CategoryKey;
                    txtModalServiceDesc.Text = srv.Description;
                    ddlModalServiceStatus.SelectedValue = srv.IsActive ? "True" : "False";

                    ClientScript.RegisterStartupScript(this.GetType(), "openModal", "openAdminModal('addServiceModal');", true);
                }
            }
        }

        protected void btnSaveService_Click(object sender, EventArgs e)
        {
            string name = txtModalServiceName.Text.Trim();
            string key = txtModalServiceKey.Text.Trim();
            string desc = txtModalServiceDesc.Text.Trim();
            bool isActive = ddlModalServiceStatus.SelectedValue == "True";

            if (string.IsNullOrEmpty(name))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Service Name is required.', 'err');", true);
                return;
            }

            bool success;
            string actionText;

            if (int.TryParse(hdnModalServiceId.Value, out int id) && id > 0)
            {
                success = DbHelper.UpdateServiceCategory(id, name, key, desc, isActive);
                actionText = "updated";
            }
            else
            {
                success = DbHelper.CreateServiceCategory(name, key, desc, "#", isActive);
                actionText = "created";
            }

            LoadServices();
            string toastMsg = success ? $"Service {actionText} successfully!" : $"Failed to {actionText} service.";
            string toastType = success ? "ok" : "err";
            ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{toastMsg}', '{toastType}');", true);
        }
    }
}
