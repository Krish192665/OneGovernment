using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using OneGovernment.Models;

namespace OneGovernment.Admin
{
    public partial class Applications : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadApplications();
            }
        }

        private void LoadApplications()
        {
            var list = DbHelper.GetAllServiceApplications();
            rptApplications.DataSource = list;
            rptApplications.DataBind();
        }

        protected void rptApplications_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int appId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ApproveApp")
            {
                bool success = DbHelper.UpdateApplicationStatus(appId, "Approved");
                LoadApplications();
                string msg = success ? "Application status updated to Approved." : "Error updating application.";
                string status = success ? "ok" : "err";
                ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{msg}', '{status}');", true);
            }
            else if (e.CommandName == "RejectApp")
            {
                bool success = DbHelper.UpdateApplicationStatus(appId, "Rejected");
                LoadApplications();
                string msg = success ? "Application status marked as Rejected." : "Error updating application.";
                string status = success ? "err" : "err";
                ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{msg}', '{status}');", true);
            }
            else if (e.CommandName == "DeleteApp")
            {
                bool success = DbHelper.DeleteServiceApplication(appId);
                LoadApplications();
                string msg = success ? "Application record deleted from database." : "Error deleting record.";
                string status = success ? "ok" : "err";
                ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{msg}', '{status}');", true);
            }
            else if (e.CommandName == "ViewApp")
            {
                var apps = DbHelper.GetAllServiceApplications();
                var app = apps.FirstOrDefault(a => a.Id == appId);
                if (app != null)
                {
                    viewAppTitle.InnerText = $"Application Details ({app.ApplicationNo})";
                    litAppDetails.Text = $@"
                        <div style='display:grid;grid-template-columns:130px 1fr;gap:8px;'>
                            <strong>Applicant:</strong> <span>{Server.HtmlEncode(app.ApplicantName)}</span>
                            <strong>Email:</strong> <span>{Server.HtmlEncode(app.ApplicantEmail)}</span>
                            <strong>Phone:</strong> <span>{Server.HtmlEncode(app.ApplicantPhone)}</span>
                            <strong>Service:</strong> <span>{Server.HtmlEncode(app.ServiceCategory)}</span>
                            <strong>Application Type:</strong> <span>{Server.HtmlEncode(app.ApplicationType)}</span>
                            <strong>Status:</strong> <span class='badge badge-{app.Status.ToLower()}'>{app.Status}</span>
                            <strong>City / Address:</strong> <span>{Server.HtmlEncode(app.City)} - {Server.HtmlEncode(app.Address)}</span>
                            <strong>Remarks:</strong> <span>{Server.HtmlEncode(app.Remarks)}</span>
                            <strong>Submitted At:</strong> <span>{app.CreatedAt:dd MMMM yyyy, hh:mm tt}</span>
                        </div>";
                    ClientScript.RegisterStartupScript(this.GetType(), "openModal", "openAdminModal('viewAppModal');", true);
                }
            }
        }
    }
}
