<%@ Page Title="Applications Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="Applications.aspx.cs" Inherits="OneGovernment.Admin.Applications" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-top-row">
        <h1 class="page-heading" style="margin-bottom:0;">Applications Management</h1>
    </div>

    <div class="card">
        <!-- Controls matching layout style -->
        <div class="table-controls">
            <div class="search-group">
                <div class="search-wrap">
                    <svg viewBox="0 0 24 24"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
                    <input type="text" id="appSearchInput" placeholder="Search applications..." onkeyup="filterTableRows('appSearchInput', 'appsTable')" />
                </div>
                <select id="appStatusFilter" class="filter-select" onchange="filterTableDropdown('appStatusFilter', 'appsTable', 4)">
                    <option value="all">All Status</option>
                    <option value="Pending">Pending</option>
                    <option value="Approved">Approved</option>
                    <option value="Rejected">Rejected</option>
                </select>
            </div>
        </div>

        <!-- Table matching Recent Applications style on PDF Page 19 -->
        <div class="table-wrap">
            <table class="data-table" id="appsTable">
                <thead>
                    <tr>
                        <th>Application ID</th>
                        <th>Service</th>
                        <th>Applicant</th>
                        <th>Submission Date</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptApplications" runat="server" OnItemCommand="rptApplications_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td class="td-id"><%# Eval("ApplicationNo") %></td>
                                <td class="td-bold"><%# Eval("ServiceCategory") %></td>
                                <td><%# Eval("ApplicantName") %></td>
                                <td><%# Eval("CreatedAt", "{0:dd MMM yyyy}") %></td>
                                <td>
                                    <span class='badge badge-<%# Eval("Status").ToString().ToLower() %>'><%# Eval("Status") %></span>
                                </td>
                                <td>
                                    <div class="action-icons" style="gap:6px;">
                                        <asp:LinkButton ID="btnView" runat="server" CssClass="btn btn-outline btn-sm" CommandName="ViewApp" CommandArgument='<%# Eval("Id") %>'>View</asp:LinkButton>
                                        <asp:LinkButton ID="btnApprove" runat="server" CssClass="btn btn-success btn-sm" CommandName="ApproveApp" CommandArgument='<%# Eval("Id") %>'>Approve</asp:LinkButton>
                                        <asp:LinkButton ID="btnReject" runat="server" CssClass="btn btn-danger-outline btn-sm" CommandName="RejectApp" CommandArgument='<%# Eval("Id") %>'>Reject</asp:LinkButton>
                                        <asp:LinkButton ID="btnDelete" runat="server" CssClass="icon-btn del" ToolTip="Delete" CommandName="DeleteApp" CommandArgument='<%# Eval("Id") %>' OnClientClick="return confirm('Delete this application record?');" Style="padding:4px 6px;">
                                            <svg viewBox="0 0 24 24"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path><line x1="10" y1="11" x2="10" y2="17"></line><line x1="14" y1="11" x2="14" y2="17"></line></svg>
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

    <!-- View Application Details Modal -->
    <div class="modal-bg" id="viewAppModal">
        <div class="modal-box" style="max-width:520px;">
            <div class="modal-head">
                <h3 id="viewAppTitle" runat="server">Application Details</h3>
                <button type="button" class="modal-close" onclick="closeAdminModal('viewAppModal')">&times;</button>
            </div>
            <div style="padding:10px 0;line-height:1.7;font-size:13.5px;color:var(--text-secondary);">
                <asp:Literal ID="litAppDetails" runat="server" />
            </div>
            <div class="modal-foot">
                <button type="button" class="btn btn-primary" onclick="closeAdminModal('viewAppModal')">Close</button>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
</asp:Content>
