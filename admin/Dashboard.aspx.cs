using System;
using System.Linq;
using OneGovernment.Models;

namespace OneGovernment.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardMetrics();
                LoadRecentApplications();
            }
        }

        private void LoadDashboardMetrics()
        {
            DbHelper.GetDashboardStats(out int totalApps, out int totalUsers, out int activeServices, out int pendingQueries);

            litTotalApps.Text = totalApps.ToString("N0");
            litTotalUsers.Text = totalUsers.ToString("N0");
            litTotalServices.Text = activeServices.ToString("N0");
            
            // Total forms count
            var forms = DbHelper.GetAllForms();
            litTotalForms.Text = forms.Count.ToString("N0");
        }

        private void LoadRecentApplications()
        {
            var apps = DbHelper.GetAllServiceApplications().Take(5).ToList();
            rptRecentApps.DataSource = apps;
            rptRecentApps.DataBind();
        }
    }
}
