using System;
using System.Collections.Generic;

namespace OneGovernment.Admin
{
    public partial class Faq : System.Web.UI.Page
    {
        public class FaqItem
        {
            public string FaqId { get; set; }
            public string Question { get; set; }
            public string Category { get; set; }
            public string Status { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // In-memory static demo data matching PDF Page 24 exactly (No Database)
                var list = new List<FaqItem>
                {
                    new FaqItem { FaqId = "FAQ-001", Question = "How to renew passport online?", Category = "Passports", Status = "Published" },
                    new FaqItem { FaqId = "FAQ-002", Question = "What is the fee for a new driving license?", Category = "Transport", Status = "Published" },
                    new FaqItem { FaqId = "FAQ-003", Question = "How to download birth certificate?", Category = "Certificates", Status = "Draft" },
                    new FaqItem { FaqId = "FAQ-004", Question = "Documents required for voter registration?", Category = "Elections", Status = "Published" }
                };

                rptFaq.DataSource = list;
                rptFaq.DataBind();
            }
        }
    }
}
