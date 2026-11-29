<%@ Page Title="Services Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
    CodeFile="Services.aspx.cs" Inherits="OneGovernment.Admin.Services" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <div class="page-top-row">
            <h1 class="page-heading" style="margin-bottom:0;">Services Management</h1>
            <asp:Button ID="btnOpenAddService" runat="server" Text="+ Add Service" CssClass="btn btn-primary" OnClick="btnOpenAddService_Click" />
        </div>

        <div class="card">
            <div class="table-wrap">
                <table class="data-table" id="servicesTable">
                    <thead>
                        <tr>
                            <th>Service ID</th>
                            <th>Service Name</th>
                            <th>Category Key</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptServices" runat="server" OnItemCommand="rptServices_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td class="td-id">
                                        #SRV-<%# Eval("Id") %>
                                    </td>
                                    <td class="td-bold">
                                        <div style="display:flex;align-items:center;gap:10px;">
                                            <svg viewBox="0 0 24 24"
                                                style="width:16px;height:16px;stroke:#2563eb;fill:none;stroke-width:2;">
                                                <rect x="3" y="3" width="18" height="18" rx="2"></rect>
                                            </svg>
                                            <span>
                                                <%# Eval("CategoryName") %>
                                            </span>
                                        </div>
                                    </td>
                                    <td>
                                        <%# Eval("CategoryKey") %>
                                    </td>
                                    <td>
                                        <span class='badge badge-<%# Convert.ToBoolean(Eval("IsActive")) ? "active" : "inactive" %>'>
                                            <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Inactive" %>
                                        </span>
                                    </td>
                                    <td>
                                        <div class="action-icons">
                                            <asp:LinkButton ID="btnEdit" runat="server" CssClass="icon-btn edit" ToolTip="Edit"
                                                CommandName="EditService" CommandArgument='<%# Eval("Id") %>'>
                                                <svg viewBox="0 0 24 24">
                                                    <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                                </svg>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnDelete" runat="server" CssClass="icon-btn del" ToolTip="Delete"
                                                CommandName="DeleteService" CommandArgument='<%# Eval("Id") %>'
                                                OnClientClick="return confirm('Are you sure you want to delete this service?');">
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

        <!-- Add/Edit Service Modal -->
        <div class="modal-bg" id="addServiceModal">
            <div class="modal-box">
                <div class="modal-head">
                    <h3 id="serviceModalTitle" runat="server">Add New Service</h3>
                    <button type="button" class="modal-close" onclick="closeAdminModal('addServiceModal')">&times;</button>
                </div>
                <asp:HiddenField ID="hdnModalServiceId" runat="server" Value="" />
                <div class="form-group">
                    <label>Service Name *</label>
                    <asp:TextBox ID="txtModalServiceName" runat="server" placeholder="e.g. Passport Issuance & Renewal" />
                </div>
                <div class="form-group">
                    <label>Category Key *</label>
                    <asp:TextBox ID="txtModalServiceKey" runat="server" placeholder="e.g. passport" />
                </div>
                <div class="form-group">
                    <label>Description</label>
                    <asp:TextBox ID="txtModalServiceDesc" runat="server" placeholder="Brief service description..." />
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <asp:DropDownList ID="ddlModalServiceStatus" runat="server">
                        <asp:ListItem Value="True">Active</asp:ListItem>
                        <asp:ListItem Value="False">Inactive</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="modal-foot">
                    <button type="button" class="btn btn-outline" onclick="closeAdminModal('addServiceModal')">Cancel</button>
                    <asp:Button ID="btnSaveService" runat="server" CssClass="btn btn-primary" Text="Save Service" OnClick="btnSaveService_Click" />
                </div>
            </div>
        </div>
    </asp:Content>
