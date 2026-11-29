<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="OneGovernment.Admin.Login" ResponseEncoding="utf-8" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Login - One Government</title>
    <link href="css/admin.css" rel="stylesheet" />
    <style>
        .login-body {
            background-color: #f1f5f9;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
        }
        .login-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.04);
            width: 100%;
            max-width: 440px;
            padding: 40px 36px 36px;
            text-align: center;
        }
        .login-logo-box {
            width: 48px; height: 48px;
            border: 2px solid var(--primary);
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            color: var(--primary);
            margin: 0 auto 12px;
        }
        .login-brand-title { font-size: 20px; font-weight: 700; color: var(--text-primary); }
        .login-brand-sub { font-size: 10.5px; font-weight: 700; letter-spacing: 0.1em; color: var(--text-muted); text-transform: uppercase; margin-top: 2px; margin-bottom: 22px; }
        .login-welcome-title { font-size: 19px; font-weight: 700; color: var(--text-primary); }
        .login-welcome-sub { font-size: 13px; color: var(--text-muted); margin-top: 4px; margin-bottom: 24px; }
        .login-form { text-align: left; }
        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; font-size: 13.5px; font-weight: 600; color: var(--text-secondary); margin-bottom: 6px; }
        .login-input-wrap { position: relative; }
        .login-input-wrap svg.icon-left { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); width: 17px; height: 17px; stroke: #9ca3af; stroke-width: 2; fill: none; pointer-events: none; }
        .login-input-wrap input { width: 100%; padding: 11px 40px; font-size: 14px; border: 1px solid #d1d5db; border-radius: var(--radius); outline: none; transition: border-color 0.2s, box-shadow 0.2s; box-sizing: border-box; }
        .login-input-wrap input:focus { border-color: var(--primary); box-shadow: 0 0 0 3px rgba(37,99,235,0.12); }
        .toggle-pwd-btn { position: absolute; right: 12px; top: 50%; transform: translateY(-50%); background: none; border: none; cursor: pointer; color: #9ca3af; display: flex; align-items: center; justify-content: center; padding: 4px; }
        .toggle-pwd-btn:hover { color: var(--primary); }
        .field-error { display: block; margin-top: 6px; color: #dc2626; font-size: 12.5px; font-weight: 500; }
        .login-options-row { display: flex; align-items: center; justify-content: space-between; margin-bottom: 22px; font-size: 13px; }
        .remember-label { display: flex; align-items: center; gap: 8px; cursor: pointer; color: var(--text-secondary); }
        .login-btn { width: 100%; padding: 12px; font-size: 14px; font-weight: 600; cursor: pointer; }
        .login-footer-copy { margin-top: 24px; font-size: 12.5px; color: var(--text-muted); text-align: center; }
        .back-link { display: inline-flex; align-items: center; gap: 6px; margin-top: 16px; color: var(--primary); text-decoration: none; font-size: 13px; font-weight: 500; }
        .back-link:hover { text-decoration: underline; }
    </style>
    <script type="text/javascript">
        function validateAdminEmail(source, args) {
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
    </script>
</head>
<body class="login-body">
    <form id="adminLoginForm" runat="server" defaultbutton="btnAdminLogin">
        <div class="login-card">
            <div class="login-logo-box">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="width:26px;height:26px;">
                    <rect x="4" y="2" width="16" height="20" rx="3"></rect>
                    <circle cx="9" cy="7" r="0.5" fill="currentColor"></circle>
                    <circle cx="12" cy="7" r="0.5" fill="currentColor"></circle>
                    <circle cx="15" cy="7" r="0.5" fill="currentColor"></circle>
                    <circle cx="9" cy="11" r="0.5" fill="currentColor"></circle>
                    <circle cx="12" cy="11" r="0.5" fill="currentColor"></circle>
                    <circle cx="15" cy="11" r="0.5" fill="currentColor"></circle>
                    <circle cx="9" cy="15" r="0.5" fill="currentColor"></circle>
                    <circle cx="12" cy="15" r="0.5" fill="currentColor"></circle>
                    <circle cx="15" cy="15" r="0.5" fill="currentColor"></circle>
                </svg>
            </div>
            <h1 class="login-brand-title">One Government</h1>
            <p class="login-brand-sub">ADMIN PANEL</p>

            <h2 class="login-welcome-title">Welcome Back!</h2>
            <p class="login-welcome-sub">Sign in to manage government workflows</p>

            <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="admin-toast err" Style="position:static;margin-bottom:16px;">
                <asp:Literal ID="litAlertMsg" runat="server" />
            </asp:Panel>

            <div class="login-form">
                <div class="form-group">
                    <label for="txtAdminEmail">Email Address</label>
                    <div class="login-input-wrap">
                        <svg class="icon-left" viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                        <asp:TextBox ID="txtAdminEmail" runat="server" placeholder="e.g. admin@onegovernment.gov.in" />
                    </div>
                    <asp:CustomValidator ID="cvAdminEmail" runat="server" 
                        ControlToValidate="txtAdminEmail" 
                        ClientValidationFunction="validateAdminEmail" 
                        OnServerValidate="cvAdminEmail_ServerValidate" 
                        ErrorMessage="Please enter a valid email address." 
                        CssClass="field-error" 
                        Display="Dynamic" 
                        ValidationGroup="AdminLoginGroup" 
                        ValidateEmptyText="true" />
                </div>

                <div class="form-group">
                    <label for="txtAdminPassword">Password</label>
                    <div class="login-input-wrap">
                        <svg class="icon-left" viewBox="0 0 24 24"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                        <asp:TextBox ID="txtAdminPassword" runat="server" TextMode="Password" placeholder="&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;" />
                        <button type="button" class="toggle-pwd-btn" onclick="togglePasswordVisibility()" title="Show/Hide Password">
                            <svg style="width:18px;height:18px;" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path></svg>
                        </button>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvAdminPassword" runat="server" 
                        ControlToValidate="txtAdminPassword" 
                        ErrorMessage="Password is required." 
                        CssClass="field-error" 
                        Display="Dynamic" 
                        ValidationGroup="AdminLoginGroup" />
                </div>

                <div class="login-options-row">
                    <label class="remember-label">
                        <asp:CheckBox ID="chkRememberMe" runat="server" Checked="true" />
                        <span>Remember me</span>
                    </label>
                    <a href="ForgotPassword.aspx" style="color:var(--primary);font-weight:500;">Forgot Password?</a>
                </div>

                <asp:Button ID="btnAdminLogin" runat="server" Text="Login to Admin Portal" CssClass="btn btn-primary login-btn" OnClick="btnAdminLogin_Click" ValidationGroup="AdminLoginGroup" />
            </div>

            <div style="text-align:center;">
                <a href="../Login.aspx" class="back-link">&#8592; Back to Citizen Login</a>
            </div>

            <p class="login-footer-copy">&copy; 2026 One Government. All rights reserved.</p>
        </div>
    </form>

    <script type="text/javascript">
        function togglePasswordVisibility() {
            var input = document.getElementById('<%= txtAdminPassword.ClientID %>');
            if (input.type === 'password') {
                input.type = 'text';
            } else {
                input.type = 'password';
            }
        }
    </script>
</body>
</html>