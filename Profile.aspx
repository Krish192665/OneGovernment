<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="OneGovernment.Profile" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
<style>
    .profile-page {
        --profile-ink: #0f172a;
        --profile-muted: #64748b;
        --profile-line: #e2e8f0;
        width: min(100% - 40px, 960px);
        margin: 28px auto 48px;
        color: var(--profile-ink);
        font-family: inherit;
    }

    .profile-heading { margin-bottom: 20px; }
    .profile-kicker {
        margin: 0 0 5px;
        color: #1e6fd8;
        font-size: 11px;
        font-weight: 800;
        letter-spacing: 1px;
        text-transform: uppercase;
    }
    .profile-title { margin: 0; color: var(--profile-ink); font-size: 27px; font-weight: 750; }
    .profile-subtitle { margin: 6px 0 0; color: var(--profile-muted); font-size: 13px; }

    .profile-board {
        display: grid;
        grid-template-columns: 250px minmax(0, 1fr);
        overflow: hidden;
        border: 1px solid var(--profile-line);
        border-radius: 12px;
        background: #ffffff;
        box-shadow: 0 8px 25px rgba(15, 23, 42, .07);
        animation: profile-in .32s ease-out both;
    }

    @keyframes profile-in {
        from { opacity: 0; transform: translateY(6px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .profile-summary {
        display: flex;
        min-width: 0;
        flex-direction: column;
        align-items: flex-start;
        padding: 28px 23px;
        background: #155ab0;
        color: #ffffff;
    }
    .profile-summary-label {
        margin: 0 0 28px;
        color: #dbeafe;
        font-size: 10px;
        font-weight: 750;
        letter-spacing: 1px;
        text-transform: uppercase;
    }
    .profile-avatar {
        position: relative;
        display: flex;
        width: 82px;
        height: 82px;
        flex: 0 0 82px;
        align-items: center;
        justify-content: center;
        align-self: center;
        margin-bottom: 18px;
        border: 2px solid rgba(255,255,255,.68);
        border-radius: 50%;
        background: #eff6ff;
        color: #155ab0;
        cursor: pointer;
        transition: transform 0.15s ease, box-shadow 0.15s ease;
    }
    .profile-avatar:hover {
        transform: scale(1.03);
        box-shadow: 0 4px 14px rgba(0,0,0,0.2);
    }
    .profile-avatar-upload-btn {
        position: absolute;
        right: -2px;
        bottom: -2px;
        width: 28px;
        height: 28px;
        border-radius: 50%;
        background: #ffffff;
        color: #155ab0;
        border: 2px solid #155ab0;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        box-shadow: 0 2px 6px rgba(0,0,0,0.25);
        transition: transform 0.15s ease, background-color 0.15s ease;
        z-index: 5;
        padding: 0;
    }
    .profile-avatar-upload-btn:hover {
        background: #eff6ff;
        transform: scale(1.15);
    }
    .profile-avatar-upload-btn svg {
        width: 14px;
        height: 14px;
    }
    .profile-avatar-fallback,
    .profile-avatar img {
        position: absolute;
        inset: 0;
        display: flex;
        width: 100%;
        height: 100%;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        object-fit: cover;
    }
    .profile-avatar-fallback { font-size: 25px; font-weight: 750; }
    .profile-avatar img[hidden] { display: none; }
    .profile-name {
        overflow-wrap: anywhere;
        margin: 0;
        color: #ffffff;
        font-size: 20px;
        font-weight: 750;
        line-height: 1.3;
    }
    .profile-email {
        overflow-wrap: anywhere;
        margin: 7px 0 0;
        color: #dbeafe;
        font-size: 12px;
        line-height: 1.5;
    }
    .profile-summary-note {
        margin: auto 0 0;
        padding-top: 34px;
        color: #dbeafe;
        font-size: 11px;
        line-height: 1.6;
    }

    .profile-details { min-width: 0; padding: 26px 28px 23px; }
    .profile-details-heading {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 16px;
        margin-bottom: 20px;
        padding-bottom: 17px;
        border-bottom: 1px solid var(--profile-line);
    }
    .profile-details-title { margin: 0; color: var(--profile-ink); font-size: 17px; font-weight: 750; }
    .profile-details-note { margin: 5px 0 0; color: var(--profile-muted); font-size: 12px; }

    .profile-edit-link {
        display: inline-flex;
        min-height: 38px;
        flex: 0 0 auto;
        align-items: center;
        justify-content: center;
        gap: 7px;
        padding: 0 12px;
        border: 1px solid #c9d9f1;
        border-radius: 6px;
        background: #f5f9ff;
        color: #155ab0;
        font-size: 12px;
        font-weight: 700;
        text-decoration: none;
        transition: background .15s ease, border-color .15s ease;
    }
    .profile-edit-link:hover,
    .profile-edit-link:focus-visible {
        border-color: #8bb5ed;
        background: #eaf3ff;
        color: #104a91;
        text-decoration: none;
    }
    .profile-edit-link svg { width: 14px; height: 14px; }

    .profile-details-grid {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 0 20px;
    }
    .profile-detail {
        min-width: 0;
        padding: 14px 0;
        border-bottom: 1px solid #edf1f5;
    }
    .profile-detail:nth-last-child(-n+2) { border-bottom: 0; }
    .profile-detail-label {
        margin: 0 0 6px;
        color: #718096;
        font-size: 10px;
        font-weight: 750;
        letter-spacing: .65px;
        text-transform: uppercase;
    }
    .profile-detail-value {
        overflow-wrap: anywhere;
        margin: 0;
        color: #1e293b;
        font-size: 13px;
        font-weight: 650;
    }

    .profile-details-footer {
        display: flex;
        align-items: center;
        gap: 8px;
        margin-top: 17px;
        padding: 11px 12px;
        border: 1px solid #e1eaf7;
        border-radius: 6px;
        background: #f7faff;
        color: #53687f;
        font-size: 11px;
        line-height: 1.5;
    }
    .profile-details-footer svg { width: 15px; height: 15px; flex: 0 0 15px; color: #1e6fd8; }

    .profile-page a:focus-visible { outline: 3px solid #7ab0f2; outline-offset: 3px; }

    @media (max-width: 760px) {
        .profile-page { width: calc(100% - 28px); margin: 20px auto 32px; }
        .profile-board { grid-template-columns: minmax(0, 1fr); }
        .profile-summary {
            display: grid;
            grid-template-columns: 70px minmax(0, 1fr);
            align-items: center;
            column-gap: 16px;
            padding: 20px;
        }
        .profile-summary-label { grid-column: 1 / -1; margin: 0 0 14px; }
        .profile-avatar { grid-column: 1; grid-row: 2 / span 2; justify-self: center; width: 66px; height: 66px; margin: 0; }
        .profile-avatar svg { width: 34px; height: 34px; }
        .profile-name { grid-column: 2; align-self: end; font-size: 18px; }
        .profile-email { grid-column: 2; align-self: start; margin-top: 4px; }
        .profile-summary-note { grid-column: 1 / -1; margin-top: 14px; padding-top: 12px; border-top: 1px solid rgba(255,255,255,.2); }
        .profile-details { padding: 22px 20px; }
    }

    @media (max-width: 480px) {
        .profile-page { width: calc(100% - 24px); margin: 16px auto 28px; }
        .profile-title { font-size: 24px; }
        .profile-details { padding: 19px 16px; }
        .profile-details-heading { align-items: flex-start; flex-direction: column; }
        .profile-edit-link { align-self: flex-start; }
        .profile-details-grid { grid-template-columns: minmax(0, 1fr); }
        .profile-detail:nth-last-child(2) { border-bottom: 1px solid #edf1f5; }
        .profile-detail:last-child { border-bottom: 0; }
    }

    @media (prefers-reduced-motion: reduce) {
        .profile-board, .profile-edit-link { animation: none; transition: none; }
    }

    .field-error {
        display: block;
        margin-top: 5px;
        color: #ef4444;
        font-size: 0.82rem;
        font-weight: 600;
    }
</style>

<div class="profile-page">
    <header class="profile-heading">
        <p class="profile-kicker">Citizen account</p>
        <h1 class="profile-title">My profile</h1>
        <p class="profile-subtitle">Your account details used across One Government services.</p>
    </header>

    <div class="profile-board">
        <aside class="profile-summary" aria-label="Profile summary">
            <p class="profile-summary-label">One Government citizen</p>
            <div class="profile-avatar" onclick="document.getElementById('profilePhotoFileInput').click();" title="Click to change profile photo">
                <div class="profile-avatar-fallback" id="profileAvatarFallback" aria-hidden="true">RP</div>
                <img id="profilePhotoPreview" alt="Profile photo" hidden />
                <button type="button" class="profile-avatar-upload-btn" title="Change profile photo" aria-label="Change profile photo" onclick="event.stopPropagation(); document.getElementById('profilePhotoFileInput').click();">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M23 19a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h4l2-3h6l2 3h4a2 2 0 0 1 2 2z"></path>
                        <circle cx="12" cy="13" r="4"></circle>
                    </svg>
                </button>
            </div>
            <input type="file" id="profilePhotoFileInput" accept="image/*" style="display: none;" onchange="handleProfilePhotoChange(event);" />
            <h2 class="profile-name" id="profileName"><%= CurrentUser != null && !string.IsNullOrEmpty(CurrentUser.FullName) ? Server.HtmlEncode(CurrentUser.FullName) : "Citizen" %></h2>
            <p class="profile-email" id="profileEmail"><%= CurrentUser != null && !string.IsNullOrEmpty(CurrentUser.Email) ? Server.HtmlEncode(CurrentUser.Email) : "citizen@gov.in" %></p>
            <p class="profile-summary-note">A single place to review your citizen account details.</p>
        </aside>

        <main class="profile-details">
            <div class="profile-details-heading">
                <div>
                    <h2 class="profile-details-title">Personal information</h2>
                    <p class="profile-details-note">Your current profile details from database</p>
                </div>
                <a class="profile-edit-link" href="Setting.aspx">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 20h9" /><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L8 18l-4 1 1-4Z" /></svg>
                    Edit in Settings
                </a>
            </div>

            <div class="profile-details-grid">
                <div class="profile-detail"><p class="profile-detail-label">Full name</p><p class="profile-detail-value" id="detailName"><%= CurrentUser != null && !string.IsNullOrEmpty(CurrentUser.FullName) ? Server.HtmlEncode(CurrentUser.FullName) : "Citizen" %></p></div>
                <div class="profile-detail"><p class="profile-detail-label">Email address</p><p class="profile-detail-value" id="detailEmail"><%= CurrentUser != null && !string.IsNullOrEmpty(CurrentUser.Email) ? Server.HtmlEncode(CurrentUser.Email) : "citizen@gov.in" %></p></div>
                <div class="profile-detail"><p class="profile-detail-label">Mobile number</p><p class="profile-detail-value" id="detailMobile"><%= CurrentUser != null && !string.IsNullOrEmpty(CurrentUser.PhoneNumber) ? Server.HtmlEncode(CurrentUser.PhoneNumber) : "Not Provided" %></p></div>
                <div class="profile-detail"><p class="profile-detail-label">Registered date</p><p class="profile-detail-value" id="detailDob"><%= CurrentUser != null && CurrentUser.CreatedAt != DateTime.MinValue ? CurrentUser.CreatedAt.ToString("dd MMMM yyyy") : "Active Member" %></p></div>
                <div class="profile-detail"><p class="profile-detail-label">Age</p><p class="profile-detail-value" id="detailAge"><%= CurrentUser != null && CurrentUser.Age > 0 ? CurrentUser.Age.ToString() : "-" %></p></div>
                <div class="profile-detail"><p class="profile-detail-label">Role</p><p class="profile-detail-value" id="detailRole"><%= CurrentUser != null && !string.IsNullOrEmpty(CurrentUser.Role) ? Server.HtmlEncode(CurrentUser.Role) : "Citizen" %></p></div>
                <div class="profile-detail"><p class="profile-detail-label">Status</p><p class="profile-detail-value" id="detailCategory"><%= CurrentUser != null && !string.IsNullOrEmpty(CurrentUser.Status) ? Server.HtmlEncode(CurrentUser.Status) : "Active" %></p></div>
            </div>

            <div class="profile-details-footer">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="9" /><path d="M12 11v5M12 8h.01" /></svg>
                To change any details, update the fields below or use Edit in Settings.
            </div>

            <!-- Profile Update Form with Proper ASP.NET & Custom Validation -->
            <div style="margin-top: 26px; padding-top: 22px; border-top: 1px solid var(--profile-line);">
                <h3 style="margin: 0 0 6px; font-size: 18px; font-weight: 700; color: var(--profile-ink);">Update Profile Details</h3>
                <p style="margin: 0 0 16px; font-size: 13px; color: var(--profile-muted);">Modify your citizen credentials and save them directly to the database.</p>

                <asp:Label ID="lblProfileStatus" runat="server" EnableViewState="false" />

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 16px;">
                    <div>
                        <label style="display: block; font-size: 13px; font-weight: 600; margin-bottom: 5px; color: #334155;">Full Name *</label>
                        <asp:TextBox ID="txtProfileName" runat="server" placeholder="e.g. Ramesh Pandey" Style="width:100%;padding:9px 12px;border:1px solid #cbd5e1;border-radius:6px;outline:none;box-sizing:border-box;" />
                        <asp:RequiredFieldValidator ID="rfvProfileName" runat="server" ControlToValidate="txtProfileName" ErrorMessage="Full name is required." CssClass="field-error" Display="Dynamic" ValidationGroup="ProfileGroup" />
                    </div>
                    <div>
                        <label style="display: block; font-size: 13px; font-weight: 600; margin-bottom: 5px; color: #334155;">Email Address *</label>
                        <asp:TextBox ID="txtProfileEmail" runat="server" placeholder="e.g. ramesh@example.com" Style="width:100%;padding:9px 12px;border:1px solid #cbd5e1;border-radius:6px;outline:none;box-sizing:border-box;" />
                        <asp:CustomValidator ID="cvProfileEmail" runat="server" 
                            ControlToValidate="txtProfileEmail" 
                            ClientValidationFunction="validateProfileEmail" 
                            OnServerValidate="cvProfileEmail_ServerValidate" 
                            ErrorMessage="Please enter a valid email address." 
                            CssClass="field-error" 
                            Display="Dynamic" 
                            ValidationGroup="ProfileGroup" 
                            ValidateEmptyText="true" />
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 16px;">
                    <div>
                        <label style="display: block; font-size: 13px; font-weight: 600; margin-bottom: 5px; color: #334155;">Mobile Number *</label>
                        <asp:TextBox ID="txtProfilePhone" runat="server" placeholder="10-digit mobile" MaxLength="10" Style="width:100%;padding:9px 12px;border:1px solid #cbd5e1;border-radius:6px;outline:none;box-sizing:border-box;" />
                        <asp:RequiredFieldValidator ID="rfvProfilePhone" runat="server" ControlToValidate="txtProfilePhone" ErrorMessage="Mobile number is required." CssClass="field-error" Display="Dynamic" ValidationGroup="ProfileGroup" />
                        <asp:RegularExpressionValidator ID="revProfilePhone" runat="server" ControlToValidate="txtProfilePhone" ValidationExpression="^[0-9]{10}$" ErrorMessage="Enter a valid 10-digit mobile number." CssClass="field-error" Display="Dynamic" ValidationGroup="ProfileGroup" />
                    </div>
                    <div>
                        <label style="display: block; font-size: 13px; font-weight: 600; margin-bottom: 5px; color: #334155;">Age *</label>
                        <asp:TextBox ID="txtProfileAge" runat="server" TextMode="Number" placeholder="e.g. 35" Style="width:100%;padding:9px 12px;border:1px solid #cbd5e1;border-radius:6px;outline:none;box-sizing:border-box;" />
                        <asp:RequiredFieldValidator ID="rfvProfileAge" runat="server" ControlToValidate="txtProfileAge" ErrorMessage="Age is required." CssClass="field-error" Display="Dynamic" ValidationGroup="ProfileGroup" />
                        <asp:RangeValidator ID="rvProfileAge" runat="server" ControlToValidate="txtProfileAge" MinimumValue="1" MaximumValue="120" Type="Integer" ErrorMessage="Age must be between 1 and 120." CssClass="field-error" Display="Dynamic" ValidationGroup="ProfileGroup" />
                    </div>
                </div>

                <div style="margin-bottom: 20px;">
                    <label style="display: block; font-size: 13px; font-weight: 600; margin-bottom: 5px; color: #334155;">Role</label>
                    <asp:DropDownList ID="ddlProfileRole" runat="server" Style="width:100%;padding:9px 12px;border:1px solid #cbd5e1;border-radius:6px;outline:none;background:#fff;box-sizing:border-box;">
                        <asp:ListItem Value="Citizen">Citizen</asp:ListItem>
                        <asp:ListItem Value="Student">Student</asp:ListItem>
                        <asp:ListItem Value="Officer">Officer</asp:ListItem>
                        <asp:ListItem Value="Peopel">Peopel</asp:ListItem>
                        <asp:ListItem Value="Other">Other</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div>
                    <asp:Button ID="btnSaveProfile" runat="server" Text="Save Profile Changes" OnClick="btnSaveProfile_Click" ValidationGroup="ProfileGroup" Style="border:none;cursor:pointer;background:#1e6fd8;color:#fff;padding:10px 22px;border-radius:8px;font-size:14px;font-weight:600;" />
                </div>
            </div>
        </main>
    </div>
</div>

<script type="text/javascript">
    function validateProfileEmail(source, args) {
        var email = (args.Value || "").trim();
        if (email === "") {
            source.errormessage = "Email address is required.";
            args.IsValid = false;
            return;
        }
        var emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
        if (!emailPattern.test(email)) {
            source.errormessage = "Please enter a valid email address.";
            args.IsValid = false;
            return;
        }
        args.IsValid = true;
    }

    (function () {
        var nameElem = document.getElementById('profileName');
        var emailElem = document.getElementById('profileEmail');
        var dbName = (nameElem ? nameElem.textContent : '').trim() || 'Citizen';
        var dbEmail = (emailElem ? emailElem.textContent : '').trim().toLowerCase();

        setDefaultAvatar(dbName);

        try {
            var profile = JSON.parse(localStorage.getItem('oneGovernmentProfile') || 'null');

            // If localStorage is empty or belongs to a different email, synchronize with current database user
            if (!profile || !profile.email || (dbEmail && profile.email.toLowerCase() !== dbEmail)) {
                profile = {
                    name: dbName,
                    email: dbEmail,
                    mobile: (document.getElementById('detailMobile') ? document.getElementById('detailMobile').textContent : '').trim(),
                    age: (document.getElementById('detailAge') ? document.getElementById('detailAge').textContent : '').trim(),
                    role: (document.getElementById('detailRole') ? document.getElementById('detailRole').textContent : '').trim(),
                    category: 'General',
                    photo: ''
                };
                localStorage.setItem('oneGovernmentProfile', JSON.stringify(profile));
            }

            if (profile.photo) {
                var image = document.getElementById('profilePhotoPreview');
                image.src = profile.photo;
                image.hidden = false;
                document.getElementById('profileAvatarFallback').hidden = true;
                if (typeof window.syncHeaderProfileAvatar === 'function') {
                    window.syncHeaderProfileAvatar(profile.photo);
                }
            } else {
                setDefaultAvatar(profile.name || dbName);
                if (typeof window.syncHeaderProfileAvatar === 'function') {
                    window.syncHeaderProfileAvatar('');
                }
            }
        } catch (error) {
            console.error("Profile sync error:", error);
        }
    })();

    function setProfileText(id, value) {
        var element = document.getElementById(id);
        if (element) element.textContent = value;
    }

    function formatGender(value) {
        if (!value) return '';
        if (value === 'prefer-not') return 'Prefer not to say';
        return value.charAt(0).toUpperCase() + value.slice(1);
    }

    function setDefaultAvatar(name) {
        var fallback = document.getElementById('profileAvatarFallback');
        if (!fallback) return;

        name = (name || 'Guest User').trim() || 'Guest User';
        var words = name.split(/\s+/).filter(Boolean);
        var initials = words.length > 1
            ? words[0].charAt(0) + words[words.length - 1].charAt(0)
            : words[0].substring(0, 2);
        var palette = [
            ['#dbeafe', '#1e40af'],
            ['#dcfce7', '#166534'],
            ['#fef3c7', '#92400e'],
            ['#fce7f3', '#9d174d'],
            ['#e0e7ff', '#3730a3']
        ];
        var colorIndex = 0;
        for (var index = 0; index < name.length; index++) {
            colorIndex = (colorIndex + name.charCodeAt(index)) % palette.length;
        }

        fallback.textContent = initials.toUpperCase();
        fallback.style.backgroundColor = palette[colorIndex][0];
        fallback.style.color = palette[colorIndex][1];
    }

    function handleProfilePhotoChange(event) {
        var file = event.target.files && event.target.files[0];
        if (!file) return;

        if (!file.type || !file.type.match(/^image\//)) {
            alert("Please choose a valid image file (JPG, PNG, WebP).");
            return;
        }

        var reader = new FileReader();
        reader.onload = function (e) {
            var img = new Image();
            img.onload = function () {
                var cropSize = Math.min(img.naturalWidth || img.width, img.naturalHeight || img.height);
                var cropX = ((img.naturalWidth || img.width) - cropSize) / 2;
                var cropY = ((img.naturalHeight || img.height) - cropSize) / 2;
                var canvas = document.createElement("canvas");
                canvas.width = 256;
                canvas.height = 256;
                var ctx = canvas.getContext("2d");
                ctx.drawImage(img, cropX, cropY, cropSize, cropSize, 0, 0, 256, 256);
                var photoData = canvas.toDataURL("image/jpeg", 0.85);

                // Update Profile page preview
                var previewImg = document.getElementById('profilePhotoPreview');
                var fallback = document.getElementById('profileAvatarFallback');
                if (previewImg) {
                    previewImg.src = photoData;
                    previewImg.hidden = false;
                }
                if (fallback) {
                    fallback.hidden = true;
                }

                // Update localStorage
                try {
                    var profile = JSON.parse(localStorage.getItem('oneGovernmentProfile') || '{}') || {};
                    profile.photo = photoData;
                    localStorage.setItem('oneGovernmentProfile', JSON.stringify(profile));
                } catch (err) {
                    console.error("Failed to save profile photo:", err);
                }

                // Immediately sync header avatar
                if (typeof window.syncHeaderProfileAvatar === 'function') {
                    window.syncHeaderProfileAvatar(photoData);
                }
                event.target.value = "";
            };
            img.onerror = function () {
                alert("This image could not be loaded.");
                event.target.value = "";
            };
            img.src = e.target.result;
        };
        reader.readAsDataURL(file);
    }
</script>
</asp:Content>
