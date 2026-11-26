<%@ Page Title="Users Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
    CodeFile="Users.aspx.cs" Inherits="OneGovernment.Admin.Users" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <div class="page-top-row">
            <h1 class="page-heading" style="margin-bottom:0;">Users Management</h1>
            <button type="button" class="btn btn-primary" onclick="openAdminModal('addUserModal')">
                <svg viewBox="0 0 24 24">
                    <path d="M12 4v16m8-8H4"></path>
                </svg>
                <span> Add User</span>
            </button>
        </div>

        <div class="card">
            <!-- Table controls matching PDF Page 20 -->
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
                        <option value="User">User</option>
                    </select>
                </div>
            </div>

            <!-- Table matching PDF Page 20 -->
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
                        <asp:Repeater ID="rptUsers" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="td-id">
                                        <%# Eval("UserId") %>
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
                                            <button type="button" class="icon-btn edit" title="Edit"
                                                onclick="editUser('<%# Eval(" UserId") %>', '<%# Eval("Name") %>', '<%#
                                                        Eval("Email") %>', '<%# Eval("Role") %>')">
                                                            <svg viewBox="0 0 24 24">
                                                                <path
                                                                    d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7">
                                                                </path>
                                                                <path
                                                                    d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z">
                                                                </path>
                                                            </svg>
                                            </button>
                                            <button type="button" class="icon-btn del" title="Delete"
                                                onclick="deleteUserRow(this, '<%# Eval(" UserId") %>')">
                                                <svg viewBox="0 0 24 24">
                                                    <polyline points="3 6 5 6 21 6"></polyline>
                                                    <path
                                                        d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2">
                                                    </path>
                                                    <line x1="10" y1="11" x2="10" y2="17"></line>
                                                    <line x1="14" y1="11" x2="14" y2="17"></line>
                                                </svg>
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>

                <div class="table-footer">
                    <span>Showing 1 to 5 of 24 entries</span>
                    <div class="pagination">
                        <button type="button" class="page-btn" disabled>Previous</button>
                        <button type="button" class="page-btn active">1</button>
                        <button type="button" class="page-btn">2</button>
                        <button type="button" class="page-btn">3</button>
                        <button type="button" class="page-btn">Next</button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Add/Edit User Modal -->
        <div class="modal-bg" id="addUserModal">
            <div class="modal-box">
                <div class="modal-head">
                    <h3 id="userModalTitle">Add New User</h3>
                    <button type="button" class="modal-close" onclick="closeAdminModal('addUserModal')">&times;</button>
                </div>
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" id="modalUserName" placeholder="e.g. Dr. Emily Okonkwo" />
                </div>
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" id="modalUserEmail" placeholder="emily@government.in" />
                </div>
                <div class="form-group">
                    <label>Role</label>
                    <select id="modalUserRole">
                        <option value="Admin">Admin</option>
                        <option value="User">User</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <select id="modalUserStatus">
                        <option value="Active">Active</option>
                        <option value="Inactive">Inactive</option>
                    </select>
                </div>
                <div class="modal-foot">
                    <button type="button" class="btn btn-outline"
                        onclick="closeAdminModal('addUserModal')">Cancel</button>
                    <button type="button" class="btn btn-primary" onclick="saveUserDemo()">Save User</button>
                </div>
            </div>
        </div>
    </asp:Content>

    <asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
        <script>
            function editUser(id, name, email, role) {
                document.getElementById('userModalTitle').innerText = 'Edit User (' + id + ')';
                document.getElementById('modalUserName').value = name;
                document.getElementById('modalUserEmail').value = email;
                document.getElementById('modalUserRole').value = role;
                openAdminModal('addUserModal');
            }

            function deleteUserRow(btn, id) {
                if (confirm('Are you sure you want to delete user ' + id + '?')) {
                    const tr = btn.closest('tr');
                    if (tr) tr.remove();
                    showAdminToast('User ' + id + ' removed (demo)', 'ok');
                }
            }

            function saveUserDemo() {
                const name = document.getElementById('modalUserName').value.trim();
                const email = document.getElementById('modalUserEmail').value.trim();
                if (!name || !email) {
                    showAdminToast('Please fill all fields', 'err');
                    return;
                }
                closeAdminModal('addUserModal');
                showAdminToast('User saved successfully (demo)', 'ok');
            }
        </script>
    </asp:Content>