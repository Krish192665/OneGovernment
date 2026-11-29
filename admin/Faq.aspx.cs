using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using OneGovernment.Models;

namespace OneGovernment.Admin
{
    public partial class Faq : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFaqs();
            }
        }

        private void LoadFaqs()
        {
            var list = DbHelper.GetAllFaqs();
            rptFaq.DataSource = list;
            rptFaq.DataBind();
        }

        protected void btnOpenAddFaq_Click(object sender, EventArgs e)
        {
            hdnModalFaqId.Value = "";
            faqModalTitle.InnerText = "Add FAQ";
            txtModalFaqQuestion.Text = "";
            txtModalFaqAnswer.Text = "";
            ddlModalFaqCategory.SelectedIndex = 0;
            ddlModalFaqStatus.SelectedValue = "Published";

            ClientScript.RegisterStartupScript(this.GetType(), "openModal", "openAdminModal('addFaqModal');", true);
        }

        protected void rptFaq_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int faqId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteFaq")
            {
                bool deleted = DbHelper.DeleteFaq(faqId);
                LoadFaqs();
                string msg = deleted ? $"FAQ #{faqId} deleted successfully." : "Could not delete FAQ.";
                string status = deleted ? "ok" : "err";
                ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{msg}', '{status}');", true);
            }
            else if (e.CommandName == "EditFaq")
            {
                var faqs = DbHelper.GetAllFaqs();
                var faq = faqs.FirstOrDefault(f => f.FaqId == faqId);
                if (faq != null)
                {
                    hdnModalFaqId.Value = faq.FaqId.ToString();
                    faqModalTitle.InnerText = $"Edit FAQ ({faq.FaqCode})";
                    txtModalFaqQuestion.Text = faq.Question;
                    txtModalFaqAnswer.Text = faq.Answer;

                    if (ddlModalFaqCategory.Items.FindByValue(faq.Category) != null)
                        ddlModalFaqCategory.SelectedValue = faq.Category;

                    if (ddlModalFaqStatus.Items.FindByValue(faq.Status) != null)
                        ddlModalFaqStatus.SelectedValue = faq.Status;

                    ClientScript.RegisterStartupScript(this.GetType(), "openModal", "openAdminModal('addFaqModal');", true);
                }
            }
        }

        protected void btnSaveFaq_Click(object sender, EventArgs e)
        {
            string question = txtModalFaqQuestion.Text.Trim();
            string answer = txtModalFaqAnswer.Text.Trim();
            string category = ddlModalFaqCategory.SelectedValue;
            string status = ddlModalFaqStatus.SelectedValue;

            if (string.IsNullOrEmpty(question))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Question is required.', 'err');", true);
                return;
            }

            bool success;
            string actionText;

            if (int.TryParse(hdnModalFaqId.Value, out int id) && id > 0)
            {
                success = DbHelper.UpdateFaq(id, question, category, status);
                actionText = "updated";
            }
            else
            {
                success = DbHelper.CreateFaq(question, answer, category, status);
                actionText = "created";
            }

            LoadFaqs();
            string toastMsg = success ? $"FAQ {actionText} successfully!" : $"Failed to {actionText} FAQ.";
            string toastType = success ? "ok" : "err";
            ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('{toastMsg}', '{toastType}');", true);
        }
    }
}
