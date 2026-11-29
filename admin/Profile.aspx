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
        .profile-img-wrap {
            position: relative;
            width: 140px;
            height: 140px;
            margin-bottom: 16px;
        }
        .profile-img {
            width: 140px;
            height: 140px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #e2e8f0;
            background: #f8fafc;
            box-shadow: 0 4px 14px rgba(0,0,0,0.06);
        }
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

    <div class="profile-card">
        <!-- Left Section: Avatar, Name, Role, Change/Remove Photo -->
        <div class="profile-left">
            <div class="profile-img-wrap">
                <asp:Image ID="imgAdminProfile" runat="server" CssClass="profile-img" onerror="this.src='../ProfileAvatar.jpg';" />
            </div>
            <h2 class="profile-user-name"><asp:Literal ID="litAdminName" runat="server" Text="Admin User" /></h2>
            <span class="profile-user-role"><asp:Literal ID="litAdminRole" runat="server" Text="Super Administrator" /></span>

            <!-- Hidden FileUpload for Photo Change -->
            <asp:FileUpload ID="fuAdminPhoto" runat="server" Style="display:none;" onchange="submitPhotoUpload();" accept="image/*" />
            <asp:Button ID="btnUploadPhotoHidden" runat="server" Style="display:none;" OnClick="btnUploadPhotoHidden_Click" />

            <div class="profile-btn-col">
                <button type="button" class="btn btn-outline" onclick="triggerPhotoSelect();">Change Photo</button>
                <asp:Button ID="btnRemovePhoto" runat="server" CssClass="btn btn-danger-outline" Text="Remove Photo" OnClick="btnRemovePhoto_Click" OnClientClick="return confirm('Are you sure you want to remove your profile photo?');" />
            </div>
        </div>

        <!-- Right Section: Account Details Form -->
        <div class="profile-right">
            <div class="profile-right-head">
                <h2>Account Details</h2>
                <p>Manage your public administrator identity and contact details.</p>
            </div>

            <div class="form-group">
                <label for="txtFullName">Full Name *</label>
                <asp:TextBox ID="txtFullName" runat="server" Text="Admin User" />
            </div>

            <div class="form-group">
                <label for="txtEmail">Email Address *</label>
                <asp:TextBox ID="txtEmail" runat="server" Text="admin@onegovernment.gov.in" />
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
    <script type="text/javascript">
        function triggerPhotoSelect() {
            var fu = document.getElementById('<%= fuAdminPhoto.ClientID %>');
            if (fu) {
                fu.value = '';
                fu.click();
            }
        }

        function submitPhotoUpload() {
            var fu = document.getElementById('<%= fuAdminPhoto.ClientID %>');
            if (fu && fu.files && fu.files.length > 0) {
                var btn = document.getElementById('<%= btnUploadPhotoHidden.ClientID %>');
                if (btn) btn.click();
            }
        }
    </script>
</asp:Content>