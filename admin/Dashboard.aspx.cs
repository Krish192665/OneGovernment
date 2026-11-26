using System;
using System.Collections.Generic;

namespace OneGovernment.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        public class AppRecord
        {
            public string ApplicationId { get; set; }
            public string Service { get; set; }
            public string Applicant { get; set; }
            public string SubmissionDate { get; set; }
            public string Status { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // In-memory static demo data matching PDF Page 19 exactly (No Database)
                var list = new List<AppRecord>
                {
                    new AppRecord { ApplicationId = "APP-982", Service = "Passport Renewal", Applicant = "Ananya Sharma", SubmissionDate = "24 Oct 2025", Status = "Pending" },
                    new AppRecord { ApplicationId = "APP-981", Service = "Driving License", Applicant = "Rahul Verma", SubmissionDate = "23 Oct 2025", Status = "Approved" },
                    new AppRecord { ApplicationId = "APP-980", Service = "Birth Certificate", Applicant = "Amit Patel", SubmissionDate = "22 Oct 2025", Status = "Pending" }
                };

                rptRecentApps.DataSource = list;
                rptRecentApps.DataBind();
            }
        }
    }
}
