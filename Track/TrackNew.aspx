<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TrackNew.aspx.cs" Inherits="Track_TrackNew" %>

<html lang="en">

<head>
    <title>Track | TRACZO</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="icon" href="../favicon.png" />
    <link rel="stylesheet" type="text/css" href="../css/bootstrap.min.css" />
    <link rel="stylesheet" type="text/css" href="../css/sumoselect.min.css" />
    <link rel="stylesheet" type="text/css" href="../css/style.css" />
    <link href="../css/changepwd.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet" />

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
            --navy: #04475B;
            --side: #02465C;
            --teal: #007A9A;
            --amber: #FDB913;
            --page: #F3F6F8;
            --line: #E1E8ED;
            --ink: #102A36;
            --muted: #5F7484;
            --font: 'Plus Jakarta Sans', 'Inter', 'Segoe UI', Arial, sans-serif;
            --tz-ink: #102A36;
            --tz-muted: #5F7484;
            --tz-line: #E1E8ED;
            --tz-soft: #F8FBFC;
            --tz-surface: #FFFFFF;
            --tz-bg: #F3F6F8;
            --tz-accent: #007A9A;
            --tz-accent-dark: #04475B;
            --tz-accent-soft: #EEF6F9;
            --tz-blue: #007A9A;
            --tz-green: #16A34A;
            --tz-amber: #FDB913;
            --tz-red: #DC2626;
        }

        body {
            background: var(--page) !important;
            color: var(--ink) !important;
            font-family: var(--font) !important;
            -webkit-font-smoothing: antialiased;
        }

        .screen-left-panel,
        .screen-left-panel .screen-left-sticky {
            background: #02465C !important;
            background-color: #02465C !important;
            background-image: none !important;
            color: #FFFFFF !important;
            font-family: var(--font) !important;
            border-right: 1px solid rgba(255, 255, 255, 0.12) !important;
            box-shadow: none !important;
        }

        .screen-left-panel .screen-left-sticky {
            display: flex !important;
            flex-direction: column !important;
            justify-content: space-between !important;
            min-height: 100vh !important;
            padding: 16px 14px 14px !important;
            box-sizing: border-box !important;
        }

        .screen-left-panel .traczo-logo {
            display: none !important;
        }

        .screen-left-panel .hospital-img {
            width: 100% !important;
            height: 92px !important;
            margin: 2px 0 12px !important;
            padding: 0 !important;
            border: 0 !important;
            border-radius: 12px !important;
            overflow: hidden !important;
            position: relative !important;
            background: rgba(255, 255, 255, 0.08) !important;
            box-shadow: 0 8px 18px rgba(0, 0, 0, 0.28) !important;
        }

        .screen-left-panel .hospital-img img {
            width: 100% !important;
            height: 100% !important;
            object-fit: cover !important;
            display: block !important;
            visibility: visible !important;
            border-radius: 12px !important;
        }

        .screen-left-panel .hospital-img::after {
            content: "" !important;
            position: absolute !important;
            inset: 0 !important;
            background: linear-gradient(
                to top,
                rgba(2, 70, 92, 0.65) 0%,
                rgba(2, 70, 92, 0.12) 60%,
                rgba(2, 70, 92, 0) 100%
            ) !important;
            pointer-events: none !important;
        }

        .screen-left-panel .hospital-title {
            text-align: left !important;
            padding: 2px 4px 12px !important;
        }

        .screen-left-panel .hospital-title h5 {
            margin: 0 0 2px !important;
            color: #FDB913 !important;
            font-size: 13.5px !important;
            font-weight: 700 !important;
            line-height: 18px !important;
            letter-spacing: 0.2px !important;
            text-align: left !important;
        }

        .screen-left-panel .hospital-title h6 {
            margin: 2px 0 2px !important;
            color: #FFFFFF !important;
            font-size: 15.5px !important;
            font-weight: 700 !important;
            line-height: 20px !important;
            text-align: left !important;
            white-space: nowrap !important;
            overflow: hidden !important;
            text-overflow: ellipsis !important;
        }

        .screen-left-panel .hospital-title p {
            margin: 0 !important;
            color: rgba(255, 255, 255, 0.72) !important;
            font-size: 12px !important;
            font-weight: 500 !important;
            line-height: 16px !important;
            text-align: left !important;
        }

        .screen-left-panel .left-panel-menu {
            margin-top: 4px !important;
            flex: 1 1 auto !important;
            overflow-y: auto !important;
        }

        .screen-left-panel .left-panel-menu::-webkit-scrollbar {
            width: 5px;
        }

        .screen-left-panel .left-panel-menu::-webkit-scrollbar-thumb {
            background: rgba(255, 255, 255, 0.16);
            border-radius: 999px;
        }

        .screen-left-panel .left-panel-menu ul {
            list-style: none !important;
            margin: 0 !important;
            padding: 0 !important;
            background: transparent !important;
            border: none !important;
        }

        .screen-left-panel .left-panel-menu ul li {
            list-style: none !important;
            margin: 2px 0 !important;
            padding: 0 !important;
            border: none !important;
            background: transparent !important;
        }

        .screen-left-panel .left-panel-menu ul li a {
            display: flex !important;
            align-items: center !important;
            gap: 11px !important;
            padding: 10px 12px !important;
            border-radius: 10px !important;
            border: none !important;
            background: transparent !important;
            background-color: transparent !important;
            color: rgba(255, 255, 255, 0.92) !important;
            font-family: var(--font) !important;
            font-size: 13.5px !important;
            font-weight: 600 !important;
            line-height: 18px !important;
            text-decoration: none !important;
            text-align: left !important;
            white-space: nowrap !important;
            position: relative !important;
            transition: background 0.15s ease, color 0.15s ease !important;
        }

        .screen-left-panel .left-panel-menu ul li a:hover {
            background: rgba(255, 255, 255, 0.08) !important;
            background-color: rgba(255, 255, 255, 0.08) !important;
            color: #FFFFFF !important;
        }

        .screen-left-panel .left-panel-menu ul li.current-menu-item > a,
        .screen-left-panel .left-panel-menu ul li.active > a,
        .screen-left-panel .left-panel-menu ul li > a.active {
            background: rgba(255, 255, 255, 0.14) !important;
            background-color: rgba(255, 255, 255, 0.14) !important;
            color: #FFFFFF !important;
            font-weight: 700 !important;
        }

        .screen-left-panel .left-panel-menu ul li.current-menu-item > a::before,
        .screen-left-panel .left-panel-menu ul li.active > a::before,
        .screen-left-panel .left-panel-menu ul li > a.active::before {
            content: "" !important;
            position: absolute !important;
            left: 0 !important;
            top: 7px !important;
            bottom: 7px !important;
            width: 4px !important;
            border-radius: 0 4px 4px 0 !important;
            background: #FDB913 !important;
        }

        .screen-left-panel .left-panel-menu ul li a span {
            display: inline-flex !important;
            align-items: center !important;
            justify-content: center !important;
            width: 20px !important;
            height: 20px !important;
            flex-shrink: 0 !important;
        }

        .screen-left-panel .left-panel-menu ul li a img {
            width: 18px !important;
            height: 18px !important;
            object-fit: contain !important;
            filter: brightness(0) invert(1) !important;
            opacity: 0.92 !important;
            display: block !important;
        }

        .screen-left-panel .profile-link {
            display: flex !important;
            align-items: center !important;
            justify-content: space-between !important;
            gap: 10px !important;
            padding: 12px 10px 4px !important;
            margin-top: 12px !important;
            border-top: 1px solid rgba(255, 255, 255, 0.12) !important;
            background: transparent !important;
            color: #FFFFFF !important;
            text-align: left !important;
            position: relative !important;
        }

        .screen-left-panel .profile-designation {
            flex: 1 1 auto !important;
            min-width: 0 !important;
            text-align: left !important;
        }

        .screen-left-panel .profile-designation h6,
        .screen-left-panel .profile-designation span,
        .screen-left-panel #spanUserName {
            color: #FFFFFF !important;
            font-size: 13px !important;
            font-weight: 700 !important;
            text-align: left !important;
        }

        .screen-left-panel .ImgUser {
            width: 34px !important;
            height: 34px !important;
            border-radius: 50% !important;
            object-fit: cover !important;
            filter: brightness(0) invert(1) !important;
            flex-shrink: 0 !important;
        }

        .screen-right-panel {
            flex: 1;
            min-width: 0;
            background: var(--page) !important;
            border: 1px solid var(--line) !important;
            border-radius: 16px !important;
            padding: 16px 18px 20px !important;
            color: var(--ink) !important;
            font-family: var(--font) !important;
        }

        .screen-right-panel *,
        .modal-content,
        .modal-content .form-control,
        .modal-content button,
        .modal-content input,
        .modal-content select,
        .modal-content textarea {
            font-family: var(--font) !important;
            -webkit-font-smoothing: antialiased;
        }

        .section-head {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            flex-wrap: wrap;
            background: var(--surface);
            border: 1px solid var(--line);
            border-bottom: 2px solid rgba(0, 122, 154, 0.16);
            border-radius: 14px;
            padding: 12px 18px;
            margin-bottom: 12px;
            box-shadow: 0 2px 8px rgba(16, 42, 54, 0.05);
        }

        .section-head h5 {
            margin: 0;
            font-size: 20px;
            font-weight: 800;
            letter-spacing: -0.25px;
            color: var(--navy);
            line-height: 26px;
        }

        .tz-live {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            height: 34px;
            font-size: 11.5px;
            font-weight: 700;
            letter-spacing: .05em;
            text-transform: uppercase;
            color: var(--muted);
            background: var(--soft);
            border: 1px solid var(--line);
            border-radius: 999px;
            padding: 0 14px;
        }

        .tz-live i {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #94a3b8;
        }

        .tz-live.is-on {
            color: #17663F;
            border-color: #B7E4CC;
            background: #E8F5EE;
        }

        .tz-live.is-on i {
            background: #1E8E5A;
            box-shadow: 0 0 0 4px rgba(30, 142, 90, 0.16);
        }

        .tz-live.is-off {
            color: #B42323;
            border-color: #FECACA;
            background: #FEF2F2;
        }

        .tz-live.is-off i {
            background: var(--red);
            box-shadow: 0 0 0 4px rgba(220, 38, 38, 0.16);
        }

        .tz-toolbar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            background: var(--surface);
            border: 1px solid var(--line);
            border-radius: 14px;
            padding: 12px 16px;
            margin-bottom: 14px;
            box-shadow: 0 2px 8px rgba(16, 42, 54, 0.05);
            text-align: left;
        }

        .tz-search {
            position: relative;
            flex: 1 1 260px;
            max-width: 340px;
        }

        .tz-search svg {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--muted);
            pointer-events: none;
        }

        .tz-search input {
            width: 100%;
            height: 36px;
            border: 1px solid #C9D6DE;
            border-radius: 9px;
            padding: 0 34px 0 36px;
            font-size: 12.5px;
            font-weight: 500;
            color: var(--ink);
            background: #FFFFFF;
            outline: none;
            transition: border-color .15s, box-shadow .15s;
        }

        .tz-search input:focus {
            border-color: var(--teal);
            box-shadow: 0 0 0 3px rgba(0, 122, 154, 0.14);
        }

        .tz-clear {
            position: absolute;
            right: 8px;
            top: 50%;
            transform: translateY(-50%);
            width: 22px !important;
            height: 22px !important;
            min-width: 22px !important;
            max-width: 22px !important;
            padding: 0 !important;
            border: 0;
            border-radius: 50%;
            background: #E3F1F5;
            color: var(--navy);
            font-size: 14px;
            line-height: 22px;
            text-align: center;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex: 0 0 22px;
            transition: background .15s, color .15s;
        }

        .tz-clear:hover {
            background: var(--navy);
            color: #FFFFFF;
        }

        .tz-selects {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 8px;
            margin-left: auto;
        }

        .tz-select {
            height: 36px;
            min-width: 148px;
            border: 1px solid #C9D6DE;
            border-radius: 9px;
            background: var(--surface);
            padding: 0 12px;
            font-size: 12.5px;
            font-weight: 600;
            color: var(--ink);
            outline: none;
            cursor: pointer;
            transition: border-color .15s, box-shadow .15s;
        }

        .tz-select:focus {
            border-color: var(--teal);
            box-shadow: 0 0 0 3px rgba(0, 122, 154, 0.14);
        }

        .tz-reset {
            height: 36px;
            padding: 0 16px;
            border: 1px solid #C9D6DE;
            border-radius: 9px;
            background: #F8FBFC;
            font-size: 12.5px;
            font-weight: 700;
            color: var(--navy);
            cursor: pointer;
            transition: background .15s, color .15s, border-color .15s;
        }

        .tz-reset:hover {
            background: #E3F1F5;
            border-color: var(--teal);
            color: var(--navy);
        }

        .table-wrap {
            padding: 0 !important;
        }

        .tz-grid {
            background: var(--surface);
            border: 1px solid var(--line);
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 8px 24px -10px rgba(4, 71, 91, 0.10);
        }

        .tz-grid .RadGrid_Metro {
            border: 0 !important;
            background: var(--surface) !important;
        }

        .tz-grid .RadGrid_Metro .rgHeader,
        .tz-grid .RadGrid_Metro .rgHeader a,
        .tz-grid .RadGrid_Metro th.rgResizeCol {
            background: var(--navy) !important;
            color: #FFFFFF !important;
            font-family: var(--font) !important;
            font-size: 11px !important;
            font-weight: 700 !important;
            letter-spacing: .05em;
            text-transform: uppercase;
            text-align: center !important;
            vertical-align: middle !important;
            height: auto !important;
            padding: 13px 10px !important;
            border: 0 !important;
            border-bottom: 1px solid rgba(255, 255, 255, 0.12) !important;
        }

        .tz-grid .RadGrid_Metro .rgRow td,
        .tz-grid .RadGrid_Metro .rgAltRow td {
            height: 56px;
            padding: 10px !important;
            border: 0 !important;
            border-bottom: 1px solid var(--line) !important;
            background: var(--surface) !important;
            color: var(--ink) !important;
            font-family: var(--font) !important;
            font-size: 13px !important;
            font-weight: 500 !important;
            text-align: center !important;
            vertical-align: middle !important;
            overflow: hidden;
            transition: background .12s ease;
        }

        .tz-grid .RadGrid_Metro .rgAltRow td {
            background: #F8FAFB !important;
        }

        .tz-grid .RadGrid_Metro .rgRow:hover td,
        .tz-grid .RadGrid_Metro .rgAltRow:hover td,
        .tz-grid .RadGrid_Metro .rgHoveredRow td {
            background: #EEF6F9 !important;
        }

        .tz-grid .RadGrid_Metro .rgDataDiv {
            position: relative;
            height: calc(100vh - 340px) !important;
            min-height: 380px;
        }

        .tz-grid .RadGrid_Metro .rgDataDiv .rgNoRecords {
            position: static;
        }

        .tz-grid .RadGrid_Metro .rgDataDiv .rgNoRecords td {
            position: absolute;
            inset: 0;
            display: flex !important;
            align-items: center !important;
            justify-content: center !important;
            width: 100% !important;
            height: 100% !important;
            padding: 24px !important;
            border: 0 !important;
            background: transparent !important;
        }

        .tz-name {
            font-weight: 700;
            font-size: 13px;
            color: var(--ink);
        }

        .tz-name.is-warn {
            color: var(--red);
        }

        .tz-tag {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 8px;
            background: #E3F1F5;
            color: var(--navy);
            font-size: 11.5px;
            font-weight: 700;
        }

        .tz-muted {
            color: #94a3b8;
        }

        .tz-time {
            font-weight: 600;
            font-variant-numeric: tabular-nums;
        }

        .tz-pill {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 8px;
            background: #FEF3C7;
            color: #92400E;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: .04em;
        }

        .tz-st {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 5px 11px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: .04em;
            text-transform: uppercase;
            white-space: nowrap;
        }

        .tz-st::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
        }

        .tz-st-active { background: #E3F1F5; color: #04475B; }
        .tz-st-idle { background: #E8F5EE; color: #17663F; }
        .tz-st-break { background: #FEF3C7; color: #B45309; }
        .tz-st-unavailable { background: #FEE2E2; color: #B91C1C; }

        .tz-batt {
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .tz-batt-bar {
            width: 48px;
            height: 7px;
            border-radius: 999px;
            background: #E1E8ED;
            overflow: hidden;
        }

        .tz-batt-bar i {
            display: block;
            height: 100%;
            border-radius: 999px;
        }

        .tz-batt-bar i.high { background: #16A34A; }
        .tz-batt-bar i.mid { background: #F59E0B; }
        .tz-batt-bar i.low { background: #DC2626; }

        .tz-batt em {
            font-style: normal;
            font-size: 12px;
            font-weight: 700;
            color: var(--ink);
            min-width: 34px;
            text-align: left;
        }

        .tz-switch {
            position: relative;
            width: 40px;
            height: 22px;
            border: 0;
            border-radius: 999px;
            background: #CBD5E1;
            padding: 0;
            cursor: pointer;
            transition: background .2s;
        }

        .tz-switch span {
            position: absolute;
            top: 2px;
            left: 2px;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            background: #FFFFFF;
            box-shadow: 0 1px 3px rgba(16, 42, 54, 0.25);
            transition: transform .2s;
        }

        .tz-switch.is-on { background: #F59E0B; }
        .tz-switch[data-act="unavailable"].is-on { background: #DC2626; }
        .tz-switch.is-on span { transform: translateX(18px); }
        .tz-switch:disabled { opacity: .4; cursor: not-allowed; }

        .tz-act {
            width: 34px;
            height: 34px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border: 1px solid var(--line);
            background: var(--surface);
            color: var(--navy);
            border-radius: 9px;
            padding: 0;
            cursor: pointer;
            transition: background .15s, color .15s, border-color .15s, transform .15s;
        }

        .tz-act:hover:not(:disabled) {
            background: var(--teal);
            border-color: var(--teal);
            color: #FFFFFF;
            transform: translateY(-1px);
        }

        .tz-act-danger:hover:not(:disabled) {
            background: var(--red);
            border-color: var(--red);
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
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 16px 28px;
            border-radius: 12px;
            background: #F8FBFC;
            border: 1px dashed #C9D6DE;
            color: var(--muted);
            font-size: 13px;
            font-weight: 600;
        }

        .tz-foot {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: var(--surface);
            border: 1px solid var(--line);
            border-radius: 12px;
            padding: 10px 16px;
            margin-top: 12px;
            font-size: 12px;
            font-weight: 600;
            color: var(--muted);
            text-align: left;
            box-shadow: 0 2px 8px rgba(16, 42, 54, 0.05);
        }

        .tz-foot b {
            color: var(--navy);
            font-weight: 800;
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
            background: var(--navy);
            color: #FFFFFF;
            font-size: 13px;
            font-weight: 700;
            box-shadow: 0 10px 25px -5px rgba(4, 71, 91, 0.28);
            transition: opacity .35s, transform .35s;
            text-align: left;
        }

        .tz-toast-success { background: #17663F; }
        .tz-toast-error { background: #B42323; }
        .tz-toast.is-out { opacity: 0; transform: translateX(16px); }

        .tz-busy {
            position: fixed;
            inset: 0;
            z-index: 2900;
            display: none;
            align-items: center;
            justify-content: center;
            background: rgba(255, 255, 255, .65);
        }

        .tz-busy.is-on {
            display: flex;
        }

        .tz-busy::after {
            content: "";
            width: 36px;
            height: 36px;
            border-radius: 50%;
            border: 3.5px solid #DCE8ED;
            border-top-color: var(--teal);
            animation: tzspin .7s linear infinite;
        }

        @keyframes tzspin {
            to { transform: rotate(360deg); }
        }

        .tz-count {
            text-align: right;
            font-size: 12px;
            color: var(--muted);
            margin-top: 6px;
        }

        .tz-modal-label {
            display: block;
            font-size: 12.5px;
            font-weight: 700;
            color: var(--ink);
            margin: 0 0 6px;
            text-align: left;
        }

        .modal-content {
            border: 1px solid var(--line) !important;
            border-radius: 16px !important;
            box-shadow: 0 24px 60px rgba(4, 71, 91, 0.24) !important;
            background: #FFFFFF !important;
        }

        .modal-header {
            background: linear-gradient(135deg, #04475B 0%, #007A9A 100%) !important;
            border-bottom: 0 !important;
            border-radius: 16px 16px 0 0 !important;
            padding: 14px 20px !important;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
        }

        .modal-header .modal-title,
        .modal-header h5,
        .modal-header h6 {
            color: #FFFFFF !important;
            font-size: 15px !important;
            font-weight: 700 !important;
            letter-spacing: .2px;
            margin: 0 !important;
        }

        .modal-header .btn-close {
            background: rgba(255, 255, 255, 0.16) !important;
            border: 0 !important;
            border-radius: 50% !important;
            box-shadow: none !important;
            padding: 4px !important;
            opacity: 1 !important;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }

        .modal-header .btn-close img {
            width: 16px;
            height: 16px;
        }

        .modal-body {
            padding: 18px 20px !important;
            color: var(--ink) !important;
        }

        .modal-footer {
            border-top: 1px solid var(--line) !important;
            border-radius: 0 0 16px 16px !important;
            padding: 12px 20px !important;
            background: #F8FBFC !important;
        }

        .btn-secondary {
            background: var(--amber) !important;
            border-color: var(--amber) !important;
            color: #102A36 !important;
            font-weight: 700 !important;
            border-radius: 9px !important;
        }

        .btn-secondary:hover {
            background: #FFC93C !important;
            border-color: #FFC93C !important;
            color: #102A36 !important;
        }

        .btn-outline {
            background: #FFFFFF !important;
            border: 1px solid #C9D6DE !important;
            color: var(--ink) !important;
            font-weight: 700 !important;
            border-radius: 9px !important;
        }

        .SumoSelect > .optWrapper > .options li label {
            font-size: 13.5px !important;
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
            .tz-selects { margin-left: 0; width: 100%; }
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

                        <div class="screen-left-panel" id="leftNavigationPanel">
                            <div class="screen-left-sticky">
                                <div>
                                    <div class="traczo-logo">
                                        <a href="index.html">
                                            <img src="../images/Traczo.svg" alt="Traczo">
                                        </a>
                                    </div>
                                    <div class="hospital-img">
                                        <img src="../images/hospital.jpg" alt="Hospital">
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
                                <div class="tz-selects">
                                    <select id="fltStatus" class="tz-select" aria-label="Status">
                                        <option value="ALL">All Status (0)</option>
                                        <option value="ACTIVE">Active (0)</option>
                                        <option value="IDLE">Idle (0)</option>
                                        <option value="BREAK">Break (0)</option>
                                        <option value="UNAVAILABLE">Unavailable (0)</option>
                                    </select>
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
                                                <telerik:GridImageColumn HeaderText="LOCATE" Display="true" UniqueName="LOCATE" ImageUrl="../images/location.png"
                                                    HeaderStyle-Width="80px">
                                                </telerik:GridImageColumn>
                                                <telerik:GridImageColumn HeaderText="RELEASE" Display="true" UniqueName="RELEASE" ImageUrl="../images/release.png"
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
                                                    autocomplete="new-password"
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
                                                    autocomplete="new-password"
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
                                                    autocomplete="new-password"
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