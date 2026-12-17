<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Roles.aspx.cs" Inherits="Master_Roles" %>

<html lang="en">
<head>
    <title>Role Management | DIAL50</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="icon" href="../favicon.png" />
    <link rel="stylesheet" type="text/css" href="../css/bootstrap.min.css" />
    <link rel="stylesheet" type="text/css" href="../css/sumoselect.min.css">
    <link rel="stylesheet" type="text/css" href="../css/style.css" />
    <link rel="stylesheet" type="text/css" href="../css/RoleManagement.css" />
    <link href="../css/changepwd.css" rel="stylesheet" />
    <script src="../js/jquery-3.6.4.min.js" type="text/javascript"></script>
    <script src="../js/bootstrap.bundle.min.js"></script>
    <script src="../js/jquery.sumoselect.min.js"></script>
    <script src="../js/aes.js" type="text/javascript"></script>
    <script src="../js/RoleManagement.js" type="text/javascript"></script>
    <script src="../js/bulk.js" type="text/javascript"></script>
    <script src="../js/ChangePassword.js" type="text/javascript"></script>

    <telerik:RadCodeBlock ID="RadCodeBlock" runat="server">
        <script type="text/javascript">
            var dataSet = [], hurl = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/Master/",
                urlPageValidation = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/MasterPage/Service/Service.aspx?",
                CryptoKey = '<%=ConfigurationManager.AppSettings["CryptoKey"].ToString() %>',
                CryptoPwd = '<%=ConfigurationManager.AppSettings["CryptoIV"].ToString() %>',
                ConProtocol = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>';

            var currentUser = {
                userId: '<%=Session["UserID"] != null ? Session["UserID"].ToString() : "" %>',
                userName: '<%=Session["UserName"] != null ? Session["UserName"].ToString() : "System Administrator" %>',
                userRole: '<%=Session["UserRole"] != null ? Session["UserRole"].ToString() : "Super Admin" %>'
            };
        </script>
    </telerik:RadCodeBlock>

    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <style type="text/css">
        @font-face {
            font-family: 'Inter';
            font-weight: 400;
            src: url('../webfonts/Inter-Regular.woff2') format('woff2');
        }

        @font-face {
            font-family: 'Inter';
            font-weight: 500;
            src: url('../webfonts/Inter-Medium.woff2') format('woff2');
        }

        @font-face {
            font-family: 'Inter';
            font-weight: 600;
            src: url('../webfonts/Inter-SemiBold.woff2') format('woff2');
        }

        @font-face {
            font-family: 'Inter';
            font-weight: 700;
            src: url('../webfonts/Inter-Bold.woff2') format('woff2');
        }

        :root {
            --navy: #04475B;
            --side: #02465C;
            --teal: #007A9A;
            --amber: #FDB913;
            --page: #F3F6F8;
            --line: #E1E8ED;
            --ink: #102A36;
            --muted: #5F7484;
            --font: 'Plus Jakarta Sans','Inter','Segoe UI',Arial,sans-serif
        }

        body {
            background: var(--page);
            font-family: var(--font);
            color: var(--ink);
        }

        #mainRightPanel, #mainRightPanel button, #mainRightPanel input, #mainRightPanel select, #mainRightPanel textarea, .modal-content, .modal-content .form-control, .modal-overlay, .modal-overlay button, .modal-overlay input, .cancel-modal, .cancel-modal button, .dash-toast-notification {
            font-family: var(--font) !important;
            -webkit-font-smoothing: antialiased
        }

        .screen-left-panel,
        .screen-left-panel .screen-left-sticky,
        #leftNavigationPanel.screen-left-panel,
        #leftNavigationPanel .screen-left-sticky {
            background: #02465C !important;
            background-color: #02465C !important;
            background-image: none !important;
            color: #fff !important;
            border-right: 1px solid rgba(255,255,255,.12) !important;
        }

        #leftNavigationPanel .left-panel-inner {
            display: flex;
            flex-direction: column;
            height: 100%;
            padding: 16px 12px 14px;
            box-sizing: border-box
        }

        #leftNavigationPanel .left-brand {
            padding: 2px 2px 12px
        }

        #leftNavigationPanel .left-brand-image {
            width: 100%;
            height: 88px;
            border-radius: 12px;
            overflow: hidden;
            position: relative;
            box-shadow: 0 6px 16px rgba(0,0,0,.3)
        }

            #leftNavigationPanel .left-brand-image img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                display: block
            }

            #leftNavigationPanel .left-brand-image::after {
                content: "";
                position: absolute;
                left: 0;
                right: 0;
                bottom: 0;
                height: 55%;
                background: linear-gradient(to top,rgba(2,70,92,.92) 0%,rgba(2,70,92,.35) 55%,rgba(2,70,92,0) 100%)
            }

        #leftNavigationPanel .left-brand-text {
            padding: 10px 4px 0
        }

        #leftNavigationPanel .left-brand-welcome {
            display: block;
            color: var(--amber);
            font-size: 13px;
            font-weight: 700;
            letter-spacing: .3px
        }

        #leftNavigationPanel .left-brand-text h6 {
            margin: 1px 0 0;
            color: #fff;
            font-size: 15px;
            font-weight: 700;
            line-height: 18px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis
        }

        #leftNavigationPanel .left-brand-text p {
            margin: 1px 0 0;
            color: rgba(255,255,255,.66);
            font-size: 11.5px;
            font-weight: 600;
            line-height: 14px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis
        }

        #leftNavigationPanel .left-nav {
            flex: 1 1 auto;
            overflow-y: auto;
            margin: 0 -2px;
            padding: 0 2px
        }

            #leftNavigationPanel .left-nav::-webkit-scrollbar {
                width: 6px
            }

            #leftNavigationPanel .left-nav::-webkit-scrollbar-thumb {
                background: rgba(255,255,255,.18);
                border-radius: 4px
            }

        #leftNavigationPanel .left-nav-section {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 6px;
            padding: 14px 10px 6px;
            color: rgba(255,255,255,.5);
            font-size: 11px;
            font-weight: 700;
            letter-spacing: .6px;
            text-transform: uppercase
        }

        #leftNavigationPanel .left-nav-section-toggle {
            cursor: pointer;
            border-radius: 8px
        }

            #leftNavigationPanel .left-nav-section-toggle:hover {
                background: rgba(255,255,255,.06);
                color: rgba(255,255,255,.78)
            }

        #leftNavigationPanel .left-nav-list {
            list-style: none;
            margin: 0 0 4px;
            padding: 0
        }

        #leftNavigationPanel .left-nav-masters {
            display: none
        }

            #leftNavigationPanel .left-nav-masters.is-open {
                display: block
            }

        #leftNavigationPanel .left-nav-item > a,
        #leftNavigationPanel .left-nav-item > .left-nav-row {
            display: flex;
            align-items: center;
            gap: 11px;
            padding: 10px 12px;
            border-radius: 9px;
            color: rgba(255,255,255,.86);
            font-size: 13.5px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            position: relative;
            transition: background .15s ease,color .15s ease
        }

            #leftNavigationPanel .left-nav-item > a:hover,
            #leftNavigationPanel .left-nav-item > .left-nav-row:hover {
                background: rgba(255,255,255,.08);
                color: #fff
            }

        #leftNavigationPanel .left-nav-item.is-active > .left-nav-row,
        #leftNavigationPanel .left-nav-item.is-active > a {
            background: rgba(255,255,255,.13);
            color: #fff;
            font-weight: 700
        }

            #leftNavigationPanel .left-nav-item.is-active > .left-nav-row::before,
            #leftNavigationPanel .left-nav-item.is-active > a::before {
                content: "";
                position: absolute;
                left: 0;
                top: 7px;
                bottom: 7px;
                width: 4px;
                border-radius: 0 4px 4px 0;
                background: var(--amber)
            }

        #leftNavigationPanel .left-nav-icon {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 22px;
            flex-shrink: 0;
            color: rgba(255,255,255,.92)
        }

            #leftNavigationPanel .left-nav-icon img,
            #leftNavigationPanel .left-footer-logout img {
                width: 18px;
                height: 18px;
                object-fit: contain;
                filter: brightness(0) invert(1);
                opacity: .92;
                display: block
            }

        #leftNavigationPanel .left-nav-text {
            flex: 1;
            min-width: 0;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis
        }

        #leftNavigationPanel .left-nav-chevron {
            display: inline-flex;
            align-items: center;
            flex-shrink: 0;
            transition: transform .2s ease
        }

            #leftNavigationPanel .left-nav-chevron img {
                width: 14px;
                height: 14px;
                object-fit: contain;
                filter: brightness(0) invert(1);
                opacity: .75;
                display: block
            }

            #leftNavigationPanel .left-nav-chevron.is-rotated {
                transform: rotate(90deg)
            }

        #leftNavigationPanel .left-nav-children {
            display: none;
            list-style: none;
            margin: 2px 0 8px 12px;
            padding: 0 0 0 10px;
            border-left: 1.5px solid rgba(255,255,255,.18)
        }

            #leftNavigationPanel .left-nav-children.is-open {
                display: block
            }

            #leftNavigationPanel .left-nav-children li {
                margin: 0
            }

        #leftNavigationPanel .home-child-link {
            display: block;
            width: 100%;
            padding: 5px 8px;
            border: 0;
            border-radius: 7px;
            background: transparent;
            color: rgba(255,255,255,.72);
            font-family: var(--font);
            font-size: 11px;
            font-weight: 500;
            letter-spacing: .1px;
            line-height: 1.3;
            text-align: left;
            cursor: pointer;
            transition: background .15s ease,color .15s ease;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis
        }

            #leftNavigationPanel .home-child-link::before {
                content: "–";
                color: var(--amber);
                margin-right: 6px;
                font-weight: 700
            }

            #leftNavigationPanel .home-child-link:hover {
                background: rgba(255,255,255,.09);
                color: #fff
            }

        #leftNavigationPanel .left-footer {
            flex: 0 0 auto;
            margin-top: 10px;
            padding-top: 14px;
            border-top: 1px solid rgba(255,255,255,.14);
            display: flex;
            align-items: center;
            gap: 10px
        }

        #leftNavigationPanel .left-footer-avatar {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: rgba(255,255,255,.18);
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 13px;
            font-weight: 700;
            flex-shrink: 0
        }

        #leftNavigationPanel .left-footer-info {
            display: flex;
            flex-direction: column;
            min-width: 0;
            flex: 1
        }

        #leftNavigationPanel .left-footer-name {
            color: #fff;
            font-size: 13px;
            font-weight: 700;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis
        }

        #leftNavigationPanel .left-footer-sub {
            color: rgba(255,255,255,.6);
            font-size: 11px;
            font-weight: 600
        }

        #leftNavigationPanel .left-footer-logout {
            width: 32px;
            height: 32px;
            border: 0;
            border-radius: 8px;
            background: transparent;
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            flex-shrink: 0;
            transition: background .15s ease
        }

            #leftNavigationPanel .left-footer-logout:hover {
                background: rgba(255,255,255,.14)
            }

        #mainRightPanel.screen-right-panel {
            min-width: 0;
            padding: 0 !important;
            background: var(--page) !important;
            border: 1px solid var(--line) !important;
            border-radius: 16px;
            color: var(--ink);
            font-size: 13px;
            text-align: left;
            overflow: visible !important;
            min-height: 0 !important
        }

        #mainRightPanel * {
            box-sizing: border-box
        }

        .app-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            flex-wrap: wrap;
            background: #fff;
            border-bottom: 1px solid var(--line);
            border-radius: 16px 16px 0 0;
            padding: 6px 16px;
            min-height: 54px;
            position: relative;
            z-index: 50
        }

        .top-left {
            display: flex;
            align-items: center;
            gap: 12px;
            min-width: 0
        }

        .crumb {
            font-size: 11px;
            font-weight: 600;
            color: var(--muted);
            letter-spacing: .7px;
            text-transform: uppercase;
            line-height: 15px
        }

            .crumb b {
                color: var(--ink);
                font-weight: 700
            }

        #dashboardMainTitle {
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 2px 0 0;
            font-size: 22px;
            line-height: 28px;
            font-weight: 800;
            color: var(--navy);
            letter-spacing: -.3px
        }

        .top-right {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
            margin-left: auto
        }

        #watchTutorial {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            height: 24px;
            padding: 0 10px;
            border: 1px solid var(--line);
            border-radius: 20px;
            background: #fff;
            color: var(--teal);
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            letter-spacing: 0
        }

        .user-profile-wrap {
            position: relative;
            display: flex;
            align-items: center
        }

        .user-chip {
            display: flex;
            align-items: center;
            gap: 8px;
            height: 34px;
            padding: 0 10px 0 6px;
            border: 1px solid var(--line);
            border-radius: 12px;
            background: #fff;
            cursor: pointer;
            transition: background .15s ease,border-color .15s ease
        }

            .user-chip:hover {
                background: #F3FAFC;
                border-color: var(--teal)
            }

        .user-avatar {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: var(--navy);
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0
        }

            .user-avatar svg {
                width: 14px;
                height: 14px;
                fill: none;
                stroke: #fff;
                stroke-width: 2
            }

        .user-name {
            font-size: 12.5px;
            font-weight: 700;
            color: var(--ink);
            line-height: 16px;
            white-space: nowrap;
            text-transform: uppercase
        }

        .user-caret {
            width: 14px;
            height: 14px;
            stroke: var(--muted);
            fill: none;
            stroke-width: 2;
            flex-shrink: 0
        }

        .user-dropdown {
            display: none;
            position: absolute;
            top: 42px;
            right: 0;
            min-width: 176px;
            padding: 6px;
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 12px;
            box-shadow: 0 12px 28px rgba(4,40,55,.16);
            z-index: 3500;
            text-align: left
        }

            .user-dropdown.is-open {
                display: block
            }

        .user-dropdown-btn {
            display: flex;
            align-items: center;
            gap: 9px;
            width: 100%;
            padding: 9px 11px;
            border: 0;
            border-radius: 8px;
            background: transparent;
            color: var(--ink);
            font-size: 12.5px;
            font-weight: 600;
            text-align: left;
            cursor: pointer
        }

            .user-dropdown-btn:hover {
                background: #F3FAFC;
                color: var(--navy)
            }

            .user-dropdown-btn.is-logout {
                color: var(--navy);
                border-top: 1px solid var(--line);
                margin-top: 4px;
                padding-top: 10px;
                border-radius: 0 0 8px 8px
            }

            .user-dropdown-btn svg {
                width: 15px;
                height: 15px;
                stroke: currentColor;
                fill: none;
                stroke-width: 1.9;
                flex-shrink: 0
            }

        .app-content {
            padding: 10px 12px 12px
        }

        .modal-content {
            border: 0 !important;
            border-radius: 16px !important;
            box-shadow: 0 24px 60px rgba(4,71,91,.28) !important;
            background: #fff
        }

            .modal-content .modal-body {
                padding: 18px 20px !important;
                color: #102A36
            }

        .page-tabs {
            display: flex;
            gap: 6px;
            margin: 0 0 12px;
            border-bottom: 2px solid var(--line)
        }

        .page-tab {
            color: var(--muted);
            font-family: var(--font);
            font-weight: 700;
            font-size: 13px;
            padding: 10px 18px
        }

            .page-tab:hover {
                color: var(--navy);
                background: #EEF6F9
            }

            .page-tab.active {
                color: var(--navy);
                background: rgba(4,71,91,.05);
                border-bottom-color: var(--amber)
            }

            .page-tab .page-tab-icon {
                filter: brightness(0) saturate(100%) invert(40%) sepia(10%) saturate(700%) hue-rotate(160deg) brightness(95%)
            }

            .page-tab.active .page-tab-icon, .page-tab:hover .page-tab-icon {
                filter: brightness(0) saturate(100%) invert(17%) sepia(70%) saturate(1500%) hue-rotate(168deg) brightness(92%) contrast(98%);
                opacity: 1
            }

        .rm-sub {
            display: flex;
            align-items: center;
            gap: 8px;
            margin: 0 2px 10px;
            color: var(--muted);
            font-size: 12.5px;
            font-weight: 500
        }

            .rm-sub i {
                color: #9CA3AF;
                font-size: 12px
            }

        .rm-toolbar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 10px;
            margin-bottom: 10px;
            padding: 10px 12px;
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 14px;
            box-shadow: 0 3px 10px rgba(16,42,54,.05)
        }

            .rm-toolbar .rm-right {
                display: flex;
                align-items: center;
                flex-wrap: wrap;
                gap: 10px;
                margin-left: auto
            }

        #mainRightPanel .dept-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 36px;
            padding: 0 16px;
            border: 0;
            border-radius: 9px;
            background: var(--amber);
            color: var(--ink);
            font-size: 12.5px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer
        }

            #mainRightPanel .dept-btn:hover {
                background: #FFC93C;
                color: var(--ink)
            }

            #mainRightPanel .dept-btn svg {
                width: 17px;
                height: 17px;
                fill: none;
                stroke: currentColor;
                stroke-width: 2.2;
                stroke-linecap: round;
                stroke-linejoin: round
            }

        .rm-toolbar .btn-refresh {
            height: 36px;
            padding: 0 14px;
            border: 1px solid var(--navy);
            border-radius: 10px;
            background: #fff;
            gap: 8px
        }

            .rm-toolbar .btn-refresh:hover {
                background: #EEF6F9;
                border-color: var(--navy);
                box-shadow: none
            }

            .rm-toolbar .btn-refresh .refresh-text {
                color: var(--navy);
                font-size: 13px
            }

            .rm-toolbar .btn-refresh .refresh-icon {
                filter: brightness(0) saturate(100%) invert(17%) sepia(70%) saturate(1500%) hue-rotate(168deg) brightness(92%) contrast(98%);
                opacity: 1
            }

        .rm-toolbar .search-input-wrapper {
            flex: 0 0 260px;
            min-width: 200px
        }

            .rm-toolbar .search-input-wrapper input {
                height: 36px;
                padding: 0 10px 0 38px;
                border: 1px solid #C9D6DE;
                border-radius: 8px;
                background: #fff;
                color: var(--ink);
                font-size: 12.5px;
                font-weight: 500
            }

                .rm-toolbar .search-input-wrapper input:focus {
                    border-color: var(--teal);
                    box-shadow: 0 0 0 3px rgba(0,122,154,.14);
                    background: #fff
                }

        .rm-toolbar .filter-actions {
            display: flex;
            align-items: center
        }

        .rm-toolbar .filter-select {
            height: 36px;
            padding: 0 32px 0 12px;
            border: 1px solid #C9D6DE;
            border-radius: 8px;
            background: #fff;
            color: var(--ink);
            font-size: 12.5px;
            font-weight: 600;
            min-width: 130px
        }

            .rm-toolbar .filter-select:focus {
                border-color: var(--teal);
                box-shadow: 0 0 0 3px rgba(0,122,154,.14)
            }

        .roles-table-wrapper {
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 14px;
            box-shadow: 0 10px 26px rgba(4,71,91,.09);
            overflow: hidden
        }

        .roles-table thead {
            background: var(--navy)
        }

        .roles-table th {
            background: var(--navy);
            color: #fff;
            border-bottom: 0;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: .3px;
            padding: 12px 14px
        }

        .roles-table td {
            padding: 12px 14px;
            border-bottom: 1px solid var(--line);
            color: var(--ink);
            font-size: 13px
        }

        .roles-table tbody tr:hover td {
            background: #EEF6F9
        }

        .role-name {
            color: var(--ink);
            font-weight: 700
        }

        .dept-badge {
            background: #E3F1F5;
            color: var(--navy);
            border-color: #B8D5DE
        }

            .dept-badge.empty {
                background: #F1F4F7;
                color: var(--muted);
                border-color: var(--line)
            }

        .tenant-switch input:checked + .tenant-slider {
            background: #16A34A
        }

        .role-management-page .action-btn.edit-btn:hover {
            border-color: var(--teal);
            background: #F3FAFC;
            box-shadow: 0 4px 12px rgba(0,122,154,.2)
        }

            .role-management-page .action-btn.edit-btn:hover img {
                filter: brightness(0) saturate(100%) invert(35%) sepia(60%) saturate(1500%) hue-rotate(160deg) brightness(90%)
            }

        .role-management-page .mark-all-read {
            color: var(--teal)
        }

            .role-management-page .mark-all-read:hover {
                background: #F3FAFC
            }

        .role-management-page .notification-item.unread {
            background: #ECF8F2;
            border-left-color: #16A34A
        }

            .role-management-page .notification-item.unread:hover {
                background: #DCFCE7
            }

        .role-management-page .notification-item .unread-dot {
            background: #16A34A
        }

        .form-input[type="text"]:focus, .dept-dropdown-btn:focus {
            border-color: var(--teal);
            box-shadow: 0 0 0 3px rgba(0,122,154,.14)
        }

        .dept-mini-btn:hover {
            background: #E3F1F5;
            border-color: #B8D5DE;
            color: var(--navy)
        }

        .dept-checkbox-item input[type="checkbox"] {
            accent-color: var(--navy)
        }

        .permissions-grid {
            background: linear-gradient(135deg,#F7FAFB 0%,#EDF3F6 100%);
            border-color: rgba(4,71,91,.1);
            box-shadow: inset 0 2px 4px rgba(255,255,255,.9), 0 4px 16px rgba(4,71,91,.05)
        }

        .permission-group-title {
            border-bottom-color: rgba(4,71,91,.12)
        }

        .permission-item:hover {
            border-color: rgba(4,71,91,.2)
        }

        .modal-container .modal-title .modal-icon {
            width: 24px;
            height: 24px;
            filter: brightness(0) saturate(100%) invert(35%) sepia(89%) saturate(1200%) hue-rotate(160deg) brightness(90%) contrast(95%);
        }

        @media (max-width: 900px) {
            .rm-toolbar .search-input-wrapper {
                flex: 1 1 100%;
            }
        }

        @keyframes tutorialBlink {
            0%, 100% {
                opacity: 1;
                transform: scale(1);
            }

            50% {
                opacity: .35;
                transform: scale(1.25);
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <telerik:RadScriptManager ID="RadScriptManager" runat="server"></telerik:RadScriptManager>

        <asp:HiddenField ID="hfUserId" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="hfUserRole" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="hfUserName" runat="server" ClientIDMode="Static" />

        <div id="tutorialPopup" style="position: fixed; inset: 0; background: rgba(0,0,0,.55); backdrop-filter: blur(4px); display: none; justify-content: center; align-items: center; z-index: 100001;">
            <div style="width: 910px; max-width: 95%; background: #fff; border-radius: 16px; overflow: hidden; box-shadow: 0 24px 60px rgba(0,0,0,.35);">
                <div style="height: 68px; padding: 12px 18px; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #ECECEC; background: #fff;">
                    <div style="display: flex; align-items: center; gap: 12px;">
                        <div style="width: 34px; height: 34px; border-radius: 50%; background: #DBEAFE; color: #1E40AF; display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 16px;">?</div>
                        <div>
                            <h3 style="margin: 0; font-size: 17px; color: #111827; font-weight: 700;">Video Tutorial</h3>
                            <p style="margin: 1px 0 0; font-size: 12px; color: #6B7280;">A quick walkthrough of the admin console</p>
                        </div>
                    </div>
                    <button type="button" id="closeTutorial" style="width: 36px; height: 36px; border: none; border-radius: 50%; background: #F3F4F6; color: #4B5563; font-size: 18px; font-weight: 700; cursor: pointer; display: flex; align-items: center; justify-content: center;">&#10005;</button>
                </div>
                <div style="background: #1B1B1B; min-height: 400px; display: flex; align-items: center; justify-content: center;">
                    <video id="tutorialVideo" controls preload="metadata" style="width: 100%; display: block; background: #000; min-height: 400px; max-height: 500px;">
                        <source src="/videos/AdminTutorial.mp4" type="video/mp4">
                        Your browser does not support the video tag.
                   
                    </video>
                </div>
            </div>
        </div>

        <script>
            (function () {
                function initTutorialPopup() {
                    var popup = document.getElementById("tutorialPopup");
                    var video = document.getElementById("tutorialVideo");
                    var watch = document.getElementById("watchTutorial");
                    var close = document.getElementById("closeTutorial");

                    if (!popup || !watch || !close) return;

                    watch.addEventListener("click", function () {
                        popup.style.display = "flex";
                        if (video) {
                            video.currentTime = 0;
                            setTimeout(function () {
                                video.play().catch(function (e) {
                                    console.log("Autoplay blocked or video not ready:", e);
                                });
                            }, 50);
                        }
                    });

                    function closeTutorial() {
                        popup.style.display = "none";
                        if (video) {
                            video.pause();
                            video.currentTime = 0;
                        }
                    }

                    close.addEventListener("click", closeTutorial);

                    popup.addEventListener("click", function (e) {
                        if (e.target === popup) closeTutorial();
                    });

                    document.addEventListener("keydown", function (e) {
                        if (e.key === "Escape" && popup.style.display === "flex") {
                            closeTutorial();
                        }
                    });
                }

                if (document.readyState === "loading") {
                    document.addEventListener("DOMContentLoaded", initTutorialPopup);
                } else {
                    initTutorialPopup();
                }
            })();
        </script>

        <div id="loader" class="loader-wrapper">
            <img src="../images/Traczo.svg" alt="Traczo">
        </div>

        <div class="main-wrapper">
            <div class="main-screen-wrap">
                <div class="main-screen-inner">

                    <div class="screen-left-panel" id="leftNavigationPanel">
                        <div class="screen-left-sticky">
                            <div class="left-panel-inner">
                                <div class="left-brand">
                                    <div class="left-brand-image">
                                        <img src="../images/hospital.jpg" alt="Hospital">
                                    </div>
                                    <div class="left-brand-text">
                                        <span class="left-brand-welcome">Welcome</span>
                                        <h6>Apollo Hospitals</h6>
                                        <p>Jubilee Hills, Hyderabad</p>
                                    </div>
                                </div>
                                <nav class="left-nav">
                                    <div class="left-nav-section">Operations</div>
                                    <ul class="left-nav-list">
                                        <li class="left-nav-item is-open" id="homeNavItem">
                                            <div class="left-nav-row" onclick="handleHomeMenuClick(event);">
                                                <span class="left-nav-icon">
                                                    <img src="../images/home.png" alt="Home"></span>
                                                <span class="left-nav-text">Home</span>
                                                <span class="left-nav-chevron" id="homeExpandArrow">
                                                    <img src="../images/right-arrow.png" alt=""></span>
                                            </div>
                                            <ul id="homeChildDashboardsList" class="left-nav-children">
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divExecutiveDashboard" onclick="goHomeTab('divExecutiveDashboard');">Executive / Operations</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divCommandCenter" onclick="goHomeTab('divCommandCenter');">Department Command</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divWorkforce" onclick="goHomeTab('divWorkforce');">Workforce Optimization</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divAIModules" onclick="goHomeTab('divAIModules');">AI Modules</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divPatientExp" onclick="goHomeTab('divPatientExp');">Patient Experience</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divPredictive" onclick="goHomeTab('divPredictive');">Predictive Demand</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divSLA" onclick="goHomeTab('divSLA');">SLA &amp; Compliance</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divTraczo" onclick="goHomeTab('divTraczo');">Dial 50 Tasks</button>
                                                </li>
                                            </ul>
                                        </li>
                                        <li class="left-nav-item"><a href="#" onclick="redirectFloorwiseTrac(); return false;"><span class="left-nav-icon">
                                            <img src="../images/world-map.png" alt="Map"></span><span class="left-nav-text">Map</span></a></li>
                                        <li class="left-nav-item"><a href="../Reports/Report.aspx"><span class="left-nav-icon">
                                            <img src="../images/clipboard.png" alt="Reports"></span><span class="left-nav-text">Reports</span></a></li>
                                        <li class="left-nav-item"><a href="../Track/TrackNew.aspx"><span class="left-nav-icon">
                                            <img src="../images/doc.png" alt="Track"></span><span class="left-nav-text">Track</span></a></li>
                                        <li class="left-nav-item"><a href="../Planner/Planner.aspx"><span class="left-nav-icon">
                                            <img src="../images/spiral-calendar.png" alt="Planner"></span><span class="left-nav-text">Planner</span></a></li>
                                        <li class="left-nav-item"><a href="../admin/bulk.aspx"><span class="left-nav-icon">
                                            <img src="../images/upload-task.png" alt="Upload Tasks"></span><span class="left-nav-text">Upload Tasks</span></a></li>
                                    </ul>

                                    <%--                                    <div class="left-nav-section left-nav-section-toggle" onclick="toggleSection(event, 'mastersMenuList', 'mastersChevron');">
                                        <span>Masters &amp; settings</span>
                                        <span class="left-nav-chevron is-rotated" id="mastersChevron">
                                            <img src="../images/right-arrow.png" alt=""></span>
                                    </div>
                                    <ul class="left-nav-list left-nav-masters is-open" id="mastersMenuList">
                                        <li class="left-nav-item"><a href="../Master/Break.aspx"><span class="left-nav-icon">
                                            <img src="../images/Break.png" alt="Breaks"></span><span class="left-nav-text">Breaks</span></a></li>
                                        <li class="left-nav-item"><a href="../Master/Category.aspx"><span class="left-nav-icon">
                                            <img src="../images/category-master.png" alt="Task Types"></span><span class="left-nav-text">Task Types</span></a></li>
                                        <li class="left-nav-item"><a href="../Master/Porter.aspx"><span class="left-nav-icon">
                                            <img src="../images/porter-master.png" alt="Operative Master"></span><span class="left-nav-text">Operative Master</span></a></li>
                                        <li class="left-nav-item"><a href="../Master/Users.aspx"><span class="left-nav-icon">
                                            <img src="../images/porter-master.png" alt="User Master"></span><span class="left-nav-text">User Master</span></a></li>
                                        <li class="left-nav-item is-active"><a href="../Master/Roles.aspx"><span class="left-nav-icon">
                                            <img src="../images/UserRole.png" alt="Role Master"></span><span class="left-nav-text">Role Master</span></a></li>
                                        <li class="left-nav-item"><a href="../Master/Equipment.aspx"><span class="left-nav-icon">
                                            <img src="../images/category-master.png" alt="Equipment Master"></span><span class="left-nav-text">Equipment Master</span></a></li>
                                        <li class="left-nav-item"><a href="../Master/Locations.aspx"><span class="left-nav-icon">
                                            <img src="../images/location.png" alt="Location Master"></span><span class="left-nav-text">Location Master</span></a></li>
                                        <li class="left-nav-item"><a href="../Master/Department.aspx"><span class="left-nav-icon">
                                            <img src="../images/location.png" alt="Department Master"></span><span class="left-nav-text">Department Master</span></a></li>
                                        <li class="left-nav-item"><a href="../Master/Group.aspx"><span class="left-nav-icon">
                                            <img src="../images/group-master.png" alt="Group Master"></span><span class="left-nav-text">Group Master</span></a></li>
                                        <li class="left-nav-item"><a href="../Master/Remarks.aspx"><span class="left-nav-icon">
                                            <img src="../images/memo.png" alt="Remarks Master"></span><span class="left-nav-text">Remarks Master</span></a></li>
                                    </ul>--%>

                                    <%--                                    <div class="left-nav-section left-nav-section-toggle" onclick="toggleSection(event, 'foodMenuList', 'foodChevron');">
                                        <span>Food services</span>
                                        <span class="left-nav-chevron" id="foodChevron">
                                            <img src="../images/right-arrow.png" alt=""></span>
                                    </div>
                                    <ul class="left-nav-list left-nav-masters" id="foodMenuList">
                                        <li class="left-nav-item"><a href="../RequestFood/FoodRequest.aspx"><span class="left-nav-icon">
                                            <img src="../images/priority.png" alt="Food Request"></span><span class="left-nav-text">Food Request</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/PatientDietAssignment.aspx"><span class="left-nav-icon">
                                            <img src="../images/PATIENTS.png" alt="Patient"></span><span class="left-nav-text">Patient</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/DietTypeManagement.aspx"><span class="left-nav-icon">
                                            <img src="../images/DIETS.png" alt="Diet Types"></span><span class="left-nav-text">Diet Types</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/MenuMaster.aspx"><span class="left-nav-icon">
                                            <img src="../images/MENUS.png" alt="Menu Master"></span><span class="left-nav-text">Menu Master</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/Kitchen.aspx"><span class="left-nav-icon">
                                            <img src="../images/KITCHENS.png" alt="Kitchen"></span><span class="left-nav-text">Kitchen</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/Orders.aspx"><span class="left-nav-icon">
                                            <img src="../images/Orders.png" alt="Orders"></span><span class="left-nav-text">Orders</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/PreOrderSheets.aspx"><span class="left-nav-icon">
                                            <img src="../images/PreOrderSheets.png" alt="Pre-Order Sheets"></span><span class="left-nav-text">Pre-Order Sheets</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/MenuDocket.aspx"><span class="left-nav-icon">
                                            <img src="../images/MenuDocket.png" alt="Menu Docket"></span><span class="left-nav-text">Menu Docket</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/Deliveries.aspx"><span class="left-nav-icon">
                                            <img src="../images/Deliveries.png" alt="Deliveries"></span><span class="left-nav-text">Deliveries</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/Dashboard.aspx"><span class="left-nav-icon">
                                            <img src="../images/Dashboard.png" alt="Dashboard"></span><span class="left-nav-text">Dashboard</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/UserManagement.aspx"><span class="left-nav-icon">
                                            <img src="../images/UserManagement.png" alt="User Management"></span><span class="left-nav-text">User Management</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/PatientSatisfaction.aspx"><span class="left-nav-icon">
                                            <img src="../images/PatientSatisfaction.png" alt="Patient Satisfaction"></span><span class="left-nav-text">Patient Satisfaction</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/KitchenOrderReport.aspx"><span class="left-nav-icon">
                                            <img src="../images/KitchenOrderReport.png" alt="Order Report"></span><span class="left-nav-text">Order Report</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/MyStation.aspx"><span class="left-nav-icon">
                                            <img src="../images/MyStation.png" alt="My Station"></span><span class="left-nav-text">My Station</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/DeliveryMaster.aspx"><span class="left-nav-icon">
                                            <img src="../images/DeliveryTrack.png" alt="Delivery Master"></span><span class="left-nav-text">Delivery Master</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/Assembler.aspx"><span class="left-nav-icon">
                                            <img src="../images/Assembler.png" alt="Assembler"></span><span class="left-nav-text">Assembler</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/DischargeFeedback.aspx"><span class="left-nav-icon">
                                            <img src="../images/DischargeFeedback.png" alt="Discharge Feedback"></span><span class="left-nav-text">Discharge Feedback</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/ServingMaster.aspx"><span class="left-nav-icon">
                                            <img src="../images/ServingMaster.png" alt="Serving Master"></span><span class="left-nav-text">Serving Master</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/AuditLog.aspx"><span class="left-nav-icon">
                                            <img src="../images/AuditLog.png" alt="Audit Log"></span><span class="left-nav-text">Audit Log</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/Quality.aspx"><span class="left-nav-icon">
                                            <img src="../images/Quality.png" alt="Quality"></span><span class="left-nav-text">Quality</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/DietitianPreOrder.aspx"><span class="left-nav-icon">
                                            <img src="../images/DietitianPreOrder.png" alt="Dietitian Pre Order"></span><span class="left-nav-text">Dietitian Pre Order</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/DietReport.aspx"><span class="left-nav-icon">
                                            <img src="../images/DietReport.png" alt="Diet Report"></span><span class="left-nav-text">Diet Report</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/LiveOrders.aspx"><span class="left-nav-icon">
                                            <img src="../images/LiveOrders.png" alt="Live Orders"></span><span class="left-nav-text">Live Orders</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/AllergyMaster.aspx"><span class="left-nav-icon">
                                            <img src="../images/Allergy.png" alt="Allergy Master"></span><span class="left-nav-text">Allergy Master</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/TrayVerification.aspx"><span class="left-nav-icon">
                                            <img src="../images/TrayVerification.png" alt="Tray Verification"></span><span class="left-nav-text">Tray Verification</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/MealOrderList.aspx"><span class="left-nav-icon">
                                            <img src="../images/MealOrderList.png" alt="Meal Order List"></span><span class="left-nav-text">Meal Order List</span></a></li>
                                        <li class="left-nav-item"><a href="../FoodDashboard/WardMaster.aspx"><span class="left-nav-icon">
                                            <img src="../images/hospital-ward.png" alt="Ward Master"></span><span class="left-nav-text">Ward Master</span></a></li>
                                    </ul>--%>
                                </nav>
                                <div class="left-footer">
                                    <div class="left-footer-avatar" id="leftFooterAvatar">AD</div>
                                    <div class="left-footer-info">
                                        <span class="left-footer-name" id="spanUserName">admin</span>
                                        <span class="left-footer-sub">Powered by Dial50</span>
                                    </div>
                                    <button type="button" class="left-footer-logout" onclick="handleTraczoLogout(event);" title="Logout" aria-label="Logout">
                                        <img src="../images/logout.png" alt="Logout">
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="screen-right-panel role-management-page" id="mainRightPanel">
                        <div class="app-top">
                            <div class="top-left">
                                <div>
                                    <div class="crumb">Masters &amp; settings / <b>Role Management</b></div>
                                    <h1 id="dashboardMainTitle">
                                        <span>Role Management</span>
                                        <button type="button" id="watchTutorial" title="Video Tutorial">
                                            <svg viewBox="0 0 24 24" fill="none" style="width: 12px; height: 12px;">
                                                <circle cx="12" cy="12" r="9" stroke="currentColor" stroke-width="2" />
                                                <path d="M12 10.5V16" stroke="currentColor" stroke-width="2" stroke-linecap="round" />
                                                <circle cx="12" cy="7.5" r="1.2" fill="currentColor" />
                                            </svg>
                                            <span>Info</span>
                                        </button>
                                    </h1>
                                </div>
                            </div>
                            <div class="top-right">
                                <div class="user-profile-wrap" id="userProfileWrap">
                                    <button type="button" class="user-chip" id="userChipTrigger" onclick="toggleUserProfileDropdown(event);" aria-expanded="false" aria-haspopup="true">
                                        <div class="user-avatar">
                                            <svg viewBox="0 0 24 24">
                                                <path d="M20 21v-2c0-2.200-1.800-4-4-4H8c-2.200 0-4 1.800-4 4v2" />
                                                <circle cx="12" cy="7" r="4" />
                                            </svg>
                                        </div>
                                        <span class="user-name" id="spndepNursname">Loading...</span>
                                        <svg class="user-caret" viewBox="0 0 24 24">
                                            <path d="M6 9l6 6 6-6" />
                                        </svg>
                                    </button>
                                    <div class="user-dropdown" id="userProfileDropdown" role="menu">
                                        <button type="button" class="user-dropdown-btn" onclick="openChangePassword();">
                                            <svg viewBox="0 0 24 24">
                                                <rect x="3" y="11" width="18" height="11" rx="2" />
                                                <path d="M7 11V7a5 5 0 0 1 10 0v4" />
                                            </svg>
                                            <span>Change Password</span>
                                        </button>
                                        <button type="button" class="user-dropdown-btn is-logout" onclick="handleTraczoLogout(event);">
                                            <svg viewBox="0 0 24 24">
                                                <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4M16 17l5-5-5-5M21 12H9" />
                                            </svg>
                                            <span>Logout</span>
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="app-content">

                            <div class="page-tabs" id="rolePageTabs">
                                <button type="button" class="page-tab active" data-tab="roles">
                                    <img src="../images/UserRole.png" alt="Roles" class="page-tab-icon" />
                                    Role Management
                               
                                </button>
                                <button type="button" class="page-tab" data-tab="tenant">
                                    <img src="../images/location.png" alt="Tenant" class="page-tab-icon" />
                                    Tenant Management
                               
                                </button>
                            </div>

                            <div id="tabRoles" class="tab-pane active">

                                <div class="rm-sub">
                                    <i class="fas fa-info-circle"></i>
                                    Create and manage system roles. Assign page permissions and access levels.
                               
                                </div>

                                <div class="rm-toolbar">
                                    <button type="button" class="dept-btn" id="btnCreateRole">
                                        <svg viewBox="0 0 24 24">
                                            <path d="M12 5v14M5 12h14" />
                                        </svg>
                                        Create Role
                                   
                                    </button>
                                    <button type="button" class="btn-refresh" id="btnRefresh" title="Refresh">
                                        <img src="../images/refresh-icon.png" alt="Refresh" class="refresh-icon" />
                                        <span class="refresh-text">Refresh</span>
                                    </button>
                                    <div class="rm-right">
                                        <div class="filter-actions">
                                            <div class="filter-select-wrapper">
                                                <select id="ddlStatusFilter" class="filter-select">
                                                    <option value="">All Status</option>
                                                    <option value="Active">Active</option>
                                                    <option value="Inactive">Inactive</option>
                                                </select>
                                                <img src="../images/dropdown-arrow.png" alt="▼" class="dropdown-icon" />
                                            </div>
                                        </div>
                                        <div class="search-input-wrapper">
                                            <img src="../images/search-icon.png" alt="Search" class="search-icon" />
                                            <input type="text" id="txtSearchRole" autocomplete="off" placeholder="Search by role name..." />
                                        </div>
                                        <div class="notification-wrapper">
                                            <div class="notification-dropdown" id="notificationDropdown">
                                                <div class="notification-header">
                                                    <h6>Notifications</h6>
                                                    <button type="button" class="mark-all-read" id="markAllRead">
                                                        <img src="../images/check-double-icon.png" alt="Mark all as read" class="check-icon" />
                                                        Mark all as read
                                                   
                                                    </button>
                                                </div>
                                                <div class="notification-list" id="notificationList">
                                                    <div style="text-align: center; padding: 20px; color: #888;">Loading...</div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="roles-table-wrapper">
                                    <table class="roles-table">
                                        <thead>
                                            <tr>
                                                <th>Role Name</th>
                                                <th>Departments</th>
                                                <th>Permissions</th>
                                                <th>Status</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody id="tblRolesBody">
                                            <tr>
                                                <td colspan="5" style="text-align: center; padding: 30px; color: #888;">
                                                    <i class="fas fa-spinner fa-spin"></i>Loading roles...
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>

                            </div>

                            <div id="tabTenant" class="tab-pane">

                                <div class="rm-sub">
                                    <i class="fas fa-info-circle"></i>
                                    Manage hospital tenants, logos and activation status.
                               
                                </div>

                                <div class="rm-toolbar">
                                    <button type="button" class="btn-refresh" id="btnRefreshTenant" title="Refresh">
                                        <img src="../images/refresh-icon.png" alt="Refresh" class="refresh-icon" />
                                        <span class="refresh-text">Refresh</span>
                                    </button>
                                </div>

                                <div class="roles-table-wrapper">
                                    <table class="roles-table tenant-table">
                                        <thead>
                                            <tr>
                                                <th>Hospital Code</th>
                                                <th>Logo</th>
                                                <th>Active</th>
                                            </tr>
                                        </thead>
                                        <tbody id="tblTenantBody">
                                            <tr>
                                                <td colspan="3" style="text-align: center; padding: 30px; color: #888;">
                                                    <i class="fas fa-spinner fa-spin"></i>Loading tenants...
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>

                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalChangepwd" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down">
                <div class="modal-content">
                    <div class="modal-header">
                        <h6 class="modal-title">
                            <span id="canReqIDpwd"></span>
                            &nbsp;&nbsp;CHANGE PASSWORD
                        </h6>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <img src="../images/close-white.svg" alt="Close">
                        </button>
                    </div>
                    <div class="modal-body">
                        <div id="Div2pwd" align="center">
                            <div id="CancelReasonContentpwd" class="Content">
                                <div id="DivCPContent" class="ContentCP" align="center">
                                    <table class="Custfont" style="min-width: 350px; min-height: 160px; font-size: 14px; font-weight: 500;" cellpadding="5" cellspacing="5">
                                        <tr>
                                            <td>Current Password</td>
                                            <td align="center">
                                                <asp:TextBox ID="TxtCurPassword" runat="server" Width="180px" class="txtpwd" ClientIDMode="Static"
                                                    Style="border: 1px solid #ded6d6 !important; margin-bottom: 0px !important; padding-left: 5px"
                                                    TextMode="Password"></asp:TextBox>
                                                <asp:Label ID="ErCurrent" runat="server" Text="*" ForeColor="Red" Font-Size="Medium"
                                                    ClientIDMode="Static" CssClass="Custfont" Style="visibility: hidden"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>New Password</td>
                                            <td align="center">
                                                <asp:TextBox ID="TxtPassword" runat="server" Width="180px" class="txtpwd" ClientIDMode="Static"
                                                    Style="border: 1px solid #ded6d6 !important; margin-bottom: 0px !important; padding-left: 5px"
                                                    TextMode="Password"></asp:TextBox>
                                                <asp:Label ID="ErPassword" runat="server" Text="*" ForeColor="Red" Font-Size="Medium"
                                                    ClientIDMode="Static" CssClass="Custfont" Style="visibility: hidden"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td>Confirm Password</td>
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
                                                <div style="text-align: left; margin-top: 10px;">
                                                    <div id="message">
                                                        <h6>Password must contain the following:</h6>
                                                        <p id="letter" class="invalid">A lowercase letter</p>
                                                        <p id="capital" class="invalid">A capital (uppercase) letter</p>
                                                        <p id="splChar" class="invalid">A special character [!@#$%^&*()\-+.]</p>
                                                        <p id="number" class="invalid">A number</p>
                                                        <p id="length" class="invalid">Minimum 6 characters</p>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td colspan="2">
                                                <table width="100%" align="center">
                                                    <tr>
                                                        <td align="right">
                                                            <div class="export-link" onclick="ValidatePassword()" style="display: inline-block; margin-right: 10px;">
                                                                <a href="#" class="btn btn-secondary">
                                                                    <img src="../images/memo.png" alt="Change">
                                                                    Change Password
                                                                </a>
                                                            </div>
                                                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal" style="background: #6c757d; border-color: #6c757d;">
                                                                Cancel
                                                           
                                                            </button>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalMTDone" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="MTNSuccess">Success</h5>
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
                                    <span id="spanMT" style="font-size: 11pt;"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="cancel-modal-overlay" id="deleteModalOverlay"></div>
        <div class="cancel-modal" id="deleteModal">
            <div class="cancel-modal-content">
                <div class="cancel-modal-header">
                    <h3 id="deleteModalTitle">Delete Role?</h3>
                </div>
                <div class="cancel-modal-body">
                    <p>Are you sure you want to delete role "<span id="deleteRoleName" class="role-name-highlight"></span>"?</p>
                    <p style="font-size: 13px; color: #9ca3af; margin-top: 8px;">This action cannot be undone.</p>
                </div>
                <div class="cancel-modal-footer">
                    <button type="button" class="btn btn-secondary" id="btnKeepRole">Cancel</button>
                    <button type="button" class="btn btn-danger" id="btnYesDelete">Yes, delete role</button>
                </div>
            </div>
        </div>

        <div class="modal-overlay" id="createRoleModal">
            <div class="modal-container">
                <div class="modal-header">
                    <h2 class="modal-title">
                        <img src="../images/roles-icon.png" alt="Create Role" class="modal-icon" id="modalIcon" />
                        <span id="modalTitleText">Create Role</span>
                    </h2>
                    <button type="button" class="modal-close-btn" id="closeRoleModalBtn">&times;</button>
                </div>

                <div class="modal-body">
                    <form id="createRoleForm" onsubmit="return false;" novalidate>
                        <div class="form-group">
                            <label class="form-label">ROLE NAME</label>
                            <div class="input-wrapper">
                                <i class="fas fa-user-tag input-icon"></i>
                                <input type="text" class="form-input" id="roleName" placeholder="e.g. Kitchen Manager" autocomplete="off">
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">DEPARTMENTS</label>
                            <div class="dept-multiselect" id="deptMultiSelect">
                                <button type="button" class="dept-dropdown-btn" id="btnDeptDropdown">
                                    <span id="deptDropdownText">Select Departments</span>
                                    <img src="../images/dropdown-arrow.png" alt="▼" class="dept-chevron" />
                                </button>
                                <div class="dept-dropdown-menu" id="deptDropdownMenu">
                                    <div class="dept-dd-toolbar">
                                        <button type="button" class="dept-mini-btn" id="btnSelectAllDepts">Select All</button>
                                        <button type="button" class="dept-mini-btn" id="btnClearDepts">Clear</button>
                                    </div>
                                    <div class="dept-dd-options" id="deptCheckboxList">
                                        <div class="dept-empty-msg">Loading departments...</div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">PAGE PERMISSIONS</label>
                            <div class="permissions-grid" id="permissionsGrid">
                            </div>
                        </div>

                        <div class="form-group active-toggle-group">
                            <div class="active-box">
                                <div>
                                    <div class="active-title">Active</div>
                                    <div class="active-desc">Inactive roles are hidden from management screens by default.</div>
                                </div>
                                <label class="switch">
                                    <input type="checkbox" id="chkActive" checked />
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>

                    </form>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn-cancel" id="cancelRoleBtn">Cancel</button>
                    <button type="button" class="btn-create" id="createRoleBtn">
                        <i class="fas fa-plus-circle"></i>
                        <span id="createBtnText">Create Role</span>
                    </button>
                </div>
            </div>
        </div>

        <div class="dash-toast-notification" id="dashToastNotification">
            <i class="fas fa-check-circle"></i>
            <span id="dashToastMessage">Role created successfully!</span>
            <button type="button" class="toast-close" onclick="HideDashToast();">&times;</button>
        </div>

        <script src="../js/style.js"></script>

        <script type="text/javascript">
            function handleTraczoLogout(e) {
                if (e) {
                    e.preventDefault();
                    e.stopPropagation();
                }
                closeUserProfileDropdown();
                try {
                    sessionStorage.clear();
                } catch (err) { }
                window.location = "../Login.aspx";
            }

            function toggleUserProfileDropdown(event) {
                if (event) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                var dd = document.getElementById('userProfileDropdown');
                var chip = document.getElementById('userChipTrigger');
                if (!dd) return;
                var willOpen = !dd.classList.contains('is-open');
                dd.classList.toggle('is-open', willOpen);
                if (chip) chip.setAttribute('aria-expanded', willOpen ? 'true' : 'false');
            }

            function closeUserProfileDropdown() {
                var dd = document.getElementById('userProfileDropdown');
                var chip = document.getElementById('userChipTrigger');
                if (dd) dd.classList.remove('is-open');
                if (chip) chip.setAttribute('aria-expanded', 'false');
            }

            function openChangePassword() {
                closeUserProfileDropdown();
                $('#ModalChangepwd').modal('show');
            }

            function setHomeChildrenExpanded(expanded) {
                var subList = document.getElementById('homeChildDashboardsList');
                var arrow = document.getElementById('homeExpandArrow');
                if (subList) {
                    subList.classList.toggle('is-open', !!expanded);
                }
                if (arrow) {
                    arrow.classList.toggle('is-rotated', !!expanded);
                }
            }

            function handleHomeMenuClick(event) {
                if (event) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                var subList = document.getElementById('homeChildDashboardsList');
                var isOpen = subList && subList.classList.contains('is-open');
                setHomeChildrenExpanded(!isOpen);
            }

            function toggleSection(event, listId, chevId) {
                if (event) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                var list = document.getElementById(listId);
                var chev = document.getElementById(chevId);
                if (!list) return;
                var willOpen = !list.classList.contains('is-open');
                list.classList.toggle('is-open', willOpen);
                if (chev) chev.classList.toggle('is-rotated', willOpen);
            }

            function goHomeTab(tabId) {
                try { sessionStorage.setItem('TraczoTargetTab', tabId); } catch (err) { }
                window.location = "../Index/Index.aspx";
            }

            $(function () {
                var userName = sessionStorage.getItem('NAME') || 'Admin';
                $('#spndepNursname, #spanUserName').text(userName);
                var initials = $.trim(userName).split(/\s+/).map(function (p) { return p.charAt(0).toUpperCase(); }).join('').substring(0, 2);
                $('#leftFooterAvatar').text(initials || 'AD');

                var roleId = parseInt(sessionStorage.getItem('ROLE'), 10), allowed = null;
                if (roleId === 14) allowed = ['divTraczo', 'divPatientExp'];
                else if (roleId === 15) allowed = ['divTraczo', 'divCommandCenter', 'divAIModules', 'divSLA', 'divPatientExp'];
                if (allowed) {
                    $('.home-child-link').each(function () {
                        $(this).closest('li').toggle(allowed.indexOf($(this).attr('data-target-tab')) > -1);
                    });
                }

                $(document).on('click', function (e) {
                    if (!$(e.target).closest('#userProfileWrap').length) closeUserProfileDropdown();
                });
                $(document).on('keydown', function (e) {
                    if (e.key === 'Escape') closeUserProfileDropdown();
                });
            });
        </script>

    </form>
</body>
</html>
