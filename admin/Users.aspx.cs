using System;
using System.Collections.Generic;

namespace OneGovernment.Admin
{
    public partial class Users : System.Web.UI.Page
    {
        public class UserRecord
        {
            public string UserId { get; set; }
            public string Name { get; set; }
            public string Email { get; set; }
            public string Role { get; set; }
            public string Status { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // In-memory static demo data with only Admin and User roles
                var list = new List<UserRecord>
                {
                    new UserRecord { UserId = "USR-101", Name = "Dr. Emily Okonkwo", Email = "emily@government.in", Role = "Admin", Status = "Active" },
                    new UserRecord { UserId = "USR-102", Name = "Michael Torres", Email = "m.torres@department.in", Role = "Admin", Status = "Active" },
                    new UserRecord { UserId = "USR-103", Name = "Sarah Smith", Email = "sarah@applications.gov.in", Role = "User", Status = "Inactive" },
                    new UserRecord { UserId = "USR-104", Name = "Rahul Verma", Email = "rahul.verma@support.in", Role = "User", Status = "Active" },
                    new UserRecord { UserId = "USR-105", Name = "Ananya Sharma", Email = "ananya@portal.in", Role = "User", Status = "Inactive" }
                };

                rptUsers.DataSource = list;
                rptUsers.DataBind();
            }
        }
    }
}
