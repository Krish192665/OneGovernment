<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="OneGovernment.Admin.ForgotPassword" ResponseEncoding="utf-8" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Forgot Password - One Government Admin</title>
    <link href="css/admin.css" rel="stylesheet" />
    <style>
        .login-body {
            background-color: #f1f5f9;
            min-height: 100vh;
            display: flex; align-items: center; justify-content: center;
            padding: 24px;
        }
        .login-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.04);
            width: 100%; max-width: 440px;
            padding: 40px 36px 36px;
            text-align: center;
        }
        .login-logo-box {
            width: 48px; height: 48px;
            border: 2px solid var(--primary);
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            color: var(--primary); margin: 0 auto 12px;
        }
        .login-brand-title { font-size: 20px; font-weight: 700; color: var(--text-primary); }
        .login-brand-sub { font-size: 10.5px; font-weight: 700; letter-spacing: 0.1em; color: var(--text-muted); text-transform: uppercase; margin-top: 2px; margin-bottom: 22px; }
        .login-welcome-title { font-size: 19px; font-weight: 700; color: var(--text-primary); }
        .login-welcome-sub { font-size: 13px; color: var(--text-muted); margin-top: 4px; margin-bottom: 24px; }
        .form-group { margin-bottom: 18px; text-align: left; }
        .form-group label { display: block; font-size: 13.5px; font-weight: 600; color: var(--text-secondary); margin-bottom: 6px; }
        .login-input-wrap { position: relative; }
        .login-input-wrap svg.icon-left { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); width: 17px; height: 17px; stroke: #9ca3af; stroke-width: 2; fill: none; pointer-events: none; }
        .login-input-wrap input { width: 100%; padding: 11px 40px; font-size: 14px; border: 1px solid #d1d5db; border-radius: var(--radius); outline: none; transition: border-color 0.2s, box-shadow 0.2s; box-sizing: border-box; }
        .login-input-wrap input:focus { border-color: var(--primary); box-shadow: 0 0 0 3px rgba(37,99,235,0.12); }
        .field-error { display: block; margin-top: 6px; color: #dc2626; font-size: 12.5px; font-weight: 500; text-align: left; }
        .login-btn { width: 100%; padding: 12px; font-size: 14px; font-weight: 600; cursor: pointer; }
        .login-footer-copy { margin-top: 24px; font-size: 12.5px; color: var(--text-muted); text-align: center; }
        .back-link { display: inline-flex; align-items: center; gap: 6px; color: var(--primary); text-decoration: none; font-size: 13px; font-weight: 500; }
        .back-link:hover { text-decoration: underline; }
        .admin-toast-box {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13px;
            line-height: 1.5;
            text-align: left;
            margin-bottom: 18px;
        }
        .admin-toast-box.ok {
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            color: #065f46;
        }
        .admin-toast-box.err {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #991b1b;
        }
    </style>
    <script type="text/javascript">
        function validateAdminResetEmail(source, args) {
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
    <form id="adminForgotForm" runat="server" defaultbutton="btnSendReset">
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

            <h2 class="login-welcome-title">Reset Password</h2>
            <p class="login-welcome-sub">Enter your email address to receive password instructions</p>

            <asp:Panel ID="pnlForgotAlert" runat="server" Visible="false" CssClass="admin-toast-box ok">
                <asp:Literal ID="litForgotAlert" runat="server" />
            </asp:Panel>

            <div>
                <div class="form-group">
                    <label for="txtResetEmail">Email Address</label>
                    <div class="login-input-wrap">
                        <svg class="icon-left" viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                        <asp:TextBox ID="txtResetEmail" runat="server" placeholder="e.g. admin@onegovernment.gov.in" />
                    </div>
                    <asp:CustomValidator ID="cvResetEmail" runat="server" 
                        ControlToValidate="txtResetEmail" 
                        ClientValidationFunction="validateAdminResetEmail" 
                        OnServerValidate="cvResetEmail_ServerValidate" 
                        ErrorMessage="Please enter a valid email address." 
                        CssClass="field-error" 
                        Display="Dynamic" 
                        ValidationGroup="AdminForgotGroup" 
                        ValidateEmptyText="true" />
                </div>

                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:20px; font-size:13px;">
                    <a href="Login.aspx" class="back-link">&#8592; Back to Admin Login</a>
                    <a href="../ForgotPassword.aspx" class="back-link" style="color:var(--text-muted);">Citizen Reset?</a>
                </div>

                <asp:Button ID="btnSendReset" runat="server" Text="Send Reset Link" CssClass="btn btn-primary login-btn" OnClick="btnSendReset_Click" ValidationGroup="AdminForgotGroup" />
            </div>

            <p class="login-footer-copy">&copy; 2025 One Government. All rights reserved.</p>
        </div>
    </form>
</body>
</html>