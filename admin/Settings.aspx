<%@ Page Title="Settings" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="Settings.aspx.cs" Inherits="OneGovernment.Admin.AdminSettings" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .settings-container-grid {
            display: grid;
            grid-template-columns: 240px 1fr;
            gap: 32px;
            align-items: start;
        }
        .settings-nav-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            padding: 10px;
            display: flex;
            flex-direction: column;
            gap: 4px;
            box-shadow: var(--shadow);
        }
        .settings-tab-link {
            padding: 10px 16px;
            border-radius: var(--radius);
            font-size: 14px;
            font-weight: 500;
            color: var(--text-secondary);
            border: none;
            background: transparent;
            text-align: left;
            width: 100%;
            cursor: pointer;
            transition: all 0.15s ease;
        }
        .settings-tab-link:hover {
            background: var(--border-light);
            color: var(--text-primary);
        }
        .settings-tab-link.active {
            background: var(--active-bg);
            color: var(--primary);
            font-weight: 600;
        }
        .settings-form-box {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            padding: 32px;
            box-shadow: var(--shadow);
        }
        .settings-header-area {
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 1px solid var(--border-light);
        }
        .settings-header-area h2 {
            font-size: 18px;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 4px;
        }
        .settings-header-area p {
            font-size: 13px;
            color: var(--text-muted);
        }
        .tab-section {
            display: none;
        }
        .tab-section.active {
            display: block;
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-heading">Settings</h1>

    <!-- 2-Column Settings Layout matching PDF Page 23 exactly -->
    <div class="settings-container-grid">
        <!-- Left Side Navigation: General, Email, Notification, Security, Backup -->
        <div class="settings-nav-card">
            <button type="button" class="settings-tab-link active" onclick="activateSettingTab('general', this)">General</button>
            <button type="button" class="settings-tab-link" onclick="activateSettingTab('email', this)">Email</button>
            <button type="button" class="settings-tab-link" onclick="activateSettingTab('notification', this)">Notification</button>
            <button type="button" class="settings-tab-link" onclick="activateSettingTab('security', this)">Security</button>
            <button type="button" class="settings-tab-link" onclick="activateSettingTab('backup', this)">Backup</button>
        </div>

        <!-- Right Side Form Content matching PDF Page 23 -->
        <div class="settings-form-box">
            <!-- 1. General Settings (PDF Page 23) -->
            <div id="tab-general" class="tab-section active">
                <div class="settings-header-area">
                    <h2>General Settings</h2>
                    <p>Update primary configuration details for the One Government portal.</p>
                </div>

                <div class="form-group">
                    <label for="txtSiteName">Site Name</label>
                    <asp:TextBox ID="txtSiteName" runat="server" Text="One Government" />
                </div>

                <div class="form-group">
                    <label for="txtSystemEmail">System Email Address</label>
                    <asp:TextBox ID="txtSystemEmail" runat="server" Text="portal-admin@gov.in" />
                </div>

                <div class="form-group">
                    <label for="txtHelpdeskPhone">Primary Helpdesk Phone</label>
                    <asp:TextBox ID="txtHelpdeskPhone" runat="server" Text="1800-125-4507" />
                </div>

                <div class="form-group">
                    <label for="txtOfficeAddress">Office Address</label>
                    <asp:TextBox ID="txtOfficeAddress" runat="server" Text="Ministry of Digital Governance, Shanti Path, New Delhi, 110021" />
                </div>

                <asp:Button ID="btnSaveGeneral" runat="server" Text="Save Changes" CssClass="btn btn-primary" OnClick="btnSaveGeneral_Click" Style="margin-top:10px;" />
            </div>

            <!-- 2. Email Settings -->
            <div id="tab-email" class="tab-section">
                <div class="settings-header-area">
                    <h2>Email Configuration</h2>
                    <p>Configure outgoing SMTP server and communication settings.</p>
                </div>
                <div class="form-group">
                    <label>SMTP Host</label>
                    <input type="text" value="smtp.gov.in" />
                </div>
                <div class="form-group">
                    <label>SMTP Port</label>
                    <input type="text" value="587" />
                </div>
                <div class="form-group">
                    <label>Sender Display Name</label>
                    <input type="text" value="One Government System" />
                </div>
                <button type="button" class="btn btn-primary" onclick="showAdminToast('Email settings updated (demo)', 'ok')">Save Email Settings</button>
            </div>

            <!-- 3. Notification Settings -->
            <div id="tab-notification" class="tab-section">
                <div class="settings-header-area">
                    <h2>Notification Preferences</h2>
                    <p>Configure administrative alert and citizen notification channels.</p>
                </div>
                <div class="form-group">
                    <label>SMS Gateway URL</label>
                    <input type="text" value="https://sms.gov.in/api/v2/send" />
                </div>
                <div class="form-group">
                    <label>Email Alerts on New Applications</label>
                    <select>
                        <option selected>Immediate</option>
                        <option>Daily Digest</option>
                        <option>Disabled</option>
                    </select>
                </div>
                <button type="button" class="btn btn-primary" onclick="showAdminToast('Notification settings saved (demo)', 'ok')">Save Preferences</button>
            </div>

            <!-- 4. Security Settings -->
            <div id="tab-security" class="tab-section">
                <div class="settings-header-area">
                    <h2>Security & Access Control</h2>
                    <p>Configure admin session timeout, password complexity, and 2FA policies.</p>
                </div>
                <div class="form-group">
                    <label>Session Timeout (Minutes)</label>
                    <input type="number" value="30" />
                </div>
                <div class="form-group">
                    <label>Two-Factor Authentication (2FA)</label>
                    <select>
                        <option selected>Required for Super Administrators</option>
                        <option>Optional for all</option>
                    </select>
                </div>
                <button type="button" class="btn btn-primary" onclick="showAdminToast('Security policy updated (demo)', 'ok')">Update Security</button>
            </div>

            <!-- 5. Backup Settings -->
            <div id="tab-backup" class="tab-section">
                <div class="settings-header-area">
                    <h2>System Backup & Recovery</h2>
                    <p>View automatic snapshot schedules and create demonstration backups.</p>
                </div>
                <div class="form-group">
                    <label>Automated Backup Frequency</label>
                    <select>
                        <option selected>Every 24 Hours (Midnight)</option>
                        <option>Every 12 Hours</option>
                        <option>Weekly</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Last Backup Created</label>
                    <input type="text" value="26 Nov 2026, 03:00 AM (Status: Healthy)" readonly style="background:#f8fafc;" />
                </div>
                <button type="button" class="btn btn-primary" onclick="showAdminToast('System backup initiated (demo)', 'ok')">Create Snapshot Now</button>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
        function activateSettingTab(tabKey, btnElement) {
            // Hide all tab sections
            document.querySelectorAll('.tab-section').forEach(sec => sec.classList.remove('active'));
            // Remove active style from all buttons
            document.querySelectorAll('.settings-tab-link').forEach(btn => btn.classList.remove('active'));

            // Show selected section
            const targetSection = document.getElementById('tab-' + tabKey);
            if (targetSection) {
                targetSection.classList.add('active');
            }
            // Mark button active
            btnElement.classList.add('active');
            showAdminToast('Switched to ' + tabKey.toUpperCase() + ' configuration', 'ok');
        }
    </script>
</asp:Content>
