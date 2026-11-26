using System;
using System.Collections.Generic;

namespace OneGovernment.Admin
{
    public partial class Contact : System.Web.UI.Page
    {
        public class TicketRecord
        {
            public string TicketId { get; set; }
            public string CustomerId { get; set; }
            public string CustomerEmail { get; set; }
            public string Name { get; set; }
            public string Problem { get; set; }
            public string Status { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // In-memory static demo data matching PDF Page 26 exactly (No Database)
                var list = new List<TicketRecord>
                {
                    new TicketRecord { TicketId = "TKT-001", CustomerId = "CUS-1001", CustomerEmail = "sarah.jenkins@gmail.com", Name = "Sarah Jenkins", Problem = "Unable to complete passport application form", Status = "Open" },
                    new TicketRecord { TicketId = "TKT-002", CustomerId = "CUS-1024", CustomerEmail = "m.rodriguez@outlook.com", Name = "Manuel Rodriguez", Problem = "MFA verification code not receiving on mobile", Status = "In Progress" },
                    new TicketRecord { TicketId = "TKT-003", CustomerId = "CUS-1045", CustomerEmail = "jane.doe@yahoo.com", Name = "Jane Doe", Problem = "Payment gateway timeout on driving license portal", Status = "Resolved" },
                    new TicketRecord { TicketId = "TKT-004", CustomerId = "CUS-1090", CustomerEmail = "david.kim@techcorp.com", Name = "David Kim", Problem = "Address update service not reflecting in profile", Status = "Closed" },
                    new TicketRecord { TicketId = "TKT-005", CustomerId = "CUS-1112", CustomerEmail = "alisha.v@state.gov.in", Name = "Alisha Verma", Problem = "Birth certificate PDF signature is showing invalid", Status = "Open" }
                };

                rptTickets.DataSource = list;
                rptTickets.DataBind();
            }
        }
    }
}
