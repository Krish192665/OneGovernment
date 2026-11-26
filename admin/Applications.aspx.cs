using System;
using System.Collections.Generic;

namespace OneGovernment.Admin
{
    public partial class Applications : System.Web.UI.Page
    {
        public class AppDetail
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
                // In-memory static demo data matching PDF Page 19 style (No Database)
                var list = new List<AppDetail>
                {
                    new AppDetail { ApplicationId = "APP-982", Service = "Passport Renewal", Applicant = "Ananya Sharma", SubmissionDate = "24 Oct 2025", Status = "Pending" },
                    new AppDetail { ApplicationId = "APP-981", Service = "Driving License", Applicant = "Rahul Verma", SubmissionDate = "23 Oct 2025", Status = "Approved" },
                    new AppDetail { ApplicationId = "APP-980", Service = "Birth Certificate", Applicant = "Amit Patel", SubmissionDate = "22 Oct 2025", Status = "Pending" },
                    new AppDetail { ApplicationId = "APP-979", Service = "Business Registration", Applicant = "Vikram Malhotra", SubmissionDate = "21 Oct 2025", Status = "Approved" },
                    new AppDetail { ApplicationId = "APP-978", Service = "Tax Assessment & Filing", Applicant = "Meera Nair", SubmissionDate = "20 Oct 2025", Status = "Rejected" },
                    new AppDetail { ApplicationId = "APP-977", Service = "Pension Scheme", Applicant = "Harish Gupta", SubmissionDate = "19 Oct 2025", Status = "Pending" }
                };

                rptApplications.DataSource = list;
                rptApplications.DataBind();
            }
        }
    }
}
