<%@ Page Title="Contact Us Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
    CodeFile="Contact.aspx.cs" Inherits="OneGovernment.Admin.Contact" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <div class="page-top-row">
            <h1 class="page-heading" style="margin-bottom:0;">Contact Us Management</h1>
            <!-- Green New Ticket button matching PDF Page 26 -->
            <button type="button" class="btn btn-success" onclick="openAdminModal('newTicketModal')">
                <svg viewBox="0 0 24 24">
                    <path d="M12 4v16m8-8H4"></path>
                </svg>
                <span> New Ticket</span>
            </button>
        </div>

        <div class="card">
            <!-- Controls matching PDF Page 26 -->
            <div class="table-controls">
                <div class="search-group">
                    <div class="search-wrap">
                        <svg viewBox="0 0 24 24">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                        <input type="text" id="ticketSearchInput" placeholder="Search tickets..."
                            onkeyup="filterTableRows('ticketSearchInput', 'ticketsTable')" />
                    </div>
                    <select id="ticketStatusFilter" class="filter-select"
                        onchange="filterTableDropdown('ticketStatusFilter', 'ticketsTable', 5)">
                        <option value="all">All Status</option>
                        <option value="Open">Open</option>
                        <option value="In Progress">In Progress</option>
                        <option value="Resolved">Resolved</option>
                        <option value="Closed">Closed</option>
                    </select>
                </div>
            </div>

            <!-- Table matching PDF Page 26 -->
            <div class="table-wrap">
                <table class="data-table" id="ticketsTable">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Customer ID</th>
                            <th>Customer Email</th>
                            <th>Name</th>
                            <th>Problem</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptTickets" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="td-id">
                                        <%# Eval("TicketId") %>
                                    </td>
                                    <td>
                                        <%# Eval("CustomerId") %>
                                    </td>
                                    <td>
                                        <%# Eval("CustomerEmail") %>
                                    </td>
                                    <td class="td-bold">
                                        <%# Eval("Name") %>
                                    </td>
                                    <td>
                                        <%# Eval("Problem") %>
                                    </td>
                                    <td>
                                        <span
                                            class='badge badge-<%# Eval("Status").ToString().ToLower().Replace(" ", "-") %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </td>
                                    <td>
                                        <div class="action-icons">
                                            <button type="button" class="icon-btn edit" title="Edit"
                                                onclick="showAdminToast('Ticket status modal (demo)', 'ok')">
                                                <svg viewBox="0 0 24 24">
                                                    <path
                                                        d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7">
                                                    </path>
                                                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z">
                                                    </path>
                                                </svg>
                                            </button>
                                            <button type="button" class="icon-btn del" title="Delete"
                                                onclick="if(confirm('Delete ticket?')) { this.closest('tr').remove(); showAdminToast('Ticket removed (demo)', 'ok'); }">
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
            </div>
        </div>

        <!-- New Ticket Modal -->
        <div class="modal-bg" id="newTicketModal">
            <div class="modal-box">
                <div class="modal-head">
                    <h3>New Support Ticket</h3>
                    <button type="button" class="modal-close"
                        onclick="closeAdminModal('newTicketModal')">&times;</button>
                </div>
                <div class="form-group">
                    <label>Customer Name</label>
                    <input type="text" id="modalTicketName" placeholder="e.g. Sarah Jenkins" />
                </div>
                <div class="form-group">
                    <label>Customer Email</label>
                    <input type="email" id="modalTicketEmail" placeholder="sarah.jenkins@gmail.com" />
                </div>
                <div class="form-group">
                    <label>Problem Description</label>
                    <textarea id="modalTicketProblem"
                        placeholder="Describe the issue reported by the customer..."></textarea>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <select id="modalTicketStatus">
                        <option value="Open">Open</option>
                        <option value="In Progress">In Progress</option>
                        <option value="Resolved">Resolved</option>
                        <option value="Closed">Closed</option>
                    </select>
                </div>
                <div class="modal-foot">
                    <button type="button" class="btn btn-outline"
                        onclick="closeAdminModal('newTicketModal')">Cancel</button>
                    <button type="button" class="btn btn-success"
                        onclick="closeAdminModal('newTicketModal'); showAdminToast('Ticket created (demo)', 'ok');">Create
                        Ticket</button>
                </div>
            </div>
        </div>
    </asp:Content>