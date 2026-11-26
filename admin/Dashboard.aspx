<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true"
    CodeFile="Dashboard.aspx.cs" Inherits="OneGovernment.Admin.Dashboard" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
        <style>
            .dash-grid {
                display: grid;
                grid-template-columns: repeat(4, 1fr);
                gap: 20px;
                margin-bottom: 28px;
            }

            .metric-card {
                background: #ffffff;
                border: 1px solid var(--border);
                border-radius: var(--radius-lg);
                padding: 20px 22px;
                display: flex;
                align-items: flex-start;
                justify-content: space-between;
                box-shadow: var(--shadow);
            }

            .metric-info {
                display: flex;
                flex-direction: column;
            }

            .metric-title {
                font-size: 13px;
                font-weight: 500;
                color: var(--text-muted);
                margin-bottom: 6px;
            }

            .metric-value {
                font-size: 26px;
                font-weight: 700;
                color: var(--text-primary);
                line-height: 1.1;
                margin-bottom: 8px;
            }

            .metric-growth {
                font-size: 12px;
                font-weight: 600;
                color: #10b981;
                display: flex;
                align-items: center;
                gap: 4px;
            }

            .metric-growth span {
                color: var(--text-muted);
                font-weight: 400;
            }

            .metric-icon-box {
                width: 44px;
                height: 44px;
                border-radius: var(--radius);
                background-color: #eff6ff;
                display: flex;
                align-items: center;
                justify-content: center;
                color: var(--primary);
                flex-shrink: 0;
            }

            .metric-icon-box svg {
                width: 22px;
                height: 22px;
                stroke: currentColor;
                stroke-width: 2;
                fill: none;
            }

            .recent-head {
                display: flex;
                align-items: center;
                justify-content: space-between;
                margin-bottom: 18px;
            }

            .recent-title {
                font-size: 16px;
                font-weight: 700;
                color: var(--text-primary);
            }
        </style>
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
        <h1 class="page-heading">Dashboard Overview</h1>

        <!-- 4 Cards matching PDF Page 19 -->
        <div class="dash-grid">
            <!-- Total Users: 1,248 -->
            <div class="metric-card">
                <div class="metric-info">
                    <span class="metric-title">Total Users</span>
                    <span class="metric-value">1,248</span>
                    <!-- <span class="metric-growth">+10% <span>vs last month</span></span> -->
                </div>
                <div class="metric-icon-box">
                    <svg viewBox="0 0 24 24">
                        <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                        <circle cx="9" cy="7" r="4"></circle>
                        <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                        <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                    </svg>
                </div>
            </div>

            <!-- Total Services: 24 -->
            <div class="metric-card">
                <div class="metric-info">
                    <span class="metric-title">Total Services</span>
                    <span class="metric-value">24</span>
                    <!-- <span class="metric-growth">+8% <span>vs last month</span></span> -->
                </div>
                <div class="metric-icon-box">
                    <svg viewBox="0 0 24 24">
                        <rect x="3" y="3" width="7" height="7" rx="1.5"></rect>
                        <rect x="14" y="3" width="7" height="7" rx="1.5"></rect>
                        <rect x="14" y="14" width="7" height="7" rx="1.5"></rect>
                        <rect x="3" y="14" width="7" height="7" rx="1.5"></rect>
                    </svg>
                </div>
            </div>

            <!-- Total Forms: 156 -->
            <div class="metric-card">
                <div class="metric-info">
                    <span class="metric-title">Total Forms</span>
                    <span class="metric-value">156</span>
                    <!-- <span class="metric-growth">+15% <span>vs last month</span></span> -->
                </div>
                <div class="metric-icon-box">
                    <svg viewBox="0 0 24 24">
                        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                        <polyline points="14 2 14 8 20 8"></polyline>
                        <line x1="16" y1="13" x2="8" y2="13"></line>
                        <line x1="16" y1="17" x2="8" y2="17"></line>
                    </svg>
                </div>
            </div>

            <!-- Total Applications: 2,358 -->
            <div class="metric-card">
                <div class="metric-info">
                    <span class="metric-title">Total Applications</span>
                    <span class="metric-value">2,358</span>
                    <!-- <span class="metric-growth">+10% <span>vs last month</span></span> -->
                </div>
                <div class="metric-icon-box">
                    <svg viewBox="0 0 24 24">
                        <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                        <line x1="16" y1="2" x2="16" y2="6"></line>
                        <line x1="8" y1="2" x2="8" y2="6"></line>
                        <line x1="3" y1="10" x2="21" y2="10"></line>
                    </svg>
                </div>
            </div>
        </div>

        <!-- Recent Applications Card matching PDF Page 19 -->
        <div class="card">
            <div class="recent-head">
                <h2 class="recent-title">Recent Applications</h2>
                <a href="Applications.aspx" class="btn btn-outline btn-sm">View All</a>
            </div>

            <div class="table-wrap">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Application ID</th>
                            <th>Service</th>
                            <th>Applicant</th>
                            <th>Submission Date</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptRecentApps" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="td-id">
                                        <%# Eval("ApplicationId") %>
                                    </td>
                                    <td class="td-bold">
                                        <%# Eval("Service") %>
                                    </td>
                                    <td>
                                        <%# Eval("Applicant") %>
                                    </td>
                                    <td>
                                        <%# Eval("SubmissionDate") %>
                                    </td>
                                    <td>
                                        <span class='badge badge-<%# Eval("Status").ToString().ToLower() %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>
    </asp:Content>