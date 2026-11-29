<%@ Page Title="Forms Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
    CodeFile="Forms.aspx.cs" Inherits="OneGovernment.Admin.Forms" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <div class="page-top-row">
            <h1 class="page-heading" style="margin-bottom:0;">Forms Management</h1>
            <asp:Button ID="btnOpenAddForm" runat="server" Text="+ Add Form" CssClass="btn btn-success" OnClick="btnOpenAddForm_Click" />
        </div>

        <div class="card">
            <div class="table-controls">
                <div class="search-group">
                    <div class="search-wrap">
                        <svg viewBox="0 0 24 24">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                        <input type="text" id="formSearchInput" placeholder="Search forms..."
                            onkeyup="filterTableRows('formSearchInput', 'formsTable')" />
                    </div>
                    <select id="formServiceFilter" class="filter-select"
                        onchange="filterTableDropdown('formServiceFilter', 'formsTable', 2)">
                        <option value="all">All Services</option>
                        <option value="Passport Renewal">Passport Renewal</option>
                        <option value="Driving License">Driving License</option>
                        <option value="Birth Certificate">Birth Certificate</option>
                        <option value="Tax Filing">Tax Filing</option>
                        <option value="Business Register">Business Register</option>
                        <option value="Pension Scheme">Pension Scheme</option>
                    </select>
                </div>
            </div>

            <div class="table-wrap">
                <table class="data-table" id="formsTable">
                    <thead>
                        <tr>
                            <th>Form ID</th>
                            <th>Form Name</th>
                            <th>Associated Service</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptForms" runat="server" OnItemCommand="rptForms_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td class="td-id">
                                        <%# Eval("FormCode") %>
                                    </td>
                                    <td class="td-bold">
                                        <%# Eval("FormName") %>
                                    </td>
                                    <td>
                                        <%# Eval("AssociatedService") %>
                                    </td>
                                    <td>
                                        <span class='badge badge-<%# Eval("Status").ToString().ToLower() %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </td>
                                    <td>
                                        <div class="action-icons">
                                            <asp:LinkButton ID="btnEdit" runat="server" CssClass="icon-btn edit" ToolTip="Edit"
                                                CommandName="EditForm" CommandArgument='<%# Eval("FormId") %>'>
                                                <svg viewBox="0 0 24 24">
                                                    <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                                </svg>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnDelete" runat="server" CssClass="icon-btn del" ToolTip="Delete"
                                                CommandName="DeleteForm" CommandArgument='<%# Eval("FormId") %>'
                                                OnClientClick="return confirm('Are you sure you want to delete this form?');">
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

        <!-- Add/Edit Form Modal -->
        <div class="modal-bg" id="addFormModal">
            <div class="modal-box">
                <div class="modal-head">
                    <h3 id="formModalTitle" runat="server">Add New Form</h3>
                    <button type="button" class="modal-close" onclick="closeAdminModal('addFormModal')">&times;</button>
                </div>
                <asp:HiddenField ID="hdnModalFormId" runat="server" Value="" />
                <div class="form-group">
                    <label>Form Name *</label>
                    <asp:TextBox ID="txtModalFormName" runat="server" placeholder="e.g. Form 1A - Fresh Passport Request" />
                </div>
                <div class="form-group">
                    <label>Associated Service</label>
                    <asp:DropDownList ID="ddlModalFormService" runat="server">
                        <asp:ListItem Value="Passport Renewal">Passport Renewal</asp:ListItem>
                        <asp:ListItem Value="Driving License">Driving License</asp:ListItem>
                        <asp:ListItem Value="Birth Certificate">Birth Certificate</asp:ListItem>
                        <asp:ListItem Value="Tax Filing">Tax Filing</asp:ListItem>
                        <asp:ListItem Value="Business Register">Business Register</asp:ListItem>
                        <asp:ListItem Value="Pension Scheme">Pension Scheme</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <asp:DropDownList ID="ddlModalFormStatus" runat="server">
                        <asp:ListItem Value="Active">Active</asp:ListItem>
                        <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="modal-foot">
                    <button type="button" class="btn btn-outline" onclick="closeAdminModal('addFormModal')">Cancel</button>
                    <asp:Button ID="btnSaveForm" runat="server" CssClass="btn btn-primary" Text="Save Form" OnClick="btnSaveForm_Click" />
                </div>
            </div>
        </div>
    </asp:Content>

    <asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
    </asp:Content>
