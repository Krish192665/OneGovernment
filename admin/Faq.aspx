<%@ Page Title="FAQ & Help Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
    CodeFile="Faq.aspx.cs" Inherits="OneGovernment.Admin.Faq" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <div class="page-top-row">
            <h1 class="page-heading" style="margin-bottom:0;">FAQ & Help Management</h1>
            <button type="button" class="btn btn-primary" onclick="openAdminModal('addFaqModal')">
                <svg viewBox="0 0 24 24">
                    <path d="M12 4v16m8-8H4"></path>
                </svg>
                <span> Add FAQ</span>
            </button>
        </div>

        <div class="card">
            <!-- Controls matching PDF Page 24 -->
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

            <!-- FAQ Table matching PDF Page 24 -->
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
                        <asp:Repeater ID="rptFaq" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="td-id">
                                        <%# Eval("FaqId") %>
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
                                            <button type="button" class="icon-btn edit" title="Edit"
                                                onclick="showAdminToast('Edit FAQ (demo)', 'ok')">
                                                <svg viewBox="0 0 24 24">
                                                    <path
                                                        d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7">
                                                    </path>
                                                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z">
                                                    </path>
                                                </svg>
                                            </button>
                                            <button type="button" class="icon-btn del" title="Delete"
                                                onclick="if(confirm('Delete FAQ?')) { this.closest('tr').remove(); showAdminToast('FAQ deleted (demo)', 'ok'); }">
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

        <!-- Add FAQ Modal -->
        <div class="modal-bg" id="addFaqModal">
            <div class="modal-box">
                <div class="modal-head">
                    <h3>Add FAQ</h3>
                    <button type="button" class="modal-close" onclick="closeAdminModal('addFaqModal')">&times;</button>
                </div>
                <div class="form-group">
                    <label>Question</label>
                    <input type="text" id="modalFaqQuestion" placeholder="e.g. How to renew passport online?" />
                </div>
                <div class="form-group">
                    <label>Category</label>
                    <select id="modalFaqCategory">
                        <option value="Passports">Passports</option>
                        <option value="Transport">Transport</option>
                        <option value="Certificates">Certificates</option>
                        <option value="Elections">Elections</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <select id="modalFaqStatus">
                        <option value="Published">Published</option>
                        <option value="Draft">Draft</option>
                    </select>
                </div>
                <div class="modal-foot">
                    <button type="button" class="btn btn-outline"
                        onclick="closeAdminModal('addFaqModal')">Cancel</button>
                    <button type="button" class="btn btn-primary"
                        onclick="closeAdminModal('addFaqModal'); showAdminToast('FAQ added (demo)', 'ok');">Save
                        FAQ</button>
                </div>
            </div>
        </div>
    </asp:Content>