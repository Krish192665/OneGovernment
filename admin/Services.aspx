<%@ Page Title="Services Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
    CodeFile="Services.aspx.cs" Inherits="OneGovernment.Admin.Services" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <div class="page-top-row">
            <h1 class="page-heading" style="margin-bottom:0;">Services Management</h1>
            <button type="button" class="btn btn-primary" onclick="openAdminModal('addServiceModal')">
                <svg viewBox="0 0 24 24">
                    <path d="M12 4v16m8-8H4"></path>
                </svg>
                <span> Add Service</span>
            </button>
        </div>

        <div class="card">
            <div class="table-wrap">
                <table class="data-table" id="servicesTable">
                    <thead>
                        <tr>
                            <th>Service ID</th>
                            <th>Service Name</th>
                            <th>Icon Key</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptServices" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="td-id">
                                        <%# Eval("ServiceId") %>
                                    </td>
                                    <td class="td-bold">
                                        <div style="display:flex;align-items:center;gap:10px;">
                                            <svg viewBox="0 0 24 24"
                                                style="width:16px;height:16px;stroke:#2563eb;fill:none;stroke-width:2;">
                                                <rect x="3" y="3" width="18" height="18" rx="2"></rect>
                                            </svg>
                                            <span>
                                                <%# Eval("ServiceName") %>
                                            </span>
                                        </div>
                                    </td>
                                    <td>
                                        <%# Eval("IconKey") %>
                                    </td>
                                    <td>
                                        <span class='badge badge-<%# Eval("Status").ToString().ToLower() %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </td>
                                    <td>
                                        <div class="action-icons">
                                            <button type="button" class="icon-btn edit" title="Edit"
                                                onclick="showAdminToast('Edit opened (demo)', 'ok')">
                                                <svg viewBox="0 0 24 24">
                                                    <path
                                                        d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7">
                                                    </path>
                                                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z">
                                                    </path>
                                                </svg>
                                            </button>
                                            <button type="button" class="icon-btn del" title="Delete"
                                                onclick="if(confirm('Delete service?')) { this.closest('tr').remove(); showAdminToast('Service deleted (demo)', 'ok'); }">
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

        <!-- Add Service Modal -->
        <div class="modal-bg" id="addServiceModal">
            <div class="modal-box">
                <div class="modal-head">
                    <h3>Add New Service</h3>
                    <button type="button" class="modal-close"
                        onclick="closeAdminModal('addServiceModal')">&times;</button>
                </div>
                <div class="form-group">
                    <label>Service Name</label>
                    <input type="text" id="modalServiceName" placeholder="e.g. Passport Issuance & Renewal" />
                </div>
                <div class="form-group">
                    <label>Icon Key</label>
                    <input type="text" id="modalServiceIcon" placeholder="e.g. classical book passport" />
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <select id="modalServiceStatus">
                        <option value="Active">Active</option>
                        <option value="Inactive">Inactive</option>
                    </select>
                </div>
                <div class="modal-foot">
                    <button type="button" class="btn btn-outline"
                        onclick="closeAdminModal('addServiceModal')">Cancel</button>
                    <button type="button" class="btn btn-primary"
                        onclick="closeAdminModal('addServiceModal'); showAdminToast('Service added (demo)', 'ok');">Save
                        Service</button>
                </div>
            </div>
        </div>
    </asp:Content>