<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="OneGovernment.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .contact-container {
            max-width: 1050px;
            margin: 0 auto;
            padding: 24px 20px 48px;
            box-sizing: border-box;
        }

        .contact-header {
            margin-bottom: 28px;
        }

        .contact-header h1 {
            font-size: 26px;
            font-weight: 700;
            color: #0f172a;
            margin: 0 0 6px;
        }

        .contact-header p {
            font-size: 14.5px;
            color: #64748b;
            margin: 0;
        }

        .contact-grid {
            display: grid;
            grid-template-columns: 1fr 1.6fr;
            gap: 28px;
            align-items: start;
        }

        /* Left Info Cards */
        .contact-info-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .contact-info-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 18px 20px;
            box-shadow: 0 2px 6px rgba(15, 23, 42, 0.03);
            display: flex;
            align-items: flex-start;
            gap: 14px;
        }

        .contact-icon-box {
            width: 42px;
            height: 42px;
            border-radius: 10px;
            background: #eff6ff;
            color: #2563eb;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .contact-icon-box svg {
            width: 20px;
            height: 20px;
        }

        .contact-info-content h3 {
            font-size: 15px;
            font-weight: 600;
            color: #0f172a;
            margin: 0 0 4px;
        }

        .contact-info-content p {
            font-size: 13.5px;
            color: #475569;
            margin: 0 0 4px;
            line-height: 1.5;
        }

        .contact-info-content a {
            color: #2563eb;
            text-decoration: none;
            font-weight: 500;
        }

        .contact-info-content a:hover {
            text-decoration: underline;
        }

        .contact-info-content small {
            display: block;
            color: #94a3b8;
            font-size: 12px;
        }

        /* Right Form Panel */
        .contact-form-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 26px 28px;
            box-shadow: 0 2px 6px rgba(15, 23, 42, 0.03);
        }

        .contact-form-card h2 {
            font-size: 19px;
            font-weight: 600;
            color: #0f172a;
            margin: 0 0 4px;
        }

        .contact-form-card .form-subtitle {
            font-size: 13.5px;
            color: #64748b;
            margin: 0 0 20px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 16px;
        }

        .form-label {
            font-size: 13px;
            font-weight: 600;
            color: #334155;
        }

        .form-label .req {
            color: #ef4444;
        }

        .form-control {
            width: 100%;
            height: 42px;
            padding: 0 14px;
            font-size: 14px;
            border: 1.5px solid #cbd5e1;
            border-radius: 8px;
            background: #ffffff;
            color: #0f172a;
            box-sizing: border-box;
            outline: none;
            transition: border-color 0.15s ease, box-shadow 0.15s ease;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
        }

        textarea.form-control {
            height: 110px;
            padding: 10px 14px;
            resize: vertical;
        }

        .val-error {
            color: #ef4444;
            font-size: 12px;
            margin-top: 2px;
        }

        .alert-box {
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            line-height: 1.5;
        }

        .alert-success {
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            color: #065f46;
        }

        .alert-danger {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #991b1b;
        }

        .btn-submit {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            background: #2563eb;
            color: #ffffff;
            font-size: 14px;
            font-weight: 600;
            padding: 11px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.15s ease, transform 0.1s ease;
        }

        .btn-submit:hover {
            background: #1d4ed8;
            transform: translateY(-1px);
        }

        @media (max-width: 840px) {
            .contact-grid {
                grid-template-columns: 1fr;
            }
            .form-row {
                grid-template-columns: 1fr;
            }
        }
    </style>

    <div class="contact-container">
        <!-- Page Header -->
        <div class="contact-header">
            <h1>Contact Us</h1>
            <p>Reach out to the One Government Citizen Assistance &amp; Help Desk team.</p>
        </div>

        <div class="contact-grid">
            <!-- Left: Contact Information Cards -->
            <div class="contact-info-list">
                <!-- Phone Support -->
                <div class="contact-info-card">
                    <div class="contact-icon-box">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path>
                        </svg>
                    </div>
                    <div class="contact-info-content">
                        <h3>Helpline &amp; Toll-Free</h3>
                        <p><a href="tel:1800114000">1800-11-4000</a> (Toll-Free)</p>
                        <p><a href="tel:+911123380000">+91 11 2338 0000</a></p>
                        <small>Available Mon - Sat: 9:00 AM - 6:00 PM</small>
                    </div>
                </div>

                <!-- Email Support -->
                <div class="contact-info-card">
                    <div class="contact-icon-box">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
                            <polyline points="22,6 12,13 2,6"></polyline>
                        </svg>
                    </div>
                    <div class="contact-info-content">
                        <h3>Email Support</h3>
                        <p><a href="mailto:support@onegovernment.gov.in">support@onegovernment.gov.in</a></p>
                        <p><a href="mailto:helpdesk@onegovernment.gov.in">helpdesk@onegovernment.gov.in</a></p>
                        <small>Average response time: within 24 hours</small>
                    </div>
                </div>

                <!-- Office Location -->
                <div class="contact-info-card">
                    <div class="contact-icon-box">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path>
                            <circle cx="12" cy="10" r="3"></circle>
                        </svg>
                    </div>
                    <div class="contact-info-content">
                        <h3>Central Office</h3>
                        <p>One Government National Center</p>
                        <p>Central Secretariat, New Delhi - 110001</p>
                        <small>National Informatics Centre (NIC) Hub</small>
                    </div>
                </div>
            </div>

            <!-- Right: Contact & Inquiry Form -->
            <div class="contact-form-card">
                <h2>Send Us a Message</h2>
                <p class="form-subtitle">Fill in the form below and our support officer will get back to you.</p>

                <!-- Status Alert -->
                <asp:Panel ID="pnlContactAlert" runat="server" Visible="false">
                    <asp:Literal ID="litContactAlert" runat="server" />
                </asp:Panel>

                <!-- Full Name & Email -->
                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="<%= txtCitizenName.ClientID %>">Full Name <span class="req">*</span></label>
                        <asp:TextBox ID="txtCitizenName" runat="server" CssClass="form-control" placeholder="Enter your full name" />
                        <asp:RequiredFieldValidator ID="rfvCitizenName" runat="server" ControlToValidate="txtCitizenName"
                            ErrorMessage="Full name is required." CssClass="val-error" Display="Dynamic" ValidationGroup="ContactGroup" />
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="<%= txtCitizenEmail.ClientID %>">Email Address <span class="req">*</span></label>
                        <asp:TextBox ID="txtCitizenEmail" runat="server" TextMode="Email" CssClass="form-control" placeholder="name@example.com" />
                        <asp:RequiredFieldValidator ID="rfvCitizenEmail" runat="server" ControlToValidate="txtCitizenEmail"
                            ErrorMessage="Email address is required." CssClass="val-error" Display="Dynamic" ValidationGroup="ContactGroup" />
                    </div>
                </div>

                <!-- Phone & Department -->
                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="<%= txtCitizenPhone.ClientID %>">Phone Number</label>
                        <asp:TextBox ID="txtCitizenPhone" runat="server" CssClass="form-control" placeholder="e.g. 9876543210" />
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="<%= ddlDepartment.ClientID %>">Department / Service</label>
                        <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control">
                            <asp:ListItem Text="General Support" Value="General" Selected="True" />
                            <asp:ListItem Text="Aadhaar &amp; Identity" Value="Aadhaar" />
                            <asp:ListItem Text="Passport &amp; Visa" Value="Passport" />
                            <asp:ListItem Text="Police &amp; Verification" Value="Police" />
                            <asp:ListItem Text="RTO &amp; Driving Licence" Value="RTO" />
                            <asp:ListItem Text="Income Tax &amp; PAN" Value="IncomeTax" />
                            <asp:ListItem Text="Electricity &amp; Utilities" Value="Electricity" />
                            <asp:ListItem Text="Health Services &amp; Ayushman" Value="Health" />
                            <asp:ListItem Text="Agriculture &amp; Farmer Schemes" Value="Agriculture" />
                            <asp:ListItem Text="Colleges &amp; Universities" Value="Colleges" />
                            <asp:ListItem Text="Other Services" Value="Other" />
                        </asp:DropDownList>
                    </div>
                </div>

                <!-- Subject -->
                <div class="form-group full-width">
                    <label class="form-label" for="<%= txtCitizenSubject.ClientID %>">Subject <span class="req">*</span></label>
                    <asp:TextBox ID="txtCitizenSubject" runat="server" CssClass="form-control" placeholder="Brief summary of your inquiry" />
                    <asp:RequiredFieldValidator ID="rfvCitizenSubject" runat="server" ControlToValidate="txtCitizenSubject"
                        ErrorMessage="Subject is required." CssClass="val-error" Display="Dynamic" ValidationGroup="ContactGroup" />
                </div>

                <!-- Message -->
                <div class="form-group full-width">
                    <label class="form-label" for="<%= txtCitizenMessage.ClientID %>">Your Message <span class="req">*</span></label>
                    <asp:TextBox ID="txtCitizenMessage" runat="server" TextMode="MultiLine" CssClass="form-control" placeholder="Describe your question or issue in detail..." />
                    <asp:RequiredFieldValidator ID="rfvCitizenMessage" runat="server" ControlToValidate="txtCitizenMessage"
                        ErrorMessage="Message cannot be blank." CssClass="val-error" Display="Dynamic" ValidationGroup="ContactGroup" />
                </div>

                <!-- Submit Button -->
                <asp:Button ID="btnSubmitInquiry" runat="server" Text="Submit Inquiry" CssClass="btn-submit"
                    ValidationGroup="ContactGroup" OnClick="btnSubmitInquiry_Click" />
            </div>
        </div>
    </div>
</asp:Content>
