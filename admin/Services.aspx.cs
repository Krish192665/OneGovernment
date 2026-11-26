using System;
using System.Collections.Generic;

namespace OneGovernment.Admin
{
    public partial class Services : System.Web.UI.Page
    {
        public class ServiceRecord
        {
            public string ServiceId { get; set; }
            public string ServiceName { get; set; }
            public string IconKey { get; set; }
            public string Status { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // In-memory static demo data matching PDF Page 21 exactly (No Database)
                var list = new List<ServiceRecord>
                {
                    new ServiceRecord { ServiceId = "SRV-001", ServiceName = "Passport Issuance & Renewal", IconKey = "classical book passport", Status = "Active" },
                    new ServiceRecord { ServiceId = "SRV-002", ServiceName = "Driving License Services", IconKey = "car transport", Status = "Active" },
                    new ServiceRecord { ServiceId = "SRV-003", ServiceName = "Birth & Death Certificates", IconKey = "child baby", Status = "Active" },
                    new ServiceRecord { ServiceId = "SRV-004", ServiceName = "Tax Assessment & Filing", IconKey = "bank finance", Status = "Active" },
                    new ServiceRecord { ServiceId = "SRV-005", ServiceName = "Business Registration", IconKey = "business corporate case", Status = "Active" },
                    new ServiceRecord { ServiceId = "SRV-006", ServiceName = "Pension Scheme Enrollment", IconKey = "family home", Status = "Active" },
                    new ServiceRecord { ServiceId = "SRV-007", ServiceName = "Land Records & Valuation", IconKey = "map pin", Status = "Inactive" },
                    new ServiceRecord { ServiceId = "SRV-008", ServiceName = "Voter ID Card Issuance", IconKey = "vote election", Status = "Inactive" }
                };

                rptServices.DataSource = list;
                rptServices.DataBind();
            }
        }
    }
}
