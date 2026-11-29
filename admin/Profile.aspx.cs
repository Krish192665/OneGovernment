using System;
using System.IO;
using System.Linq;
using System.Web.UI;
using OneGovernment.Models;

namespace OneGovernment.Admin
{
    public partial class AdminProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProfileData();
            }
        }

        private void LoadProfileData()
        {
            string adminEmail = Session["AdminUser"] != null ? Session["AdminUser"].ToString() : "admin@onegovernment.gov.in";

            // Attempt to load from database first
            var user = DbHelper.GetAllUsers().FirstOrDefault(u => string.Equals(u.Email, adminEmail, StringComparison.OrdinalIgnoreCase));
            if (user != null)
            {
                txtFullName.Text = !string.IsNullOrEmpty(user.Name) ? user.Name : user.FullName;
                txtEmail.Text = user.Email;
                txtPhone.Text = !string.IsNullOrEmpty(user.PhoneNumber) ? user.PhoneNumber : "+91 98765 43210";
                txtAdminRole.Text = !string.IsNullOrEmpty(user.Role) ? user.Role : "Super Administrator (Tier-1)";
            }
            else
            {
                txtFullName.Text = Session["AdminName"] != null ? Session["AdminName"].ToString() : "Admin User";
                txtEmail.Text = adminEmail;
                txtPhone.Text = "+91 98765 43210";
                txtAdminRole.Text = Session["AdminRole"] != null ? Session["AdminRole"].ToString() : "Super Administrator (Tier-1)";
            }

            litAdminName.Text = txtFullName.Text;
            litAdminRole.Text = txtAdminRole.Text;

            // Load Avatar image
            imgAdminProfile.ImageUrl = GetCurrentAvatarUrl();
        }

        private string GetCurrentAvatarUrl()
        {
            if (Session["AdminAvatar"] != null && !string.IsNullOrEmpty(Session["AdminAvatar"].ToString()))
            {
                return Session["AdminAvatar"].ToString();
            }

            try
            {
                string savedAvatar = DbHelper.GetPortalSetting("AdminAvatar", "");
                if (!string.IsNullOrEmpty(savedAvatar))
                {
                    Session["AdminAvatar"] = savedAvatar;
                    return savedAvatar;
                }
            }
            catch { }

            return ResolveUrl("~/admin/images/avatar.jpg");
        }

        protected void btnUploadPhotoHidden_Click(object sender, EventArgs e)
        {
            if (!fuAdminPhoto.HasFile)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Please select an image file to upload.', 'err');", true);
                return;
            }

            try
            {
                string ext = Path.GetExtension(fuAdminPhoto.FileName).ToLower();
                string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp", ".gif" };

                if (!allowedExtensions.Contains(ext))
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Only image files (.jpg, .jpeg, .png, .webp, .gif) are allowed.', 'err');", true);
                    return;
                }

                // Check file size (max 5MB)
                if (fuAdminPhoto.PostedFile.ContentLength > 5 * 1024 * 1024)
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Image size cannot exceed 5MB.', 'err');", true);
                    return;
                }

                // Ensure Uploads/Avatars folder exists
                string uploadFolder = Server.MapPath("~/Uploads/Avatars/");
                if (!Directory.Exists(uploadFolder))
                {
                    Directory.CreateDirectory(uploadFolder);
                }

                string newFileName = "admin_avatar_" + DateTime.Now.ToString("yyyyMMdd_HHmmss") + ext;
                string filePath = Path.Combine(uploadFolder, newFileName);

                fuAdminPhoto.SaveAs(filePath);

                string relativeUrl = ResolveUrl("~/Uploads/Avatars/" + newFileName);

                // Update session and persistent database setting
                Session["AdminAvatar"] = relativeUrl;
                DbHelper.SavePortalSetting("AdminAvatar", relativeUrl);

                // Refresh UI image
                imgAdminProfile.ImageUrl = relativeUrl;
                litAdminName.Text = txtFullName.Text;
                litAdminRole.Text = txtAdminRole.Text;

                ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Profile photo updated successfully!', 'ok');", true);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('Upload failed: {ex.Message.Replace("'", "\\'")}', 'err');", true);
            }
        }

        protected void btnRemovePhoto_Click(object sender, EventArgs e)
        {
            try
            {
                // Reset to default avatar SVG
                string defaultAvatarUrl = ResolveUrl("~/admin/images/default-avatar.svg");

                Session["AdminAvatar"] = defaultAvatarUrl;
                DbHelper.SavePortalSetting("AdminAvatar", defaultAvatarUrl);

                imgAdminProfile.ImageUrl = defaultAvatarUrl;
                litAdminName.Text = txtFullName.Text;
                litAdminRole.Text = txtAdminRole.Text;

                ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Profile photo removed successfully!', 'ok');", true);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "toast", $"showAdminToast('Failed to remove photo: {ex.Message.Replace("'", "\\'")}', 'err');", true);
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string role = txtAdminRole.Text.Trim();

            if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(email))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Full Name and Email Address are required.', 'err');", true);
                return;
            }

            // Update Session
            Session["AdminName"] = fullName;
            Session["AdminUser"] = email;
            Session["AdminRole"] = role;

            litAdminName.Text = fullName;
            litAdminRole.Text = role;
            imgAdminProfile.ImageUrl = GetCurrentAvatarUrl();

            // Also update in Database Users table if admin exists there
            try
            {
                var user = DbHelper.GetAllUsers().FirstOrDefault(u => string.Equals(u.Email, email, StringComparison.OrdinalIgnoreCase));
                if (user != null)
                {
                    string err;
                    DbHelper.UpdateUserAdmin(user.UserId, fullName, email, role, "Active", phone, null, out err);
                }
            }
            catch { }

            ClientScript.RegisterStartupScript(this.GetType(), "toast", "showAdminToast('Profile updated successfully!', 'ok');", true);
        }
    }
}