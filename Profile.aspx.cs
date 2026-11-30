using System;
using System.Web.UI;
using OneGovernment.Models;

namespace OneGovernment
{
    public partial class Profile : Page
    {
        public User CurrentUser { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            string email = Session["Email"] as string;
            if (!string.IsNullOrEmpty(email))
            {
                try
                {
                    CurrentUser = DbHelper.GetUserByEmail(email);
                }
                catch { }
            }

            if (CurrentUser == null)
            {
                CurrentUser = new User
                {
                    FullName = Session["DisplayName"] as string ?? "Citizen",
                    Email = email ?? "citizen@gov.in",
                    Age = Session["Age"] is int a ? a : 0,
                    PhoneNumber = Session["PhoneNumber"] as string ?? "",
                    Role = Session["Role"] as string ?? "Citizen"
                };
            }
        }
    }
}
