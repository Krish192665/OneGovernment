<%@ Page Title="FAQ & Help Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
    CodeFile="Faq.aspx.cs" Inherits="OneGovernment.Admin.Faq" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <div class="page-top-row">
            <h1 class="page-heading" style="margin-bottom:0;">FAQ & Help Management</h1>
            <asp:Button ID="btnOpenAddFaq" runat="server" Text="+ Add FAQ" CssClass="btn btn-primary" OnClick="btnOpenAddFaq_Click" />
        </div>

        <div class="card">
            <div class="table-controls">
                <div class="search-group">
                    <div class="search-wrap">
                        <svg viewBox="0 0 24 24">
                            <circle cx="11" cy="11" r="8"></circle>
                            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                        </svg>
                        <input type="text" id="faqSearchInput" placeholder="Search FAQ database..."
                            onkeyup="filterTableRows('faqSearchInput', 'faqTable')" />
                    </div>
                    <select id="faqCategoryFilter" class="filter-select"
                        onchange="filterTableDropdown('faqCategoryFilter', 'faqTable', 2)">
                        <option value="all">All Categories</option>
                        <option value="Passports">Passports</option>
                        <option value="Transport">Transport</option>
                        <option value="Certificates">Certificates</option>
                        <option value="Elections">Elections</option>
                    </select>
                </div>
            </div>

            <div class="table-wrap">
                <table class="data-table" id="faqTable">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Question</th>
                            <th>Category</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptFaq" runat="server" OnItemCommand="rptFaq_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td class="td-id">
                                        <%# Eval("FaqCode") %>
                                    </td>
                                    <td class="td-bold">
                                        <%# Eval("Question") %>
                                    </td>
                                    <td>
                                        <%# Eval("Category") %>
                                    </td>
                                    <td>
                                        <span class='badge badge-<%# Eval("Status").ToString().ToLower() %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </td>
                                    <td>
                                        <div class="action-icons">
                                            <asp:LinkButton ID="btnEdit" runat="server" CssClass="icon-btn edit" ToolTip="Edit"
                                                CommandName="EditFaq" CommandArgument='<%# Eval("FaqId") %>'>
                                                <svg viewBox="0 0 24 24">
                                                    <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                                                </svg>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnDelete" runat="server" CssClass="icon-btn del" ToolTip="Delete"
                                                CommandName="DeleteFaq" CommandArgument='<%# Eval("FaqId") %>'
                                                OnClientClick="return confirm('Are you sure you want to delete this FAQ?');">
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

        <!-- Add/Edit FAQ Modal -->
        <div class="modal-bg" id="addFaqModal">
            <div class="modal-box">
                <div class="modal-head">
                    <h3 id="faqModalTitle" runat="server">Add FAQ</h3>
                    <button type="button" class="modal-close" onclick="closeAdminModal('addFaqModal')">&times;</button>
                </div>
                <asp:HiddenField ID="hdnModalFaqId" runat="server" Value="" />
                <div class="form-group">
                    <label>Question *</label>
                    <asp:TextBox ID="txtModalFaqQuestion" runat="server" placeholder="e.g. How to renew passport online?" />
                </div>
                <div class="form-group">
                    <label>Answer</label>
                    <asp:TextBox ID="txtModalFaqAnswer" runat="server" TextMode="MultiLine" Rows="3" placeholder="Answer details..." />
                </div>
                <div class="form-group">
                    <label>Category</label>
                    <asp:DropDownList ID="ddlModalFaqCategory" runat="server">
                        <asp:ListItem Value="Passports">Passports</asp:ListItem>
                        <asp:ListItem Value="Transport">Transport</asp:ListItem>
                        <asp:ListItem Value="Certificates">Certificates</asp:ListItem>
                        <asp:ListItem Value="Elections">Elections</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <asp:DropDownList ID="ddlModalFaqStatus" runat="server">
                        <asp:ListItem Value="Published">Published</asp:ListItem>
                        <asp:ListItem Value="Draft">Draft</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="modal-foot">
                    <button type="button" class="btn btn-outline" onclick="closeAdminModal('addFaqModal')">Cancel</button>
                    <asp:Button ID="btnSaveFaq" runat="server" CssClass="btn btn-primary" Text="Save FAQ" OnClick="btnSaveFaq_Click" />
                </div>
            </div>
        </div>
    </asp:Content>

    <asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
    </asp:Content>
