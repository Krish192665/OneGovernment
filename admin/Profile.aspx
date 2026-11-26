<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="Profile.aspx.cs" Inherits="OneGovernment.Admin.AdminProfile" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            padding: 40px;
            display: grid;
            grid-template-columns: 320px 1fr;
            gap: 48px;
            align-items: start;
        }
        .profile-left {
            display: flex; flex-direction: column; align-items: center; text-align: center;
            padding-right: 20px; border-right: 1px solid var(--border-light);
        }
        .profile-img { width: 130px; height: 130px; border-radius: 50%; object-fit: cover; border: 3px solid #e5e7eb; margin-bottom: 16px; }
        .profile-user-name { font-size: 18px; font-weight: 700; color: var(--text-primary); margin-bottom: 4px; }
        .profile-user-role { font-size: 13px; color: var(--text-muted); margin-bottom: 24px; }
        .profile-btn-col { display: flex; flex-direction: column; gap: 12px; width: 100%; max-width: 200px; }
        .profile-right { display: flex; flex-direction: column; }
        .profile-right-head { margin-bottom: 24px; }
        .profile-right-head h2 { font-size: 18px; font-weight: 700; color: var(--text-primary); margin-bottom: 4px; }
        .profile-right-head p { font-size: 13px; color: var(--text-muted); }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-heading">My Profile</h1>

    <!-- 2-Column Profile layout matching PDF Page 25 -->
    <div class="profile-card">
        <!-- Left Section: Avatar, Name, Role, Change/Remove Photo -->
        <div class="profile-left">
            <img src="images/avatar.jpg" alt="Admin" id="imgAdminProfile" class="profile-img" onerror="this.src='../ProfileAvatar.jpg';" />
            <h2 class="profile-user-name"><%= Session["AdminName"] != null ? Session["AdminName"] : "Admin User" %></h2>
            <span class="profile-user-role"><%= Session["AdminRole"] != null ? Session["AdminRole"] : "Super Administrator" %></span>

            <input type="file" id="adminPhotoInput" style="display:none;" onchange="previewAdminPhoto(event)" />
            <div class="profile-btn-col">
                <button type="button" class="btn btn-outline" onclick="document.getElementById('adminPhotoInput').click()">Change Photo</button>
                <button type="button" class="btn btn-danger-outline" onclick="resetAdminPhoto()">Remove Photo</button>
            </div>
        </div>

        <!-- Right Section: Account Details Form matching PDF Page 25 -->
        <div class="profile-right">
            <div class="profile-right-head">
                <h2>Account Details</h2>
                <p>Manage your public administrator identity and contact details.</p>
            </div>

            <div class="form-group">
                <label for="txtFullName">Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server" Text="Admin User" />
            </div>

            <div class="form-group">
                <label for="txtEmail">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" Text="super-admin@onegov.gov.in" />
            </div>

            <div class="form-group">
                <label for="txtPhone">Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server" Text="+91 98765 43210" />
            </div>

            <div class="form-group">
                <label for="txtAdminRole">Administrative Role</label>
                <asp:TextBox ID="txtAdminRole" runat="server" Text="Super Administrator (Tier-1)" />
            </div>

            <asp:Button ID="btnUpdateProfile" runat="server" Text="Update Profile" CssClass="btn btn-primary" OnClick="btnUpdateProfile_Click" Style="margin-top:10px;" />
        </div>
    </div>
</asp:Content>

<asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
        function previewAdminPhoto(e) {
            const file = e.target.files[0];
            if (file) {
                const reader = new FileReader();
                reader.onload = function (evt) {
                    document.getElementById('imgAdminProfile').src = evt.target.result;
                    showAdminToast('Photo preview updated (demo)', 'ok');
                };
                reader.readAsDataURL(file);
            }
        }

        function resetAdminPhoto() {
            document.getElementById('imgAdminProfile').src = 'images/avatar.jpg';
            showAdminToast('Photo reset (demo)', 'ok');
        }
    </script>
</asp:Content>
