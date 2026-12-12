<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TrackNew.aspx.cs" Inherits="Track_TrackNew" %>

<html lang="en">

<head>
    <title>Track | TRACZO</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="icon" href="../favicon.png" />
    <link rel="stylesheet" type="text/css" href="../css/bootstrap.min.css" />
    <link rel="stylesheet" type="text/css" href="../css/sumoselect.min.css">
    <link rel="stylesheet" type="text/css" href="../css/style.css" />
    <link href="../css/changepwd.css" rel="stylesheet" />

    <script src="../js/jquery-3.6.4.min.js" type="text/javascript"></script>
    <script src="../js/aes.js" type="text/javascript"></script>
    <script src="../js/Track4.js" type="text/javascript"></script>
    <script src="../js/bulk.js" type="text/javascript"></script>
    <script src="../js/ChangePassword.js" type="text/javascript"></script>
    <telerik:RadCodeBlock ID="RadCodeBlock" runat="server">
        <script type="text/javascript">
            var ServerBase = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>',
                TrackUrl = ServerBase + "/Track/Service/Service.aspx?",
                Turl = ServerBase + "/Service/ServiceTrack.aspx?",
                Rurl = ServerBase + "/Service/ServiceRequest.aspx?",
                urlPageValidation = ServerBase + "/MasterPage/Service/Service.aspx?",
                CryptoKey = '<%=ConfigurationManager.AppSettings["CryptoKey"].ToString() %>',
                CryptoPwd = '<%=ConfigurationManager.AppSettings["CryptoIV"].ToString() %>',
                ConProtocol = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>',
                ParentMenuService = ServerBase + "/Service/ParentMenu.aspx?",
                BPorterID = '', BTagID = '', BTime = '30', ServiceCode = '1', EServiceCode = '', callFrom = 'Parent',
                TrackGridId = '<%= GridTrack.ClientID %>';
        </script>
    </telerik:RadCodeBlock>
    <style>
        :root {
            --tz-ink: #142d52;
            --tz-muted: #6b7a90;
            --tz-line: #e6ebf2;
            --tz-soft: #f4f7fb;
            --tz-blue: #2784f4;
            --tz-green: #16a34a;
            --tz-amber: #f59e0b;
            --tz-red: #dc2626;
        }

        .tz-live {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
            font-weight: 600;
            color: var(--tz-muted);
            background: #fff;
            border: 1px solid var(--tz-line);
            border-radius: 999px;
            padding: 6px 14px;
        }

        .tz-live i {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #9aa7b8;
        }

        .tz-live.is-on i {
            background: var(--tz-green);
            box-shadow: 0 0 0 4px rgba(22, 163, 74, .15);
        }

        .tz-live.is-off i {
            background: var(--tz-red);
            box-shadow: 0 0 0 4px rgba(220, 38, 38, .15);
        }

        .tz-toolbar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 14px;
            background: #fff;
            border: 1px solid var(--tz-line);
            border-radius: 14px;
            padding: 14px 16px;
            margin-bottom: 14px;
            box-shadow: 0 1px 2px rgba(16, 40, 80, .04);
            text-align: left;
        }

        .tz-search {
            position: relative;
            flex: 1 1 260px;
            max-width: 380px;
        }

        .tz-search svg {
            position: absolute;
            left: 13px;
            top: 12px;
            color: #8a99ad;
            pointer-events: none;
        }

        .tz-search input {
            width: 100%;
            height: 42px;
            border: 1px solid #d9e1ec;
            border-radius: 10px;
            padding: 0 36px 0 40px;
            font-size: 14px;
            color: var(--tz-ink);
            background: #fff;
            outline: none;
            transition: border-color .15s, box-shadow .15s;
        }

        .tz-search input:focus {
            border-color: var(--active-color, var(--tz-blue));
            box-shadow: 0 0 0 3px rgba(39, 132, 244, .15);
        }

        .tz-clear {
            position: absolute;
            right: 8px;
            top: 8px;
            width: 26px;
            height: 26px;
            border: 0;
            border-radius: 50%;
            background: var(--tz-soft);
            color: var(--tz-muted);
            font-size: 16px;
            line-height: 1;
            cursor: pointer;
        }

        .tz-chips {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }

        .tz-chip {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            height: 38px;
            padding: 0 8px 0 14px;
            border: 1px solid #d9e1ec;
            background: #fff;
            border-radius: 999px;
            font-size: 13px;
            font-weight: 600;
            color: var(--tz-ink);
            cursor: pointer;
            transition: background .15s, color .15s, border-color .15s;
        }

        .tz-chip:hover {
            border-color: #b9c6d8;
        }

        .tz-chip i {
            width: 8px;
            height: 8px;
            border-radius: 50%;
        }

        .tz-chip b {
            min-width: 24px;
            height: 24px;
            line-height: 24px;
            padding: 0 7px;
            border-radius: 12px;
            background: var(--tz-soft);
            font-size: 12px;
            text-align: center;
        }

        .tz-chip.is-active {
            background: var(--tz-ink);
            border-color: var(--tz-ink);
            color: #fff;
        }

        .tz-chip.is-active b {
            background: rgba(255, 255, 255, .18);
            color: #fff;
        }

        .d-all { background: #94a3b8; }
        .d-active { background: var(--tz-blue); }
        .d-idle { background: var(--tz-green); }
        .d-break { background: var(--tz-amber); }
        .d-unavailable { background: var(--tz-red); }

        .tz-selects {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-left: auto;
        }

        .tz-select {
            height: 38px;
            min-width: 140px;
            border: 1px solid #d9e1ec;
            border-radius: 10px;
            background: #fff;
            padding: 0 10px;
            font-size: 13px;
            font-weight: 600;
            color: var(--tz-ink);
            outline: none;
        }

        .tz-reset {
            height: 38px;
            padding: 0 14px;
            border: 1px solid #d9e1ec;
            border-radius: 10px;
            background: var(--tz-soft);
            font-size: 13px;
            font-weight: 600;
            color: var(--tz-muted);
            cursor: pointer;
        }

        .tz-reset:hover {
            color: var(--tz-ink);
        }

        .tz-grid {
            background: #fff;
            border: 1px solid var(--tz-line);
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 1px 2px rgba(16, 40, 80, .04);
        }

        .tz-grid .RadGrid_Metro {
            border: 0 !important;
            background: #fff !important;
        }

        .tz-grid .RadGrid_Metro .rgHeader,
        .tz-grid .RadGrid_Metro .rgHeader a,
        .tz-grid .RadGrid_Metro th.rgResizeCol {
            background: var(--tz-soft) !important;
            color: #46607f !important;
            font-family: "Segoe UI", system-ui, -apple-system, Roboto, Arial, sans-serif !important;
            font-size: 11.5px !important;
            font-weight: 700 !important;
            letter-spacing: .06em;
            text-transform: uppercase;
            text-align: center !important;
            vertical-align: middle !important;
            height: auto !important;
            padding: 15px 10px !important;
            border: 0 !important;
            border-bottom: 1px solid var(--tz-line) !important;
        }

        .tz-grid .RadGrid_Metro .rgRow td,
        .tz-grid .RadGrid_Metro .rgAltRow td {
            height: 60px;
            padding: 10px !important;
            border: 0 !important;
            border-bottom: 1px solid #eef2f7 !important;
            background: #fff !important;
            color: var(--tz-ink) !important;
            font-family: "Segoe UI", system-ui, -apple-system, Roboto, Arial, sans-serif !important;
            font-size: 13.5px !important;
            font-weight: 500 !important;
            text-align: center !important;
            vertical-align: middle !important;
            overflow: hidden;
        }

        .tz-grid .RadGrid_Metro .rgRow:hover td,
        .tz-grid .RadGrid_Metro .rgAltRow:hover td,
        .tz-grid .RadGrid_Metro .rgHoveredRow td {
            background: #f7faff !important;
        }

        .tz-grid .RadGrid_Metro .rgDataDiv {
            height: calc(100vh - 340px) !important;
            min-height: 380px;
        }

        .tz-name {
            font-weight: 700;
            font-size: 14px;
            color: var(--tz-ink);
        }

        .tz-name.is-warn {
            color: var(--tz-red);
        }

        .tz-tag {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 8px;
            background: var(--tz-soft);
            color: #3b5278;
            font-size: 12.5px;
            font-weight: 600;
        }

        .tz-muted {
            color: #9aa7b8;
        }

        .tz-time {
            font-weight: 700;
            font-variant-numeric: tabular-nums;
        }

        .tz-pill {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 8px;
            background: #fff4e0;
            color: #a15c00;
            font-size: 11.5px;
            font-weight: 700;
            letter-spacing: .04em;
        }

        .tz-st {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 5px 12px;
            border-radius: 999px;
            font-size: 11.5px;
            font-weight: 700;
            letter-spacing: .03em;
            text-transform: uppercase;
            white-space: nowrap;
        }

        .tz-st::before {
            content: "";
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: currentColor;
        }

        .tz-st-active { background: #e8f1fe; color: #1b63c4; }
        .tz-st-idle { background: #e6f6ec; color: #15803d; }
        .tz-st-break { background: #fff4e0; color: #a15c00; }
        .tz-st-unavailable { background: #fdeaea; color: #b91c1c; }

        .tz-batt {
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .tz-batt-bar {
            width: 48px;
            height: 8px;
            border-radius: 4px;
            background: #e6ebf2;
            overflow: hidden;
        }

        .tz-batt-bar i {
            display: block;
            height: 100%;
            border-radius: 4px;
        }

        .tz-batt-bar i.high { background: var(--tz-green); }
        .tz-batt-bar i.mid { background: var(--tz-amber); }
        .tz-batt-bar i.low { background: var(--tz-red); }

        .tz-batt em {
            font-style: normal;
            font-size: 12px;
            font-weight: 700;
            color: #46607f;
            min-width: 34px;
            text-align: left;
        }

        .tz-switch {
            position: relative;
            width: 42px;
            height: 24px;
            border: 0;
            border-radius: 999px;
            background: #cbd5e1;
            padding: 0;
            cursor: pointer;
            transition: background .2s;
        }

        .tz-switch span {
            position: absolute;
            top: 3px;
            left: 3px;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            background: #fff;
            box-shadow: 0 1px 3px rgba(0, 0, 0, .25);
            transition: transform .2s;
        }

        .tz-switch.is-on { background: var(--tz-amber); }
        .tz-switch[data-act="unavailable"].is-on { background: var(--tz-red); }
        .tz-switch.is-on span { transform: translateX(18px); }
        .tz-switch:disabled { opacity: .4; cursor: not-allowed; }

        .tz-act {
            width: 36px;
            height: 36px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #dbe4f0;
            background: #fff;
            color: #3b5278;
            border-radius: 10px;
            padding: 0;
            cursor: pointer;
            transition: background .15s, color .15s, border-color .15s, transform .15s;
        }

        .tz-act:hover:not(:disabled) {
            background: var(--active-color, var(--tz-blue));
            border-color: var(--active-color, var(--tz-blue));
            color: #fff;
            transform: translateY(-1px);
        }

        .tz-act-danger:hover:not(:disabled) {
            background: var(--tz-red);
            border-color: var(--tz-red);
        }

        .tz-act:disabled {
            opacity: .35;
            cursor: not-allowed;
        }

        .tz-act-sm {
            width: 28px;
            height: 28px;
            border-radius: 8px;
            margin-left: 8px;
            vertical-align: middle;
        }

        .tz-empty {
            padding: 48px 10px;
            color: var(--tz-muted);
            font-size: 14px;
            font-weight: 600;
        }

        .tz-foot {
            display: flex;
            justify-content: space-between;
            padding: 12px 4px 0;
            font-size: 12.5px;
            color: var(--tz-muted);
            text-align: left;
        }

        .tz-foot b {
            color: var(--tz-ink);
        }

        .tz-toasts {
            position: fixed;
            top: 18px;
            right: 18px;
            z-index: 3000;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .tz-toast {
            min-width: 240px;
            max-width: 360px;
            padding: 12px 16px;
            border-radius: 10px;
            background: var(--tz-ink);
            color: #fff;
            font-size: 13.5px;
            font-weight: 600;
            box-shadow: 0 8px 24px rgba(16, 40, 80, .25);
            transition: opacity .35s, transform .35s;
            text-align: left;
        }

        .tz-toast-success { background: #15803d; }
        .tz-toast-error { background: #b91c1c; }
        .tz-toast.is-out { opacity: 0; transform: translateX(16px); }

        .tz-busy {
            position: fixed;
            inset: 0;
            z-index: 2900;
            display: none;
            align-items: center;
            justify-content: center;
            background: rgba(255, 255, 255, .55);
        }

        .tz-busy.is-on {
            display: flex;
        }

        .tz-busy::after {
            content: "";
            width: 38px;
            height: 38px;
            border-radius: 50%;
            border: 4px solid #d9e1ec;
            border-top-color: var(--active-color, var(--tz-blue));
            animation: tzspin .7s linear infinite;
        }

        @keyframes tzspin {
            to { transform: rotate(360deg); }
        }

        .tz-count {
            text-align: right;
            font-size: 12px;
            color: var(--tz-muted);
            margin-top: 6px;
        }

        .tz-modal-label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: var(--tz-ink);
            margin: 0 0 6px;
            text-align: left;
        }

        .SumoSelect > .optWrapper > .options li label {
            font-size: 14px !important;
        }

        .SumoSelect .select-all > span, .SumoSelect > .optWrapper.multiple > .options li.opt span {
            position: absolute;
            display: none !important;
            width: 30px;
            top: 0;
            bottom: 0;
            margin-left: -35px;
        }

        @media (max-width: 991px) {
            .tz-selects { margin-left: 0; }
            .tz-search { max-width: none; }
        }
    </style>
</head>
<body>
    <center>
        <form id="form1" runat="server">
            <telerik:RadScriptManager ID="RadScriptManager" runat="server">
            </telerik:RadScriptManager>

            <div id="loader" class="loader-wrapper">
                <img src="../images/Traczo.svg" alt="Traczo">
            </div>
            <div class="main-wrapper">
                <div class="main-screen-wrap">
                    <div class="main-screen-inner">

                        <div class="screen-left-panel">
                            <div class="screen-left-sticky">
                                <div>
                                    <div class="traczo-logo">
                                        <a href="index.html">
                                            <img src="../images/Traczo.svg" alt="Traczo">
                                        </a>
                                    </div>
                                    <div class="hospital-img">
                                        <img src="" alt="" style="visibility: hidden">
                                    </div>
                                    <div class="hospital-title">
                                        <h5>Welcome</h5>
                                        <h6></h6>
                                        <p></p>
                                    </div>
                                    <div class="left-panel-menu">
                                        <ul>
                                            <li>
                                                <a href="../Index/Index.aspx">
                                                    <span>
                                                        <img src="../images/home.png" alt="Home"></span> Home
                                                </a>
                                            </li>
                                            <li style="display: none">
                                                <a href="dashboard.html">
                                                    <span>
                                                        <img src="../images/dashboard.png" alt="Dashboard"></span> Dashboard
                                                </a>
                                            </li>
                                            <li>
                                                <a href="#" onclick="redirectFloorwiseTrac(); return false;">
                                                    <span>
                                                        <img src="../images/world-map.png" alt="Map"></span> Map
                                                </a>
                                            </li>
                                            <li class="current-menu-item">
                                                <a href="../Track/TrackNew.aspx">
                                                    <span>
                                                        <img src="../images/doc.png" alt="Track"></span> Track
                                                </a>
                                            </li>
                                            <li>
                                                <a href="../Reports/Report.aspx">
                                                    <span>
                                                        <img src="../images/clipboard.png" alt="Reports"></span> Reports
                                                </a>
                                            </li>
                                            <li>
                                                <a href="../Planner/Planner.aspx">
                                                    <span>
                                                        <img src="../images/spiral-calendar.png" alt="Planner"></span> Planner
                                                </a>
                                            </li>
                                            <li>
                                                <a href="../Master/Category.aspx">
                                                    <span>
                                                        <img src="../images/category-master.png" alt="Task Types"></span> Task Types
                                                </a>
                                            </li>
                                            <li>
                                                <a href="../Master/Porter.aspx">
                                                    <span>
                                                        <img src="../images/porter-master.png" alt="Porter Master"></span> Porter Master
                                                </a>
                                            </li>
                                            <li>
                                                <a href="../Master/Users.aspx">
                                                    <span>
                                                        <img src="../images/porter-master.png" alt="User Master"></span> User Master
                                                </a>
                                            </li>
                                            <li>
                                                <a href="../Master/Locations.aspx">
                                                    <span>
                                                        <img src="../images/location.png" alt="Location Master"></span> Location Master
                                                </a>
                                            </li>
                                            <li>
                                                <a href="../Master/PerformLogs.aspx">
                                                    <span>
                                                        <img src="../images/priority.png" alt="Perform Logs"></span> Perform Logs
                                                </a>
                                            </li>
                                            <li>
                                                <a onclick="Bulk(); return false;" href="#">
                                                    <span>
                                                        <img src="../images/upload-task.png" alt="Upload Tasks"></span> Upload Tasks
                                                </a>
                                            </li>
                                            <li>
                                                <a href="../Master/Roles.aspx">
                                                    <span>
                                                        <img src="../images/UserRole.png" alt="Role Master"></span> Role Master
                                                </a>
                                            </li>
                                            <li>
                                                <a href="../Master/Group.aspx">
                                                    <span>
                                                        <img src="../images/group-master.png" alt="Group Master"></span> Group Master
                                                </a>
                                            </li>
                                            <li>
                                                <a href="../Master/Remarks.aspx">
                                                    <span>
                                                        <img src="../images/memo.png" alt="Remarks Master"></span> Remarks Master
                                                </a>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <br />
                                <br />
                                <br />
                                <div>
                                    <div class="profile-link" onmouseover="HoverOpenSideBar()" onmouseout="OutOpenSideBar()">
                                        <div class="profile-img">
                                        </div>
                                        <div class="profile-designation">
                                            <h6><span id="spanUserName"></span>
                                                <br />
                                                <br />
                                                <span style="text-decoration: underline; font-size: 12px;">Log out</span></h6>
                                        </div>
                                        <a href="../login.aspx" class="stretched-link"></a>
                                        <img src="../images/User.png" class="ImgUser" onmouseover="HoverOpenSideBar()" alt="Profile" />

                                        <div class="DivPassword" id="DivPassword" style="display: none" align="left">
                                            <ul class='Pmenu'>
                                                <li><a onclick="ChangePassword();">Change Password </a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="screen-right-panel">
                            <div class="navigation-tabs-wrapper" style="display: none">
                                <div class="services-button">
                                    <label>Services</label>
                                </div>
                                <div class="services-tabs-wrapper">
                                    <div class="services-btn-icon" data-color="rgb(255, 116, 0)" id="divService1">
                                        <img src="../images/porter-icon.svg" />
                                        <span>Porter</span>
                                    </div>
                                    <div class="services-btn-icon" data-color="rgb(12, 188, 139)" id="divService2">
                                        <img src="../images/cater-icon.svg" />
                                        <span>Cater</span>
                                    </div>
                                    <div class="services-btn-icon" data-color="rgb(110, 48, 243)" id="divService3">
                                        <img src="../images/clean-icon.svg" />
                                        <span>Clean</span>
                                    </div>
                                    <div class="services-btn-icon" data-color="rgb(255, 87, 51)" id="divService4">
                                        <img src="../images/pest-icon.svg" />
                                        <span>Feedback</span>
                                    </div>
                                    <div class="services-btn-icon" data-color="rgb(255, 87, 51)" id="divService5">
                                        <img src="../images/security-icon.svg" />
                                        <span>Security</span>
                                    </div>
                                </div>
                                <div class="action-btn-wrapper"></div>
                            </div>

                            <div class="section-head">
                                <div class="section-head-left">
                                    <h5>Track</h5>
                                </div>
                                <div class="section-head-right d-flex align-items-center">
                                    <span class="tz-live" id="tzLive"><i></i><em id="tzLiveText" style="font-style: normal">Connecting</em></span>
                                </div>
                            </div>

                            <div class="tz-toolbar">
                                <div class="tz-search">
                                    <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="11" cy="11" r="7" /><line x1="21" y1="21" x2="16.65" y2="16.65" /></svg>
                                    <input type="text" id="TrackSearch" maxlength="40" autocomplete="off" placeholder="Search porter, floor, zone or status" />
                                    <button type="button" id="tzClear" class="tz-clear" aria-label="Clear search" style="display: none">&times;</button>
                                </div>
                                <div class="tz-chips" role="group" aria-label="Status filter">
                                    <button type="button" class="tz-chip is-active" data-status="ALL" aria-pressed="true"><i class="d-all"></i>All <b>0</b></button>
                                    <button type="button" class="tz-chip" data-status="ACTIVE" aria-pressed="false"><i class="d-active"></i>Active <b>0</b></button>
                                    <button type="button" class="tz-chip" data-status="IDLE" aria-pressed="false"><i class="d-idle"></i>Idle <b>0</b></button>
                                    <button type="button" class="tz-chip" data-status="BREAK" aria-pressed="false"><i class="d-break"></i>Break <b>0</b></button>
                                    <button type="button" class="tz-chip" data-status="UNAVAILABLE" aria-pressed="false"><i class="d-unavailable"></i>Unavailable <b>0</b></button>
                                </div>
                                <div class="tz-selects">
                                    <select id="fltFloor" class="tz-select" aria-label="Floor">
                                        <option value="">All floors</option>
                                    </select>
                                    <select id="fltZone" class="tz-select" aria-label="Zone">
                                        <option value="">All zones</option>
                                    </select>
                                    <select id="fltKitchen" class="tz-select" aria-label="Kitchen" style="display: none">
                                        <option value="">All kitchens</option>
                                    </select>
                                    <button type="button" id="tzReset" class="tz-reset">Reset</button>
                                </div>
                            </div>

                            <div class="table-wrap">
                                <div class="table-responsive tz-grid">
                                    <telerik:RadGrid ID="GridTrack" runat="server" AllowSorting="false" AutoGenerateColumns="false"
                                        Width="100%" Style="background-color: white;" Skin="Metro">
                                        <HeaderStyle />
                                        <ItemStyle HorizontalAlign="Center" />
                                        <AlternatingItemStyle HorizontalAlign="Center" />
                                        <ClientSettings EnableRowHoverStyle="true">
                                            <Scrolling AllowScroll="True" SaveScrollPosition="true" ScrollHeight="600px" UseStaticHeaders="true"></Scrolling>
                                            <ClientEvents OnRowDataBound="DataBound" />
                                            <Selecting AllowRowSelect="false" CellSelectionMode="None" />
                                        </ClientSettings>
                                        <MasterTableView ClientDataKeyNames="REQUESTID,ISUNAVAILABLE,SAMEZONE,PORTERID,NAME,FLOOR,ZONE,BATTERYLEVEL,TAGID,ISBREAK,ENDHOLD,ENDTIME,STATUS,MACID,KITCHEN"
                                            NoMasterRecordsText="NO REQUEST FOUND." TableLayout="Fixed">
                                            <NoRecordsTemplate>
                                                <div class="tz-empty">No porters match the current filters.</div>
                                            </NoRecordsTemplate>
                                            <Columns>
                                                <telerik:GridBoundColumn HeaderText="PORTER" DataField="NAME" UniqueName="NAME">
                                                </telerik:GridBoundColumn>
                                                <telerik:GridBoundColumn HeaderText="FLOOR" DataField="FLOOR" UniqueName="FLOOR">
                                                    <HeaderStyle />
                                                </telerik:GridBoundColumn>
                                                <telerik:GridBoundColumn HeaderText="ZONE" DataField="ZONE" UniqueName="ZONE">
                                                    <HeaderStyle />
                                                </telerik:GridBoundColumn>
                                                <telerik:GridBoundColumn HeaderText="KITCHEN" DataField="KITCHEN" UniqueName="KITCHEN">
                                                    <HeaderStyle />
                                                </telerik:GridBoundColumn>
                                                <telerik:GridBoundColumn HeaderText="STATUS" DataField="STATUS" UniqueName="STATUS">
                                                    <HeaderStyle Width="160px" />
                                                </telerik:GridBoundColumn>
                                                <telerik:GridBoundColumn HeaderText="BATTERY LEVEL" DataField="BATTERYLEVEL" UniqueName="BATTERYLEVEL">
                                                    <HeaderStyle Width="140px" />
                                                </telerik:GridBoundColumn>
                                                <telerik:GridImageColumn HeaderText="BREAK" UniqueName="BREAK" ImageUrl="images/Unchecked.png"
                                                    HeaderStyle-Width="90px">
                                                </telerik:GridImageColumn>
                                                <telerik:GridImageColumn HeaderText="NOT AVAILABLE" UniqueName="ISUNAVAILABLE" ImageUrl="images/Unchecked.png"
                                                    HeaderStyle-Width="110px">
                                                </telerik:GridImageColumn>
                                                <telerik:GridBoundColumn HeaderText="BREAK END-TIME" DataField="ENDTIME" UniqueName="ENDTIME">
                                                    <HeaderStyle Width="130px" />
                                                </telerik:GridBoundColumn>
                                                <telerik:GridImageColumn HeaderText="MESSAGE" Display="true" UniqueName="MESSAGE" ImageUrl="../images/message-icon.png"
                                                    HeaderStyle-Width="90px">
                                                </telerik:GridImageColumn>
                                                <telerik:GridImageColumn HeaderText="BUZZER" Display="true" UniqueName="BUZZER" ImageUrl="../images/buzzer.png"
                                                    HeaderStyle-Width="80px">
                                                </telerik:GridImageColumn>
                                                <telerik:GridImageColumn HeaderText="LOCATE" UniqueName="LOCATE" ImageUrl="../images/location.png"
                                                    HeaderStyle-Width="80px">
                                                </telerik:GridImageColumn>
                                                <telerik:GridImageColumn HeaderText="RELEASE" UniqueName="RELEASE" ImageUrl="../images/release.png"
                                                    HeaderStyle-Width="90px">
                                                </telerik:GridImageColumn>
                                                <telerik:GridImageColumn HeaderText="END SHIFT" UniqueName="ENDSHIFT" ImageUrl="images/close.png"
                                                    HeaderStyle-Width="110px">
                                                </telerik:GridImageColumn>
                                            </Columns>
                                        </MasterTableView>
                                    </telerik:RadGrid>
                                </div>
                            </div>

                            <div class="tz-foot">
                                <span>Showing <b id="tzShown">0</b> of <b id="tzTotal">0</b> porters</span>
                                <span id="tzUpdated"></span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal fade" id="ModalCancel" tabindex="-1" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered modal-sm">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h6 class="modal-title">BREAK END TIME &middot; <span id="PorName"></span></h6>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="width: 20px; height: 20px;">
                                <img src="../images/close-white.svg" alt="">
                            </button>
                        </div>
                        <div class="modal-body">
                            <label class="tz-modal-label" for="txtReqTime">End time</label>
                            <input type="time" id="txtReqTime" class="form-control">
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-outline" data-bs-dismiss="modal">Cancel</button>
                            <button type="button" class="btn btn-secondary" onclick="SaveEndTime()">Save</button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal fade" id="ModalConfirm" tabindex="-1" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered modal-sm">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h6 class="modal-title" id="cfmTitle">Confirm</h6>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="width: 20px; height: 20px;">
                                <img src="../images/close-white.svg" alt="">
                            </button>
                        </div>
                        <div class="modal-body">
                            <p id="cfmText" class="mb-0"></p>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-outline" data-bs-dismiss="modal">Cancel</button>
                            <button type="button" class="btn btn-secondary" id="cfmOk">Confirm</button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal fade" id="modalReqAlert" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered modal-md">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title" id="NRSuccess">Success</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                                <img src="../images/close-white.svg">
                            </button>
                        </div>
                        <div class="modal-body">
                            <div class="row">
                                <div class="col-md-12">
                                    <div class="mb-3 text-center">
                                        <img src="../images/icon-success.gif" alt="Icon Success">
                                    </div>
                                    <div class="mb-3 text-center">
                                        <span id="LBLRequestResult"></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal fade" id="ModalMessage" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h6 class="modal-title">MESSAGE TO &nbsp;<span id="MessageTo"></span></h6>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="width: 20px; height: 20px;">
                                <img src="../images/close-white.svg">
                            </button>
                        </div>
                        <div class="modal-body">
                            <label class="tz-modal-label" for="search_TrackMsg">Preset message</label>
                            <select name="selectFloor" id="search_TrackMsg" tabindex="10" class="form-control search_test" onchange="OnChangeRemarks(this,'TextMessage');return false;" style="margin-bottom: 16px; width: 100%; background-color: white !important;"></select>
                            <label class="tz-modal-label" for="TextMessage" style="margin-top: 16px;">Custom message</label>
                            <textarea name="TextMessage" id="TextMessage" rows="4" maxlength="120" class="form-control"
                                style="resize: none; font-weight: 600;" tabindex="4"></textarea>
                            <div class="tz-count"><span id="tzMsgCount">0</span>/120</div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-outline" data-bs-dismiss="modal">Cancel</button>
                            <button type="button" class="btn btn-secondary" onclick="SendMessage(); return false;">Send</button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal fade" id="ModalChangepwd" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h6 class="modal-title"><span id="canReqIDpwd"></span>
                                &nbsp;&nbsp;CHANGE PASSWORD</h6>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="width: 20px; height: 20px;">
                                <img src="../images/close-white.svg">
                            </button>
                        </div>
                        <div class="headFoot" style="height: 0px; margin-top: -2px;">
                        </div>
                        <div id="Div2pwd" align="center" style="overflow-y: auto;">
                            <div id="CancelReasonContentpwd" class="Content" style="min-height: 320px">
                                <div id="DivCPContent" class="ContentCP" align="center" style="margin-top: 25px;">
                                    <table class="Custfont" style="min-width: 350px; min-height: 160px; font-size: 14px; font-weight: 500;"
                                        cellpadding="5" cellspacing="5">
                                        <tr>
                                            <td>Current Password
                                            </td>
                                            <td align="center">
                                                <asp:TextBox ID="TxtCurPassword" runat="server" Width="180px" class="txtpwd" ClientIDMode="Static"
                                                    Style="border: 1px solid #ded6d6 !important; margin-bottom: 0px !important; padding-left: 5px"
                                                    TextMode="Password"></asp:TextBox>
                                                <asp:Label ID="ErCurrent" runat="server" Text="*" ForeColor="Red" Font-Size="Medium"
                                                    ClientIDMode="Static" CssClass="Custfont" Style="visibility: hidden"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>New Password
                                            </td>
                                            <td align="center">
                                                <asp:TextBox ID="TxtPassword" runat="server" Width="180px" class="txtpwd" ClientIDMode="Static"
                                                    Style="border: 1px solid #ded6d6 !important; margin-bottom: 0px !important; padding-left: 5px"
                                                    TextMode="Password"></asp:TextBox>
                                                <asp:Label ID="ErPassword" runat="server" Text="*" ForeColor="Red" Font-Size="Medium"
                                                    ClientIDMode="Static" CssClass="Custfont" Style="visibility: hidden"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Confirm Password
                                            </td>
                                            <td align="center">
                                                <asp:TextBox ID="TxtConfirmPassword" runat="server" Width="180px" class="txtpwd" ClientIDMode="Static"
                                                    Style="border: 1px solid #ded6d6 !important; margin-bottom: 0px !important; padding-left: 5px"
                                                    TextMode="Password"></asp:TextBox>
                                                <asp:Label ID="ErCPassword" runat="server" Text="*" ForeColor="Red" Font-Size="Medium"
                                                    ClientIDMode="Static" CssClass="Custfont" Style="visibility: hidden"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td colspan="2">
                                                <table width="90%" align="center">
                                                    <tr>
                                                        <td valign="middle" align="center"></td>
                                                        <td align="right">
                                                            <div class="section-head-right d-flex align-items-center">
                                                            </div>
                                                            <div class="export-link" onclick="ValidatePassword()">
                                                                <a href="#" class="btn btn-secondary">
                                                                    <img src="../images/memo.png" alt="Change">
                                                                    Change
                                                                </a>
                                                            </div>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <div style="text-align: justify;">
                                    <span style="color: red;">*</span>
                                    <div id="message">
                                        <h6>Password must contain the following:</h6>
                                        <p id="letter" class="invalid">A lowercase letter</p>
                                        <p id="capital" class="invalid">A capital (uppercase) letter</p>
                                        <p id="splChar" class="invalid">A special character [!@#$%^&*()\-+.] letter</p>
                                        <p id="number" class="invalid">A number</p>
                                        <p id="length" class="invalid">Minimum 6 characters</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <script src="../js/bootstrap.bundle.min.js"></script>
            <script src="../js/jquery.sumoselect.min.js"></script>
            <script src="../js/style.js"></script>
        </form>
    </center>
</body>
</html>
