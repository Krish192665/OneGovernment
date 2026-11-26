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
                    <asp:Repeater ID="rptApplications" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td class="td-id"><%# Eval("ApplicationId") %></td>
                                <td class="td-bold"><%# Eval("Service") %></td>
                                <td><%# Eval("Applicant") %></td>
                                <td><%# Eval("SubmissionDate") %></td>
                                <td>
                                    <span class='badge badge-<%# Eval("Status").ToString().ToLower() %>'><%# Eval("Status") %></span>
                                </td>
                                <td>
                                    <div class="action-icons" style="gap:6px;">
                                        <button type="button" class="btn btn-outline btn-sm" onclick="alert('Applicant: <%# Eval("Applicant") %>\nService: <%# Eval("Service") %>\nStatus: <%# Eval("Status") %>')">View</button>
                                        <button type="button" class="btn btn-success btn-sm" onclick="this.closest('tr').querySelector('.badge').className='badge badge-approved'; this.closest('tr').querySelector('.badge').innerText='Approved'; showAdminToast('Application approved (demo)', 'ok');">Approve</button>
                                        <button type="button" class="btn btn-danger-outline btn-sm" onclick="this.closest('tr').querySelector('.badge').className='badge badge-rejected'; this.closest('tr').querySelector('.badge').innerText='Rejected'; showAdminToast('Application rejected (demo)', 'err');">Reject</button>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>
</asp:Content>
