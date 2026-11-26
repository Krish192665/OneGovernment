using System;
using System.Collections.Generic;

namespace OneGovernment.Admin
{
    public partial class Forms : System.Web.UI.Page
    {
        public class FormItem
        {
            public string FormId { get; set; }
            public string FormName { get; set; }
            public string AssociatedService { get; set; }
            public string Status { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // In-memory static demo data matching PDF Page 22 exactly (No Database)
                var list = new List<FormItem>
                {
                    new FormItem { FormId = "FRM-201", FormName = "Form 1A - Fresh Passport Request", AssociatedService = "Passport Renewal", Status = "Active" },
                    new FormItem { FormId = "FRM-202", FormName = "Form 4 - Permanent Driver License", AssociatedService = "Driving License", Status = "Active" },
                    new FormItem { FormId = "FRM-203", FormName = "Form 9 - Re-issuing Vital Stats Record", AssociatedService = "Birth Certificate", Status = "Active" },
                    new FormItem { FormId = "FRM-204", FormName = "Form 16D - General Income Reporting", AssociatedService = "Tax Filing", Status = "Active" },
                    new FormItem { FormId = "FRM-205", FormName = "Form BR-2 - New Business Slate", AssociatedService = "Business Register", Status = "Active" },
                    new FormItem { FormId = "FRM-206", FormName = "Form P-1 - Pensioner Declaration Form", AssociatedService = "Pension Scheme", Status = "Active" }
                };

                rptForms.DataSource = list;
                rptForms.DataBind();
            }
        }
    }
}
