<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="OneGovernment.Register" ResponseEncoding="utf-8" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Register | One Government</title>
    <link href="Content/government.css" rel="stylesheet" />
    <link href="~/Styles/site.css" rel="stylesheet" />
    <script type="text/javascript">
        function validateEmail(source, args) {
            var email = (args.Value || "").trim();
            if (email === "") {
                source.errormessage = "Email is required.";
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

        function togglePassword(inputId, btn) {
            var input = document.getElementById(inputId);
            if (!input) return;
            if (input.type === "password") {
                input.type = "text";
                btn.innerHTML = '<svg style="width:18px;height:18px;" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l18 18"></path></svg>';
            } else {
                input.type = "password";
                btn.innerHTML = '<svg style="width:18px;height:18px;" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path></svg>';
            }
        }
    </script>
</head>
<body class="auth-page-wrapper">
    <form id="registerForm" runat="server" defaultbutton="RegisterButton">
        <asp:ScriptManager runat="server" />
        <!-- Brand Header -->
        <header class="auth-header">
            <a class="portal-brand" href="Login.aspx">
                <div class="portal-brand-logo">
                    <svg viewBox="0 0 24 24" fill="currentColor">
                        <path d="M12 1L2 6v2h20V6L12 1zm0 3.2L18.4 6H5.6L12 4.2zM4 10v9h3v-9H4zm6 0v9h4v-9h-4zm7 0v9h3v-9h-3zM2 21v2h20v-2H2z" />
                    </svg>
                </div>
                <div class="portal-brand-text">
                    <strong>One Government</strong>
                    <small>All Government Services, One Platform</small>
                </div>
            </a>
        </header>

        <!-- Main Auth Container -->
        <div class="auth-container">
            <div class="auth-card">
                <h1 class="auth-title">Register</h1>
                <p class="auth-subtitle">Create your One Government citizen account</p>

                <asp:Label ID="StatusLabel" runat="server" EnableViewState="false" />

                <div class="form-group">
                    <label for="NameTextBox">Full Name</label>
                    <asp:TextBox ID="NameTextBox" runat="server" CssClass="form-input" placeholder="e.g. Ramesh Pande" />
                    <asp:RequiredFieldValidator ID="NameRequired" runat="server" ControlToValidate="NameTextBox" ErrorMessage="Full name is required." CssClass="field-error" Display="Dynamic" ValidationGroup="RegisterGroup" />
                </div>

                <div class="form-group">
                    <label for="EmailTextBox">Email</label>
                    <asp:TextBox ID="EmailTextBox" runat="server" CssClass="form-input" placeholder="e.g. ramesh.pande@gmail.com" />
                    <asp:CustomValidator ID="EmailCustomValidator" runat="server"
                        ControlToValidate="EmailTextBox"
                        ClientValidationFunction="validateEmail"
                        OnServerValidate="EmailCustomValidator_ServerValidate"
                        ErrorMessage="Please enter a valid email address."
                        CssClass="field-error"
                        Display="Dynamic"
                        ValidationGroup="RegisterGroup"
                        ValidateEmptyText="true" />
                </div>

                <div class="form-group">
                    <label for="PhoneTextBox">Mobile Number</label>
                    <asp:TextBox ID="PhoneTextBox" runat="server" CssClass="form-input" placeholder="e.g. 9876543210" MaxLength="10" />
                    <asp:RequiredFieldValidator ID="PhoneRequired" runat="server" ControlToValidate="PhoneTextBox" ErrorMessage="Mobile number is required." CssClass="field-error" Display="Dynamic" ValidationGroup="RegisterGroup" />
                    <asp:RegularExpressionValidator ID="PhoneRegex" runat="server" ControlToValidate="PhoneTextBox" ValidationExpression="^[0-9]{10}$" ErrorMessage="Enter a valid 10-digit mobile number." CssClass="field-error" Display="Dynamic" ValidationGroup="RegisterGroup" />
                </div>

                <div class="form-group">
                    <label for="PasswordTextBox">Password</label>
                    <div style="position: relative;">
                        <asp:TextBox ID="PasswordTextBox" runat="server" CssClass="form-input" TextMode="Password" placeholder="Create password" style="padding-right: 44px;" ClientIDMode="Static" />
                        <button type="button" onclick="togglePassword('PasswordTextBox', this)" style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); background: none; border: none; cursor: pointer; color: #64748b; padding: 4px; display: flex; align-items: center;" title="Show/Hide Password">
                            <svg style="width:18px;height:18px;" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path></svg>
                        </button>
                    </div>
                    <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="PasswordTextBox" ErrorMessage="Password is required." CssClass="field-error" Display="Dynamic" ValidationGroup="RegisterGroup" />
                </div>

                <div class="form-group">
                    <label for="ConfirmPasswordTextBox">Confirm Password</label>
                    <div style="position: relative;">
                        <asp:TextBox ID="ConfirmPasswordTextBox" runat="server" CssClass="form-input" TextMode="Password" placeholder="Confirm password" style="padding-right: 44px;" ClientIDMode="Static" />
                        <button type="button" onclick="togglePassword('ConfirmPasswordTextBox', this)" style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); background: none; border: none; cursor: pointer; color: #64748b; padding: 4px; display: flex; align-items: center;" title="Show/Hide Password">
                            <svg style="width:18px;height:18px;" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path></svg>
                        </button>
                    </div>
                    <asp:RequiredFieldValidator ID="ConfirmPasswordRequired" runat="server" ControlToValidate="ConfirmPasswordTextBox" ErrorMessage="Please confirm your password." CssClass="field-error" Display="Dynamic" ValidationGroup="RegisterGroup" />
                    <asp:CompareValidator ID="PasswordCompare" runat="server" ControlToCompare="PasswordTextBox" ControlToValidate="ConfirmPasswordTextBox" ErrorMessage="Passwords do not match." CssClass="field-error" Display="Dynamic" Operator="Equal" Type="String" ValidationGroup="RegisterGroup" />
                </div>

                <div class="form-group">
                    <label for="AgeTextBox">Age</label>
                    <asp:TextBox ID="AgeTextBox" runat="server" CssClass="form-input" placeholder="e.g. 30" />
                    <asp:RequiredFieldValidator ID="AgeRequired" runat="server" ControlToValidate="AgeTextBox" ErrorMessage="Age is required." CssClass="field-error" Display="Dynamic" ValidationGroup="RegisterGroup" />
                    <asp:RangeValidator ID="AgeRange" runat="server" ControlToValidate="AgeTextBox" ErrorMessage="Enter a valid age between 1 and 120." CssClass="field-error" MinimumValue="1" MaximumValue="120" Type="Integer" Display="Dynamic" ValidationGroup="RegisterGroup" />
                </div>

                <div class="form-group">
                    <label for="RoleDropDown">Role</label>
                    <asp:DropDownList ID="RoleDropDown" runat="server" CssClass="form-input">
                        <asp:ListItem Value="">Select a role</asp:ListItem>
                        <asp:ListItem Value="Citizen">Citizen</asp:ListItem>
                        <asp:ListItem Value="Student">Student</asp:ListItem>
                        <asp:ListItem Value="Peopel">Peopel</asp:ListItem>
                        <asp:ListItem Value="Officer">Officer</asp:ListItem>
                        <asp:ListItem Value="Other">Other</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RoleRequired" runat="server" ControlToValidate="RoleDropDown" InitialValue="" ErrorMessage="Please select a role." CssClass="field-error" Display="Dynamic" ValidationGroup="RegisterGroup" />
                </div>

                <asp:Button ID="RegisterButton" runat="server" Text="Register" CssClass="btn-auth-submit" OnClick="RegisterButton_Click" ValidationGroup="RegisterGroup" />

                <div class="auth-footer-text">
                    Already have an account? <a href="Login.aspx" class="auth-link">Login</a>
                </div>
            </div>

        </div>
    </form>
</body>
</html>
