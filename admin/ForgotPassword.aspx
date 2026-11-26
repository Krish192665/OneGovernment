<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="OneGovernment.Admin.ForgotPassword" %>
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
        .login-input-wrap { position: relative; }
        .login-input-wrap svg.icon-left { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); width: 17px; height: 17px; stroke: #9ca3af; stroke-width: 2; fill: none; }
        .login-input-wrap input { width: 100%; padding: 11px 40px; font-size: 14px; border: 1px solid #d1d5db; border-radius: var(--radius); outline: none; }
        .login-input-wrap input:focus { border-color: var(--primary); box-shadow: 0 0 0 3px rgba(37,99,235,0.12); }
        .login-btn { width: 100%; padding: 12px; font-size: 14px; }
        .login-footer-copy { margin-top: 24px; font-size: 12.5px; color: var(--text-muted); text-align: center; }
    </style>
</head>
<body class="login-body">
    <form id="adminForgotForm" runat="server">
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

            <asp:Panel ID="pnlForgotAlert" runat="server" Visible="false" CssClass="admin-toast ok" Style="position:static;margin-bottom:16px;">
                <asp:Literal ID="litForgotAlert" runat="server" />
            </asp:Panel>

            <div style="text-align:left;">
                <div class="form-group">
                    <label for="txtResetEmail">Email Address</label>
                    <div class="login-input-wrap">
                        <svg class="icon-left" viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                        <asp:TextBox ID="txtResetEmail" runat="server" Text="admin@onegovernment.gov.in" />
                    </div>
                </div>

                <div style="margin-bottom:20px;">
                    <a href="Login.aspx" style="color:var(--primary);font-weight:500;">&larr; Back to Login</a>
                </div>

                <asp:Button ID="btnSendReset" runat="server" Text="Send Reset Link" CssClass="btn btn-primary login-btn" OnClick="btnSendReset_Click" />
            </div>

            <p class="login-footer-copy">&copy; 2025 One Government. All rights reserved.</p>
        </div>
    </form>
</body>
</html>
