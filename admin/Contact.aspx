<%@ Page Title="Tickets Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
    CodeFile="Contact.aspx.cs" Inherits="OneGovernment.Admin.Contact" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <div class="page-top-row">
            <h1 class="page-heading" style="margin-bottom:0;">Citizen Inquiries &amp; Tickets</h1>
            <asp:Button ID="btnOpenNewTicket" runat="server" Text="+ New Ticket" CssClass="btn btn-primary" OnClick="btnOpenNewTicket_Click" />
        </div>

        <div class="card">
            <div class="table-controls">
                <div class="search-group">
                    <div class="search-wrap">
                        <svg viewBox="0 0 24 24">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                        <input type="text" id="ticketSearchInput" placeholder="Search inquiries..."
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

            <div class="table-wrap">
                <table class="data-table" id="ticketsTable">
                    <thead>
                        <tr>
                            <th>Ticket ID</th>
                            <th>Customer ID</th>
                            <th>Customer Email</th>
                            <th>Name</th>
                            <th>Inquiry / Subject</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptTickets" runat="server" OnItemCommand="rptTickets_ItemCommand">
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
                                        <span class='badge badge-<%# Eval("Status").ToString().ToLower().Replace(" ", "-") %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </td>
                                    <td>
                                        <div class="action-icons">
                                            <asp:LinkButton ID="btnEdit" runat="server" CssClass="icon-btn edit" ToolTip="Update Status"
                                                CommandName="EditTicket" CommandArgument='<%# Eval("InquiryId") %>'>
                                                <svg viewBox="0 0 24 24">
                                                    <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                                </svg>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnDelete" runat="server" CssClass="icon-btn del" ToolTip="Delete Ticket"
                                                CommandName="DeleteTicket" CommandArgument='<%# Eval("InquiryId") %>'
                                                OnClientClick="return confirm('Are you sure you want to delete this ticket?');">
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

        <!-- Add / Update Ticket Modal -->
        <div class="modal-bg" id="ticketModal">
            <div class="modal-box">
                <div class="modal-head">
                    <h3 id="ticketModalTitle" runat="server">Manage Ticket</h3>
                    <button type="button" class="modal-close" onclick="closeAdminModal('ticketModal')">&times;</button>
                </div>
                <asp:HiddenField ID="hdnModalTicketId" runat="server" Value="" />
                <div class="form-group">
                    <label>Citizen Name *</label>
                    <asp:TextBox ID="txtModalTicketName" runat="server" placeholder="e.g. Sarah Jenkins" />
                </div>
                <div class="form-group">
                    <label>Citizen Email *</label>
                    <asp:TextBox ID="txtModalTicketEmail" runat="server" placeholder="sarah.jenkins@gmail.com" />
                </div>
                <div class="form-group">
                    <label>Inquiry Subject / Description *</label>
                    <asp:TextBox ID="txtModalTicketProblem" runat="server" TextMode="MultiLine" Rows="3" placeholder="Inquiry details..." />
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <asp:DropDownList ID="ddlModalTicketStatus" runat="server">
                        <asp:ListItem Value="Open">Open</asp:ListItem>
                        <asp:ListItem Value="In Progress">In Progress</asp:ListItem>
                        <asp:ListItem Value="Resolved">Resolved</asp:ListItem>
                        <asp:ListItem Value="Closed">Closed</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="modal-foot">
                    <button type="button" class="btn btn-outline" onclick="closeAdminModal('ticketModal')">Cancel</button>
                    <asp:Button ID="btnSaveTicket" runat="server" CssClass="btn btn-primary" Text="Save Ticket" OnClick="btnSaveTicket_Click" />
                </div>
            </div>
        </div>
    </asp:Content>

    <asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
    </asp:Content>
