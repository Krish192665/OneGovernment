using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using OneGovernment.Models;

namespace OneGovernment.Admin
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTickets();
            }
        }

        private void LoadTickets()
        {
            var list = DbHelper.GetAllContactInquiries();
            rptTickets.DataSource = list;
            rptTickets.DataBind();
        }

        protected void btnOpenNewTicket_Click(object sender, EventArgs e)
        {
            hdnModalTicketId.Value = "";
            ticketModalTitle.InnerText = "New Support Ticket";
            txtModalTicketName.Text = "";
            txtModalTicketEmail.Text = "";
            txtModalTicketProblem.Text = "";
            ddlModalTicketStatus.SelectedValue = "Open";

            ClientScript.RegisterStartupScript(this.GetType(), "openModal", "openAdminModal('ticketModal');", true);
        }

        protected void rptTickets_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int inquiryId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteTicket")
            {
                bool deleted = DbHelper.DeleteTicket(inquiryId);
                LoadTickets();
                string msg = deleted ? $"Ticket #{inquiryId} deleted successfully." : "Could not delete ticket.";
                string status = deleted ? "ok" : "err";
                ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{msg}', '{status}');", true);
            }
            else if (e.CommandName == "EditTicket")
            {
                var tickets = DbHelper.GetAllContactInquiries();
                var t = tickets.FirstOrDefault(item => item.InquiryId == inquiryId);
                if (t != null)
                {
                    hdnModalTicketId.Value = t.InquiryId.ToString();
                    ticketModalTitle.InnerText = $"Update Ticket ({t.TicketId})";
                    txtModalTicketName.Text = t.Name;
                    txtModalTicketEmail.Text = t.CustomerEmail;
                    txtModalTicketProblem.Text = t.Problem;

                    if (ddlModalTicketStatus.Items.FindByValue(t.Status) != null)
                        ddlModalTicketStatus.SelectedValue = t.Status;

                    ClientScript.RegisterStartupScript(this.GetType(), "openModal", "openAdminModal('ticketModal');", true);
                }
            }
        }

        protected void btnSaveTicket_Click(object sender, EventArgs e)
        {
            string name = txtModalTicketName.Text.Trim();
            string email = txtModalTicketEmail.Text.Trim();
            string problem = txtModalTicketProblem.Text.Trim();
            string status = ddlModalTicketStatus.SelectedValue;

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(problem))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Name and inquiry details are required.', 'err');", true);
                return;
            }

            bool success;
            string actionText;

            if (int.TryParse(hdnModalTicketId.Value, out int id) && id > 0)
            {
                success = DbHelper.UpdateTicketStatus(id, status);
                actionText = "updated";
            }
            else
            {
                success = DbHelper.SaveContactInquiry(name, email, "", "Support", problem, problem);
                actionText = "created";
            }

            LoadTickets();
            string toastMsg = success ? $"Ticket {actionText} successfully!" : $"Failed to {actionText} ticket.";
            string toastType = success ? "ok" : "err";
            ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{toastMsg}', '{toastType}');", true);
        }
    }
}
