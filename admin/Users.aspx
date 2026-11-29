<%@ Page Title="Users Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
    CodeFile="Users.aspx.cs" Inherits="OneGovernment.Admin.Users" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <div class="page-top-row">
            <h1 class="page-heading" style="margin-bottom:0;">Users Management</h1>
            <button type="button" class="btn btn-primary" onclick="openCreateUserModal()">+ Add User</button>
            <asp:Button ID="btnOpenAddUser" runat="server" Text="+ Add User" CssClass="btn btn-primary" style="display:none;" OnClick="btnOpenAddUser_Click" />
        </div>

        <div class="card">
            <div class="table-controls">
                <div class="search-group">
                    <div class="search-wrap">
                        <svg viewBox="0 0 24 24">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                        <input type="text" id="userSearchInput" placeholder="Search users..."
                            onkeyup="filterTableRows('userSearchInput', 'usersTable')" />
                    </div>
                    <select id="userRoleFilter" class="filter-select"
                        onchange="filterTableDropdown('userRoleFilter', 'usersTable', 3)">
                        <option value="all">All Roles</option>
                        <option value="Admin">Admin</option>
                        <option value="Officer">Officer</option>
                        <option value="Citizen">Citizen</option>
                        <option value="Student">Student</option>
                    </select>
                </div>
            </div>

            <div class="table-wrap">
                <table class="data-table" id="usersTable">
                    <thead>
                        <tr>
                            <th>User ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td class="td-id">
                                        #USR-<%# Eval("UserId") %>
                                    </td>
                                    <td class="td-bold">
                                        <%# Eval("Name") %>
                                    </td>
                                    <td>
                                        <%# Eval("Email") %>
                                    </td>
                                    <td>
                                        <%# Eval("Role") %>
                                    </td>
                                    <td>
                                        <span class='badge badge-<%# Eval("Status").ToString().ToLower() %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </td>
                                    <td>
                                        <div class="action-icons">
                                            <asp:LinkButton ID="btnEdit" runat="server" CssClass="icon-btn edit" ToolTip="Edit"
                                                CommandName="EditUser" CommandArgument='<%# Eval("UserId") %>'>
                                                <svg viewBox="0 0 24 24">
                                                    <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                                </svg>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnDelete" runat="server" CssClass="icon-btn del" ToolTip="Delete"
                                                CommandName="DeleteUser" CommandArgument='<%# Eval("UserId") %>'
                                                OnClientClick="return confirm('Are you sure you want to permanently delete this user?');">
                                                <svg viewBox="0 0 24 24">
                                                    <polyline points="3 6 5 6 21 6"></polyline>
                                                    <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                                    <line x1="10" y1="11" x2="10" y2="17"></line>
                                                    <line x1="14" y1="11" x2="14" y2="17"></line>
                                                </svg>
                                            </asp:LinkButton>
                                        </div>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>

                <div class="table-footer">
                    <span>Active records connected live to OneGovernment database</span>
                </div>
            </div>
        </div>

        <!-- Add/Edit User Modal -->
        <div class="modal-bg" id="addUserModal">
            <div class="modal-box">
                <div class="modal-head">
                    <h3 id="userModalTitle" runat="server">Add New User</h3>
                    <button type="button" class="modal-close" onclick="closeAdminModal('addUserModal')">&times;</button>
                </div>
                <asp:HiddenField ID="hdnModalUserId" runat="server" Value="" />
                <div class="form-group">
                    <label>Full Name *</label>
                    <asp:TextBox ID="txtModalUserName" runat="server" placeholder="e.g. Ramesh Patel" />
                </div>
                <div class="form-group">
                    <label>Email Address *</label>
                    <asp:TextBox ID="txtModalUserEmail" runat="server" placeholder="ramesh@gmail.com" />
                </div>
                <div class="form-group">
                    <label>Phone Number</label>
                    <asp:TextBox ID="txtModalUserPhone" runat="server" placeholder="e.g. 9876543210" />
                </div>
                <div class="form-group">
                    <label>Password <span id="pwdHint" style="font-size:0.8rem; color:#64748b; font-weight:normal;">(Default: Password123!)</span></label>
                    <asp:TextBox ID="txtModalUserPassword" runat="server" TextMode="Password" placeholder="Enter password (optional)" />
                </div>
                <div class="form-group">
                    <label>Role</label>
                    <asp:DropDownList ID="ddlModalUserRole" runat="server">
                        <asp:ListItem Value="Citizen">Citizen</asp:ListItem>
                        <asp:ListItem Value="Admin">Admin</asp:ListItem>
                        <asp:ListItem Value="Officer">Officer</asp:ListItem>
                        <asp:ListItem Value="Student">Student</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <asp:DropDownList ID="ddlModalUserStatus" runat="server">
                        <asp:ListItem Value="Active">Active</asp:ListItem>
                        <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="modal-foot">
                    <button type="button" class="btn btn-outline" onclick="closeAdminModal('addUserModal')">Cancel</button>
                    <asp:Button ID="btnSaveUser" runat="server" CssClass="btn btn-primary" Text="Save User" OnClick="btnSaveUser_Click" />
                </div>
            </div>
        </div>
    </asp:Content>

    <asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
        <script type="text/javascript">
            function openCreateUserModal() {
                var hdn = document.getElementById('<%= hdnModalUserId.ClientID %>');
                var title = document.getElementById('<%= userModalTitle.ClientID %>');
                var name = document.getElementById('<%= txtModalUserName.ClientID %>');
                var email = document.getElementById('<%= txtModalUserEmail.ClientID %>');
                var phone = document.getElementById('<%= txtModalUserPhone.ClientID %>');
                var pwd = document.getElementById('<%= txtModalUserPassword.ClientID %>');
                var role = document.getElementById('<%= ddlModalUserRole.ClientID %>');
                var status = document.getElementById('<%= ddlModalUserStatus.ClientID %>');

                if (hdn) hdn.value = '';
                if (title) title.innerText = 'Add New User';
                if (name) name.value = '';
                if (email) email.value = '';
                if (phone) phone.value = '';
                if (pwd) pwd.value = '';
                if (role) role.value = 'Citizen';
                if (status) status.value = 'Active';

                var hint = document.getElementById('pwdHint');
                if (hint) hint.innerText = '(Default: Password123!)';

                openAdminModal('addUserModal');
            }
        </script>
    </asp:Content>
