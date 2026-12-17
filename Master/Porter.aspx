<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Porter.aspx.cs" Inherits="Master_porter" EnableEventValidation="false"%>

<html lang="en">

<head>
    <title>Operative | TRACZO</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="icon" href="../favicon.svg" />
    <link rel="stylesheet" type="text/css" href="../css/bootstrap.min.css" />
    <link rel="stylesheet" type="text/css" href="../css/sumoselect.min.css">
    <link rel="stylesheet" type="text/css" href="../css/style.css" />
    <link href="../css/changepwd.css" rel="stylesheet" />
    <script src="../js/jquery-3.6.4.min.js" type="text/javascript"></script>
    <script src="../js/porter3.js" type="text/javascript"></script>
    <script src="../js/aes.js" type="text/javascript"></script>
    <script src="../js/bulk.js" type="text/javascript"></script>
    <script src="../js/ChangePassword.js" type="text/javascript"></script>
    <telerik:RadCodeBlock ID="RadCodeBlock" runat="server">

        <script type="text/javascript">
            var dataSet = [], hurl = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/Master/",
                urlPageValidation = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/MasterPage/Service/Service.aspx?",
                CryptoKey = '<%=ConfigurationManager.AppSettings["CryptoKey"].ToString() %>',
                CryptoPwd = '<%=ConfigurationManager.AppSettings["CryptoIV"].ToString() %>',
                ConProtocol = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>',
                olddatetime = '', prebook = '', TimerHome, ToUpdate = false,
                FPatientName = '', TPatientName = '', MRDPatientName = '', GCancelReason, GFinishReason, GTagID, CurrentDStatus, GReqID, GPorterID, IsEdit, GMIndex = '0', GExtn = '', ReqDate = '', ReqTime = '', ReqCat = '0', RFromID = '0', RToID = '0', RPreBook = '0',
                Efrom, ETo, ECategory, EDate, EPatient, Remarks, AReqID, APorter1, APorter2, ADept, Isclear = false, PorterID1 = '', PorterName1 = '', PorterID = '', PorterName = '', PORTERGROUP = '', ISMULTIPORTER = 'NO', IsReturn = 'NO',
                MAReqID = '', MADept = '', MACount = 60, MANReqID = '', MANCount = 60, MANPorterID = '', MANPorterName = '', GPatientName = '', GFrom = '', GStatus = '2', GOMI = '0', GUser = '', ATReqNB = '',
                IsMRD = 'NO';

            var PorterCurTasks = '', PendingTasks = '', ATPorterID = '', ATPorterName = '', ATStatus = '';

            var EUserID = '', EUserName = '', ERoleID = '', EDefaultLocation = '', Erolename = '', EIsActive = '', ERoleName = '', ENearByZoneArr = '', ENearByZoneIDs = '', EMId = '', EAPPID;

            var grid, gridMasterTable, pageSize = 10, pageIndex = 0;

            $(document).ready(function () {
                InitChangePassword();

                ServiceCode = sessionStorage.getItem('ServiceCode') || '1';

                $('.services-btn-icon').click(function () {
                    $('.services-btn-icon').removeClass('active');
                    $(this).addClass('active');

                    ServiceCode = $(this).attr('id').replace("divService", "");
                    sessionStorage.setItem('ServiceCode', ServiceCode);
                    LoadProcess();

                    var rgbColor = $(this).data('color');
                    var rgbaColor = rgbColor.replace('rgb', 'rgba').replace(')', ', 0.1)');
                    $(':root').css('--active-color', rgbColor);
                    $(':root').css('--active-bg-color', rgbaColor);
                });

                if ($('#divService' + ServiceCode).length)
                    $('#divService' + ServiceCode).trigger('click');
                else
                    LoadProcess();

                $('textarea').keypress(function (event) {
                    var regex = new RegExp("^[a-zA-Z0-9]+$");
                    var arrValid = ["*", ",", "."];
                    var key = String.fromCharCode(!event.charCode ? event.which : event.charCode);
                    if (!regex.test(key) && (event.which !== 32) && (event.which !== 13) && (!(arrValid.indexOf(key) > -1))) {
                        event.preventDefault();
                        return false;
                    }
                });

                $('input[type=search]').keypress(function (event) {
                    var regex = new RegExp("^[a-zA-Z0-9]+$");
                    var arrValid = ["*", ",", "."];
                    var key = String.fromCharCode(!event.charCode ? event.which : event.charCode);
                    if (!regex.test(key) && (event.which !== 32) && (event.which !== 13) && (!(arrValid.indexOf(key) > -1))) {
                        event.preventDefault();
                        return false;
                    }
                });

                $('#TextSearchLocation').on('keydown', function (event) {
                    if (event.which === 13) {
                        event.preventDefault();
                        pageIndex = 0;
                        LoadProcess();
                        return false;
                    }
                });
            });

            function LoadProcess() {
                grid = $find('<%= GridUser.ClientID %>');
                gridMasterTable = $find('<%= GridUser.ClientID %>').get_masterTableView();
                LoadGrid();
            }

            function DatValidate() {
                document.getElementById("<%= HFDWExportHeader.ClientID %>").value = BuildHeader();
                document.getElementById("<%= HFDWSearchQuery.ClientID %>").value = Encrypt($('#TextSearchLocation').val());
                document.getElementById("<%= HFDsvc.ClientID %>").value = Encrypt(ServiceCode);
                ShowModalPopUp("modalAlertExport");
                setTimeout('HideModalPopUp("modalAlertExport");', 3000);
                return true;
            }

            var MAX_VISIBLE_CHIPS = 5;

            function escapeHtml(text) {
                return $('<div/>').text(text).html();
            }

            function buildPlainList(raw, emptyText) {
                var names = $.map(String(raw === null || raw === undefined ? '' : raw).split(','), function (n) {
                    n = $.trim(n);
                    return n.length > 0 ? n : null;
                });

                if (names.length === 0) {
                    return '<div class="chips"><span class="chip chip-muted">' + escapeHtml(emptyText) + '</span></div>';
                }

                var html = '<div class="chips">';
                $.each(names, function (i, name) {
                    var extraClass = i >= MAX_VISIBLE_CHIPS ? ' chip-extra' : '';
                    html += '<span class="chip-plain' + extraClass + '">' + escapeHtml(name) + '</span>';
                    if (i < names.length - 1) {
                        html += '<span class="chip-sep' + extraClass + '">,</span>';
                    }
                });

                if (names.length > MAX_VISIBLE_CHIPS) {
                    var remaining = names.length - MAX_VISIBLE_CHIPS;
                    html += '<span class="chip chip-more" data-more="' + remaining + '" title="' +
                        escapeHtml(names.slice(MAX_VISIBLE_CHIPS).join(', ')) + '">+' + remaining + ' more</span>';
                }

                return html + '</div>';
            }

            function isActiveValue(raw) {
                var v = String(raw === null || raw === undefined ? '' : raw).toLowerCase();
                return v === '1' || v === 'true' || v === 'yes' || v === 'active';
            }

            function decorateOperativeRow(item) {
                var cell;

                cell = item.get_cell("USERNAME");
                if (cell) $(cell).addClass('cell-name');

                cell = item.get_cell("DEPARTMENT_NAME");
                if (cell) $(cell).html(buildPlainList(item.getDataKeyValue("DEPARTMENT_NAME"), 'No department'));

                cell = item.get_cell("CATEGORY_NAMES");
                if (cell) $(cell).html(buildPlainList(item.getDataKeyValue("CATEGORY_NAMES"), 'No categories'));

                cell = item.get_cell("FLOOR_NAMES");
                if (cell) $(cell).html(buildPlainList(item.getDataKeyValue("FLOOR_NAMES"), 'No floors'));

                cell = item.get_cell("ISACTIVE");
                if (cell) {
                    var active = isActiveValue(item.getDataKeyValue("ISACTIVE"));
                    $(cell).html('<span class="status-pill ' + (active ? 'is-active' : 'is-inactive') + '">' + (active ? 'Active' : 'Inactive') + '</span>');
                }

                cell = item.get_cell("EDIT");
                if (cell) {
                    var editHandler = $(cell).find('.add-task-link').attr('onclick');
                    var userId = item.getDataKeyValue("ID");
                    var userName = item.getDataKeyValue("USERNAME");
                    var editBtn = $('<button type="button" class="row-btn row-edit" title="Edit"><svg viewBox="0 0 24 24"><path d="M12 20h9" /><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z" /></svg></button>');
                    if (editHandler) editBtn.attr('onclick', editHandler);
                    var deleteBtn = $('<button type="button" class="row-btn row-delete" title="Delete"><svg viewBox="0 0 24 24"><path d="M3 6h18" /><path d="M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2" /><path d="M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6" /><path d="M10 11v6" /><path d="M14 11v6" /></svg></button>');
                    deleteBtn.on('click', function (e) {
                        e.stopPropagation();
                        confirmDeleteOperative(userId, userName);
                    });
                    $(cell).empty().append($('<div class="row-actions"></div>').append(editBtn).append(deleteBtn));
                }
            }

            (function () {
                var baseRowDataBound = window.GridUser_RowDataBound;
                window.GridUser_RowDataBound = function (sender, args) {
                    baseRowDataBound(sender, args);
                    decorateOperativeRow(args.get_item());
                };
            })();

            $(document).on('click', '.chip-more', function (e) {
                e.stopPropagation();
                var more = $(this);
                var open = more.closest('.chips').toggleClass('is-open').hasClass('is-open');
                more.text(open ? 'Show less' : '+' + more.data('more') + ' more');
            });

            function confirmDeleteOperative(userId, userName) {
                window.PUserID = userId;
                $('#txtUserName').val(userName);
                $('#spanDeleteName').text(userName);
                ShowModalPopUp('modalConfirmDelete');
            }

            function runDeleteOperative() {
                HideModalPopUp('modalConfirmDelete');
                deleteLocation();
            }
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

        body { background: var(--page); font-family: var(--font); color: var(--ink); }

        #mainRightPanel, #mainRightPanel button, #mainRightPanel input, #mainRightPanel select, #mainRightPanel textarea, .modal-content, .modal-content .form-control {
            font-family: var(--font) !important;
            -webkit-font-smoothing: antialiased
        }

        .navigation-tabs-wrapper { display: none !important; }

        .MultiPorter {
            display: block;
            margin-top: 15px;
            margin-left: 15px;
            cursor: pointer;
        }

        .SumoSelect .CaptionCont span.placeholder {
            color: black !important;
            font-style: initial !important;
        }

        .SumoSelect .CaptionCont span {
            background-color: transparent !important;
            color: black !important;
            font-style: initial !important;
        }

        .msgContainer {
            border-bottom: 2px dotted gray;
            background-color: #f1f1f1;
            border-radius: 5px 0px;
            padding: 15px;
            margin: 15px 0;
            font-family: monospace;
        }

            .msgContainer::after {
                content: "";
                clear: both;
                display: table;
            }

        .time-right {
            float: right;
            color: gray;
            font-size: 12px;
            margin-right: 10px;
        }

        .msgUser {
            font-size: 14px;
            font-weight: bold;
        }

        .LocationList {
            z-index: 100;
            max-height: 300px;
            float: left;
            list-style: none;
            margin-top: -3px;
            padding: 0;
            position: absolute;
            overflow-y: scroll;
            min-width: 400px;
        }

            .LocationList li {
                padding: 10px;
                background: white;
                border-bottom: #bbb9b9 1px solid;
            }

                .LocationList li:hover {
                    background: #ece3d2;
                    cursor: pointer;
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

        #leftNavigationPanel .left-brand { padding: 2px 2px 12px }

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

        #leftNavigationPanel .left-brand-text { padding: 10px 4px 0 }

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

            #leftNavigationPanel .left-nav::-webkit-scrollbar { width: 6px }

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

        #leftNavigationPanel .left-nav-list {
            list-style: none;
            margin: 0 0 4px;
            padding: 0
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

            #leftNavigationPanel .left-nav-chevron.is-rotated { transform: rotate(90deg) }

        #leftNavigationPanel .left-nav-children {
            display: none;
            list-style: none;
            margin: 2px 0 8px 12px;
            padding: 0 0 0 10px;
            border-left: 1.5px solid rgba(255,255,255,.18)
        }

            #leftNavigationPanel .left-nav-children.is-open { display: block }

            #leftNavigationPanel .left-nav-children li { margin: 0 }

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

            #leftNavigationPanel .left-footer-logout:hover { background: rgba(255,255,255,.14) }

        #mainRightPanel.screen-right-panel {
            min-width: 0;
            padding: 0 !important;
            background: var(--page) !important;
            border: 1px solid var(--line) !important;
            border-radius: 16px;
            color: var(--ink);
            font-size: 13px;
            text-align: left;
            overflow: visible !important
        }

        #mainRightPanel * { box-sizing: border-box }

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

        .top-search {
            display: flex;
            align-items: stretch;
            width: 260px;
            max-width: 100%;
        }

            .top-search input[type="search"] {
                flex: 1 1 auto;
                min-width: 0;
                height: 34px;
                padding: 0 10px;
                border: 1px solid #C9D6DE;
                border-right: 0;
                border-radius: 8px 0 0 8px;
                background: #fff;
                color: var(--ink);
                font-size: 13px;
                outline: none;
            }

                .top-search input[type="search"]:focus { border-color: var(--teal); }

            .top-search .search-go {
                flex: 0 0 40px;
                width: 40px;
                height: 34px;
                padding: 0;
                border: 0;
                border-radius: 0 8px 8px 0;
                cursor: pointer;
                background: var(--navy) url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='2.2' stroke-linecap='round'%3E%3Ccircle cx='11' cy='11' r='8'/%3E%3Cpath d='M21 21l-4.35-4.35'/%3E%3C/svg%3E") center / 15px no-repeat;
            }

        .rpt-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            height: 34px;
            padding: 0 14px;
            border: 1px solid var(--navy);
            border-radius: 10px;
            background: #fff;
            color: var(--navy);
            font-size: 13px;
            font-weight: 600;
            white-space: nowrap;
            text-decoration: none;
            cursor: pointer;
            user-select: none;
        }

            .rpt-btn:hover {
                background: #EEF6F9;
                color: var(--navy);
                text-decoration: none;
            }

            .rpt-btn svg, .btn-add-top svg {
                width: 16px;
                height: 16px;
                fill: none;
                stroke: currentColor;
                stroke-width: 2;
                stroke-linecap: round;
                stroke-linejoin: round;
                flex-shrink: 0;
            }

        .btn-add-top {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 34px;
            padding: 0 16px;
            border: 0;
            border-radius: 10px;
            background: var(--amber);
            color: #102A36;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: 0 2px 8px rgba(253,185,19,.35);
        }

            .btn-add-top:hover { background: #FFC93C; }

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

            .user-dropdown.is-open { display: block }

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

        .app-content { padding: 10px 12px 12px; }

        .grid-wrap { width: 100%; min-width: 0; }

        #mainRightPanel .RadGrid {
            width: 100% !important;
            max-width: 100%;
            text-align: left;
            border: 1px solid var(--line) !important;
            border-radius: 14px;
            overflow: hidden;
            background: #fff;
            padding: 0;
            font-family: var(--font);
        }

            #mainRightPanel .RadGrid .rgHeader,
            #mainRightPanel .RadGrid th.rgResizeCol,
            #mainRightPanel .RadGrid .rgHeaderDiv,
            #mainRightPanel .RadGrid .rgHeaderWrapper {
                background: var(--navy) !important;
                border: 0 !important;
            }

            #mainRightPanel .RadGrid .rgHeader, #mainRightPanel .RadGrid .rgHeader a {
                color: #fff !important;
                font-family: var(--font) !important;
                font-size: 12px !important;
                font-weight: 700 !important;
                padding: 10px 12px !important;
                text-align: left !important;
                vertical-align: middle !important;
            }

            #mainRightPanel .RadGrid .rgRow td, #mainRightPanel .RadGrid .rgAltRow td {
                padding: 10px 12px !important;
                border-style: none none solid !important;
                border-width: 0 0 1px !important;
                border-color: var(--line) !important;
                font-family: var(--font) !important;
                font-size: 13px !important;
                font-weight: 500;
                text-align: left;
                vertical-align: middle !important;
                overflow: hidden;
                overflow-wrap: break-word;
                background: #fff;
            }

            #mainRightPanel .RadGrid .rgHoveredRow td { background: #F6FAFC !important; }
            #mainRightPanel .RadGrid .rgSelectedRow td { background: #E3F1F5 !important; color: var(--ink) !important; }

            #mainRightPanel .RadGrid .rgPager td, #mainRightPanel .RadGrid td.rgPagerCell {
                padding: 4px 10px !important;
                background: #fff;
                border: 0 !important;
                border-bottom: 1px solid var(--line) !important;
                color: var(--muted);
                font-size: 12.5px;
                font-weight: 600;
            }

            #mainRightPanel .RadGrid .cell-name { font-weight: 700 !important; color: var(--ink); }

        .chips {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 6px;
        }

        .chip {
            display: inline-flex;
            align-items: center;
            padding: 3px 10px;
            border: 1px solid transparent;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 600;
            line-height: 1.4;
            white-space: nowrap;
        }

        .chip-blue { background: #EEF4FF; color: #1D4ED8; border-color: #C7D8FB; }
        .chip-green { background: #E8F9EE; color: #0F7B3A; border-color: #A9E8C0; }
        .chip-amber { background: #FFF6E0; color: #9A6200; border-color: #F5DDA0; }
        .chip-muted { background: #F1F4F7; color: var(--muted); border-color: var(--line); }

        .chip-more {
            background: #F1F4F7;
            color: var(--muted);
            border-color: var(--line);
            cursor: pointer;
        }

            .chip-more:hover { background: #E4EAEF; }

        .chip-extra { display: none; }

        .chips.is-open .chip-extra { display: inline-flex; }

        .status-pill {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 80px;
            padding: 4px 16px;
            border: 1px solid transparent;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 600;
        }

            .status-pill.is-active { background: #E8F9EE; color: #0F7B3A; border-color: #A9E8C0; }
            .status-pill.is-inactive { background: #F1F4F7; color: var(--muted); border-color: var(--line); }

        .row-actions {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .row-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 34px;
            height: 34px;
            padding: 0;
            border: 1px solid #DCE4EA;
            border-radius: 8px;
            background: #fff;
            color: #8A9BA8;
            cursor: pointer;
            transition: background .15s ease, border-color .15s ease;
        }

            .row-btn svg {
                width: 16px;
                height: 16px;
                fill: none;
                stroke: currentColor;
                stroke-width: 2;
                stroke-linecap: round;
                stroke-linejoin: round;
            }

            .row-btn.row-edit:hover { background: #F3FAFC; border-color: var(--teal); color: var(--teal); }

            .row-btn.row-delete { color: #E11D1D; border-color: #F5C6C6; }

                .row-btn.row-delete:hover { background: #FDECEC; border-color: #E11D1D; }

        .modal-content {
            border: 0 !important;
            border-radius: 16px !important;
            box-shadow: 0 24px 60px rgba(4,71,91,.28) !important;
            background: #fff
        }

        .modal-header {
            background: linear-gradient(135deg,#04475B 0%,#007A9A 100%) !important;
            border-bottom: 0 !important;
            border-radius: 16px 16px 0 0 !important;
            padding: 14px 20px !important;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px
        }

            .modal-header .modal-title {
                color: #fff !important;
                font-size: 15px !important;
                font-weight: 700 !important;
                letter-spacing: .2px;
                margin: 0 !important
            }

            .modal-header .btn-close {
                background: transparent !important;
                border: 0 !important;
                box-shadow: none !important;
                padding: 0 !important;
                opacity: 1 !important;
                display: flex;
                align-items: center;
                cursor: pointer
            }

                .modal-header .btn-close img {
                    width: 18px;
                    height: 18px
                }

        .modal-body {
            padding: 18px 20px !important;
            color: #102A36
        }

        .modal-footer {
            border-top: 1px solid #E5EEF1 !important;
            border-radius: 0 0 16px 16px !important;
            padding: 12px 20px !important;
            background: #F8FBFC
        }

        @media (max-width: 900px) {
            .top-search { width: 100%; }
        }
.chips {
    display: inline; /* allows neat wrapping with commas */
    line-height: 1.5;
}

.chip-plain {
    display: inline;
    font-size: 13px;
    font-weight: 500;
    color: var(--ink);
    white-space: normal;
}

.chip-sep {
    display: inline;
    font-size: 13px;
    font-weight: 500;
    color: var(--ink);
    margin-right: 4px;
}

.chip-extra {
    display: none;
}

.chips.is-open .chip-extra {
    display: inline;
}

/* Keep pill ONLY for "+N more" and empty/muted text */
.chip {
    display: inline-flex;
    align-items: center;
    padding: 3px 10px;
    border: 1px solid transparent;
    border-radius: 999px;
    font-size: 12px;
    font-weight: 600;
    line-height: 1.4;
    white-space: nowrap;
}

.chip-muted {
    background: #F1F4F7;
    color: var(--muted);
    border-color: var(--line);
}

.chip-more {
    background: #F1F4F7;
    color: var(--muted);
    border-color: var(--line);
    cursor: pointer;
    margin-left: 4px;
}

.chip-more:hover {
    background: #E4EAEF;
}

        #leftNavigationPanel .left-nav-section-toggle {
            cursor: pointer;
            border-radius: 8px
        }

            #leftNavigationPanel .left-nav-section-toggle:hover {
                background: rgba(255,255,255,.06);
                color: rgba(255,255,255,.78)
            }

        #leftNavigationPanel .left-nav-masters {
            display: none
        }

            #leftNavigationPanel .left-nav-masters.is-open {
                display: block
            }

        /* popup fields: labels above, equal full-width dropdowns */
        #addUser label { display: block; margin: 0 0 4px; color: var(--muted); font-size: 11.5px; font-weight: 700; }
        #addUser table label { margin: 0; }
        #addUser .SumoSelect { display: block; width: 100% !important; }
        #addUser .SumoSelect > .CaptionCont { display: flex; align-items: center; height: 40px; border: 1px solid #C9D6DE; border-radius: 8px; }
        #addUser .form-group { margin-bottom: 4px; }

        /* popup buttons */
        #addUser .RequestIcons .btn { display: flex; align-items: center; justify-content: center; gap: 6px; height: 40px; padding: 0 10px; border-radius: 9px; font-size: 13px; font-weight: 700; }
        #addUser .RequestIcons .btn-outline { border: 1px solid #C9D6DE; background: #fff; color: var(--ink); }
        #addUser .RequestIcons .btn-secondary { border: 0; background: var(--navy); color: #fff; }
        #addUser .RequestIcons #btnDeleteLocation { border: 0; background: #C0392B !important; color: #fff; }
        #addUser #btnDeleteLocation table, #addUser #btnDeleteLocation tbody, #addUser #btnDeleteLocation tr { display: flex; align-items: center; gap: 6px; }
        #addUser #btnDeleteLocation td { padding: 0; color: #fff; }
        .btn-ico { flex: 0 0 auto; }
        #ModalChangepwd .btn-ico { vertical-align: -3px; margin-right: 4px; }

        /* page size box in the grid pager */
        #mainRightPanel .RadGrid .rgPager .RadComboBox { width: 86px !important; }
        #mainRightPanel .RadGrid .rgPager .RadComboBox input.rcbInput { width: 100% !important; height: 24px !important; min-height: 0 !important; margin: 0 !important; padding: 0 4px !important; color: var(--ink) !important; font-size: 12.5px !important; line-height: 24px !important; opacity: 1 !important; }
        /* header and toolbar, same as Department.aspx */
        .dept-toolbar { display: flex; flex-wrap: wrap; align-items: center; gap: 12px; margin-bottom: 10px; padding: 10px 12px; background: #fff; border: 1px solid var(--line); border-radius: 14px; box-shadow: 0 3px 10px rgba(16,42,54,.05); }
        .dept-toolbar .dept-right { display: flex; align-items: center; gap: 12px; margin-left: auto; }
        #mainRightPanel .dept-btn { display: inline-flex; align-items: center; justify-content: center; gap: 6px; height: 36px; padding: 0 16px; border: 0; border-radius: 9px; background: var(--amber); color: var(--ink); font-size: 12.5px; font-weight: 700; text-decoration: none; cursor: pointer; }
        #mainRightPanel .dept-btn:hover { background: #FFC93C; color: var(--ink); }
        
        .dept-search { position: relative; width: 280px; max-width: 100%; }
        #mainRightPanel #TextSearchLocation { width: 100%; height: 36px; padding: 0 44px 0 10px; border: 1px solid #C9D6DE; border-radius: 8px; font-size: 12.5px; }
        #mainRightPanel .dept-search .search-submit { position: absolute; top: 0; right: 0; transform: none; width: 36px; height: 36px; border: 0; border-radius: 0 8px 8px 0; cursor: pointer; background: var(--navy) url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='2.2' stroke-linecap='round'%3E%3Ccircle cx='11' cy='11' r='8'/%3E%3Cpath d='M21 21l-4.35-4.35'/%3E%3C/svg%3E") center / 15px no-repeat; }
        #mainRightPanel .dept-btn svg { width: 17px; height: 17px; fill: none; stroke: currentColor; stroke-width: 2.2; stroke-linecap: round; stroke-linejoin: round; }
        /* small screens / zoomed browsers: keep the columns readable and scroll sideways.
           Without this the CATEGORIES column shrinks to nothing and each row grows thousands of pixels tall. */
        #mainRightPanel .RadGrid .rgHeaderDiv table.rgMasterTable,
        #mainRightPanel .RadGrid .rgDataDiv table.rgMasterTable { min-width: 1520px; }
        #mainRightPanel .RadGrid .rgDataDiv { overflow-x: auto !important; -webkit-overflow-scrolling: touch; }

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
    </style>
</head>
<body>
    <form id="formCategory" runat="server">
        <telerik:RadScriptManager ID="RadScriptManager" runat="server">
        </telerik:RadScriptManager>
        <asp:HiddenField ID="HFCancelReqID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFERID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFERNO" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFStatusID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFDWExportHeader" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFDWSearchQuery" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFDsvc" runat="server" ClientIDMode="Static" />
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
                                                <span class="left-nav-chevron is-rotated" id="homeExpandArrow">
                                                    <img src="../images/right-arrow.png" alt=""></span>
                                            </div>
                                            <ul id="homeChildDashboardsList" class="left-nav-children is-open">
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divExecutiveDashboard" onclick="goHomeTab(&#39;divExecutiveDashboard&#39;);">Executive / Operations</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divCommandCenter" onclick="goHomeTab(&#39;divCommandCenter&#39;);">Department Command</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divWorkforce" onclick="goHomeTab(&#39;divWorkforce&#39;);">Workforce Optimization</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divAIModules" onclick="goHomeTab(&#39;divAIModules&#39;);">AI Modules</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divPatientExp" onclick="goHomeTab(&#39;divPatientExp&#39;);">Patient Experience</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divPredictive" onclick="goHomeTab(&#39;divPredictive&#39;);">Predictive Demand</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divSLA" onclick="goHomeTab(&#39;divSLA&#39;);">SLA &amp; Compliance</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divTraczo" onclick="goHomeTab(&#39;divTraczo&#39;);">Dial 50 Tasks</button>
                                                </li>
                                            </ul>
                                        </li>
                                        <li class="left-nav-item"><a href="../Reports/Report.aspx"><span class="left-nav-icon">
                                            <img src="../images/clipboard.png" alt="Reports"></span><span class="left-nav-text">Reports</span></a></li>
                                        <li class="left-nav-item"><a href="../Track/TrackNew.aspx"><span class="left-nav-icon">
                                            <img src="../images/doc.png" alt="Track"></span><span class="left-nav-text">Track</span></a></li>
                                        <li class="left-nav-item tz-hide" id="pageLinkPlanner"><a href="../Planner/Planner.aspx"><span class="left-nav-icon">
                                            <img src="../images/spiral-calendar.png" alt="Planner"></span><span class="left-nav-text">Planner</span></a></li>
                                        <li class="left-nav-item tz-hide"><a href="#" onclick="Bulk();return false;"><span class="left-nav-icon">
                                            <img src="../images/upload-task.png" alt="Upload Tasks"></span><span class="left-nav-text">Upload Tasks</span></a></li>
                                    </ul>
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

                    <div class="screen-right-panel" id="mainRightPanel">
                        <div class="app-top">
                            <div class="top-left">
                                <div>
                                    <div class="crumb">Masters &amp; settings / <b>Operatives</b></div>
                                    <h1 id="dashboardMainTitle">
                                        <span>Operatives</span>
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
                                        <button type="button" class="user-dropdown-btn" onclick="closeUserProfileDropdown(); ChangePassword();">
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
                            <div class="dept-toolbar">
                                <button type="button" class="dept-btn" id="BtnRemarks" onclick="addUser();">
                                    <svg viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M12 5v14M5 12h14" /></svg>
                                    <span id="txtBtnRemarks">Add Operative</span>
                                </button>
                                <div class="dept-right">
                                    <div id="tdExport">
                                        <asp:LinkButton ID="ExportLocations" runat="server" CssClass="dept-btn" OnClientClick="return DatValidate();" OnClick="Export_User">
                                        <svg viewBox="0 0 24 24"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4" /><path d="M7 10l5 5 5-5" /><path d="M12 15V3" /></svg>
                                        <span>Export</span>
                                    </asp:LinkButton>
                                    </div>
                                    <div class="dept-search">
                                        <input type="search" maxlength="30" autocomplete="off webauthn" id="TextSearchLocation" placeholder="Search operatives">
                                        <input type="button" value="" class="search-submit" aria-label="Search" onclick="pageIndex = 0; LoadProcess(); return false;">
                                    </div>
                                </div>
                            </div>
                            <div class="navigation-tabs-wrapper">
                                <div class="services-tabs-wrapper">
                                    <div class="services-btn-icon" data-color="rgb(255, 116, 0)" id="divService1">
                                        <img src="../images/porter-icon.svg" />
                                        <span>Portering</span>
                                    </div>
                                    <div class="services-btn-icon" data-color="rgb(12, 188, 139)" id="divService3">
                                        <img src="../images/cater-icon.png" />
                                        <span>Receipt and Distribution</span>
                                    </div>
                                </div>
                            </div>

                            <div class="grid-wrap">
                                <telerik:RadGrid ID="GridUser" runat="server" AllowSorting="false" AllowPaging="true"
                                    AutoGenerateColumns="false" Width="100%" AllowMultiRowSelection="true" Style="background-color: #ffffff;"
                                    Skin="Metro">
                                    <PagerStyle AlwaysVisible="true" Position="Top"></PagerStyle>
                                    <ClientSettings EnableRowHoverStyle="true">
                                        <ClientEvents OnRowDataBound="GridUser_RowDataBound" OnRowCreated="OnRowCreated"
                                            OnCommand="GridUser_Command" OnRowClick="rowOnClick" />
                                        <Scrolling AllowScroll="True" UseStaticHeaders="true" ScrollHeight="620px"></Scrolling>
                                    </ClientSettings>
                                    <MasterTableView ClientDataKeyNames="ID,USERNAME,MID,PASSWORD,DEVICE,SHORT,SERVICEID,PASSWORD,DEPARTMENT_NAME,CategoryIds,DEPARTMENT_ID,FloorIds,CATEGORY_NAMES,FLOOR_NAMES,PROFILEPICTURE,ISACTIVE,ROW_NO,VIC,GENDERNAME,Gender,APPID"
                                        NoMasterRecordsText="NO REQUEST FOUND." TableLayout="Fixed" PageSize="10">
                                        <NoRecordsTemplate>
                                            <div class="LinkFont" style="padding: 12px">
                                                NO REQUEST FOUND.
                                            </div>
                                        </NoRecordsTemplate>
                                        <Columns>
                                            <telerik:GridBoundColumn HeaderText="OPERATIVES NAME" DataField="USERNAME" UniqueName="USERNAME">
                                                <HeaderStyle Width="210px" />
                                            </telerik:GridBoundColumn>

                                            <telerik:GridBoundColumn HeaderText="USER NAME" DataField="MID" UniqueName="MID">
                                                <HeaderStyle Width="150px" />
                                            </telerik:GridBoundColumn>

                                            <telerik:GridBoundColumn HeaderText="SHORT" DataField="SHORT" UniqueName="SHORT" Display="false">
                                                <HeaderStyle Width="180px" />
                                            </telerik:GridBoundColumn>

                                            <telerik:GridBoundColumn HeaderText="DEPARTMENT" DataField="DEPARTMENT_NAME" UniqueName="DEPARTMENT_NAME">
                                                <HeaderStyle Width="280px" />
                                            </telerik:GridBoundColumn>

                                            <telerik:GridBoundColumn HeaderText="CATEGORIES" DataField="CATEGORY_NAMES" UniqueName="CATEGORY_NAMES">
                                                <HeaderStyle Width="300px" />
                                            </telerik:GridBoundColumn>

                                            <telerik:GridBoundColumn HeaderText="FLOORS" DataField="FLOOR_NAMES" UniqueName="FLOOR_NAMES">
                                                <HeaderStyle Width="260px" />
                                            </telerik:GridBoundColumn>

                                            <telerik:GridBoundColumn HeaderText="GENDER" DataField="GENDERNAME" UniqueName="GENDERNAME">
                                                <HeaderStyle Width="90px" />
                                            </telerik:GridBoundColumn>

                                            <telerik:GridBoundColumn HeaderText="STATUS" DataField="ISACTIVE" UniqueName="ISACTIVE">
                                                <HeaderStyle Width="120px" />
                                            </telerik:GridBoundColumn>

                                            <telerik:GridBoundColumn HeaderText="PROFILEPICTURE" DataField="PROFILEPICTURE" UniqueName="PROFILEPICTURE" Display="false">
                                            </telerik:GridBoundColumn>

                                            <telerik:GridTemplateColumn UniqueName="EDIT" HeaderText="ACTIONS">
                                                <HeaderStyle Width="110px" />
                                                <ItemTemplate>
                                                </ItemTemplate>
                                            </telerik:GridTemplateColumn>
                                        </Columns>
                                    </MasterTableView>
                                </telerik:RadGrid>
                            </div>
                        </div>

                        <div class="loaderElement" style="display: none">
                            <div class="loader-spinner"></div>
                        </div>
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
                                                        <div class="export-link" onclick="ValidatePassword()">
                                                            <a href="#" class="btn btn-secondary">
                                                                <svg class="btn-ico" viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20 6L9 17l-5-5"/></svg>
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
                                    <p id="length" class="invalid">Minimum 12 characters</p>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="modalGenericSuccess" tabindex="-1" aria-labelledby="genericSuccessLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="genericSuccessLabel">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <img src="../images/close-white.svg" alt="Close">
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="text-center mb-3">
                            <img src="../images/icon-success.gif" alt="Success Icon">
                        </div>
                        <div class="text-center">
                            <span id="LBLGenericSuccessResult" style="font-weight: 600;">Operation completed successfully!</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="modalConfirmDelete" tabindex="-1" aria-labelledby="confirmDeleteLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="confirmDeleteLabel">Delete Operative</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <img src="../images/close-white.svg" alt="Close">
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="text-center mb-3">
                            <img src="../images/priority.png" alt="Confirm">
                        </div>
                        <div class="text-center">
                            Are you sure you want to delete <b id="spanDeleteName"></b>?
                        </div>
                    </div>
                    <div class="modal-footer justify-content-center">
                        <button type="button" class="btn btn-outline" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-danger" onclick="runDeleteOperative(); return false;">Delete</button>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade addTask" id="addUser" tabindex="-1" aria-labelledby="addUserLabel" aria-hidden="true" style="margin-top: 50px;">
            <div class="modal-dialog modal-xl">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="d-flex justify-content-between">
                            <div class="form-wrap me-4">
                                <div class="d-flex align-items-center justify-content-between mb-4">
                                    <h5 id="LocationHeader"></h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                                        <img src="../images/close-white.svg">
                                    </button>
                                </div>
                                <div id="formRequest">
                                    <div class="row">
                                        <div class="col-md-7">
                                            <div class="row">

                                                <div class="col-md-12" id="containerFrom">
                                                    <div class="mb-3">
                                                        <label>OPERATIVES NAME <span class="text-danger">*</span></label>
                                                        <textarea maxlength="50" name="txtUserName" rows="1" class="form-control" placeholder="Enter Porter Name" id="txtUserName" style="padding: 15px; height: 50px; resize: none; overflow: hidden;" required></textarea>
                                                    </div>
                                                </div>

                                                <div class="col-md-12">
                                                    <div class="mb-3">
                                                        <label>USER NAME <span class="text-danger">*</span></label>
                                                        <textarea maxlength="50" name="txtMID" rows="1" class="form-control" placeholder="Enter User Name" id="txtMID" style="padding: 15px; height: 50px; resize: none; overflow: hidden;" required></textarea>
                                                    </div>
                                                </div>

                                                <div class="col-md-12">
                                                    <div class="mb-3 clsPwd">
                                                        <label>PASSWORD <span class="text-danger">*</span></label>
                                                        <input type="password" maxlength="50" name="txtPwd" class="form-control" placeholder="Enter Password" id="txtPwd" style="padding: 15px;" required />
                                                    </div>
                                                </div>

                                                <div class="col-md-12">
                                                    <div class="mb-3">
                                                        <label class="form-label">DEPARTMENTS</label>
                                                        <select name="txtDepartmentId" id="txtDepartmentId" class="form-control" multiple="multiple" required>
                                                            <option value="" disabled selected>--Select--</option>
                                                        </select>
                                                    </div>
                                                </div>

                                                <div class="col-md-12">
                                                    <div class="mb-3">
                                                        <label class="form-label">CATEGORY TYPES</label>
                                                        <select name="txtCategoryTypes" id="txtCategoryTypes" class="form-control" multiple="multiple" required>
                                                            <option value="" disabled selected>--Select--</option>
                                                        </select>
                                                    </div>
                                                </div>

                                                <div class="col-md-12" id="containerMP" style="padding-top: 20px; margin-bottom: 30px;">
                                                    <table style="margin-left: 0;">
                                                        <tr>
                                                            <td style="padding-left: 10px; padding-top: 15px;">
                                                                <label>IS ACTIVE</label>
                                                            </td>
                                                            <td style="padding-left: 10px; padding-right: 10px;">
                                                                <img src="../images/CNoCheck.png" id="chkIsActive" onclick="changeCheck(this);" style="width: 30px; cursor: pointer;" class="MultiPorter">
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="col-md-5">
                                            <div class="row">

                                                <div class="col-md-12" style="display: none;">
                                                    <div class="mb-3">
                                                        <label>SHORT NAME</label>
                                                        <textarea maxlength="50" name="txtShort" rows="1" class="form-control" placeholder="Enter Short Name" id="txtShort" style="padding: 15px; height: 50px; resize: none; overflow: hidden;"></textarea>
                                                    </div>
                                                </div>

                                                <div class="col-md-12">
                                                    <div class="mb-3">
                                                        <label class="form-label">FLOOR</label>
                                                        <select name="txtFloorId" id="txtFloorId" class="form-control" multiple="multiple" required>
                                                            <option value="" disabled selected>--Select--</option>
                                                        </select>
                                                    </div>
                                                </div>

                                                <div class="col-md-12">
                                                    <div class="mb-3">
                                                        <label>PROFILE PICTURE</label>
                                                        <div class="input-group" style="max-width: 80%;">
                                                            <input type="text" name="txtProfileImage" id="txtProfileImage" class="form-control" placeholder="Select profile image" readonly style="padding: 15px; border-right: 0;">
                                                            <button type="button" class="btn btn-outline-secondary d-flex align-items-center" onclick="document.getElementById('fileProfileImage').click();" style="border: 1px solid #ced4da; border-left: 0; padding: 0 15px;">
                                                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-folder-plus" viewBox="0 0 16 16">
                                                                    <path d="M.5 3l.04.87a1.99 1.99 0 0 0-.342 1.311l.637 7A2 2 0 0 0 2.826 14H9v-1H2.826a1 1 0 0 1-.995-.91l-.637-7A1 1 0 0 1 2.19 4h11.62a1 1 0 0 1 .996 1.09L14.54 8h1.005l.256-2.819A2 2 0 0 0 13.81 3H9.828a2 2 0 0 1-1.414-.586l-.828-.828A2 2 0 0 0 6.172 1H2.5a2 2 0 0 0-2 2zm5.672-1a1 1 0 0 1 .707.293L7.586 3H2.19c-.24 0-.47.042-.683.12L1.5 2.98a1 1 0 0 1 1-.98h3.672z" />
                                                                    <path d="M13.5 9a.5.5 0 0 1 .5.5V11h1.5a.5.5 0 1 1 0 1H14v1.5a.5.5 0 0 1-1 0V12h-1.5a.5.5 0 0 1 0-1H13V9.5a.5.5 0 0 1 .5-.5z" />
                                                                </svg>
                                                                <span class="ms-2">Browse</span>
                                                            </button>
                                                            <input type="file" id="fileProfileImage" name="fileProfileImage" style="display: none;" accept="image/*" onchange="document.getElementById('txtProfileImage').value = this.files[0]?.name || '';">
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <label for="ddlGenderType">Gender<span class="text-danger">*</span></label>
                                                    <select id="ddlGenderType" class="form-control">
                                                        <option value="">--Select--</option>
                                                    </select>
                                                </div>
                                                <br />
                                                <div class="form-group">
                                                    <label for="ddlAppId">App ID<span class="text-danger">*</span></label>
                                                    <select id="ddlAppId" class="form-control">
                                                        <option value="">--Select--</option>
                                                    </select>
                                                </div>
                                                <div id="divNearByZones" class="completeRemarks" style="max-height: 310px; overflow-y: auto; padding: 5px;"></div>

                                                <div class="col-md-12">
                                                    <div class="RequestIcons" style="padding: 10px">
                                                        <div class="mb-3 row">
                                                            <div class="col-sm-4">
                                                                <button type="button" class="btn btn-outline w-100" data-bs-dismiss="modal">
                                                                    <svg class="btn-ico" viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18"/></svg>
                                                                    Close
                                                                </button>
                                                            </div>
                                                            <div class="col-sm-4">
                                                                <button type="button" class="btn btn-secondary w-100" onclick="submitUser();">
                                                                    <svg class="btn-ico" viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20 6L9 17l-5-5"/></svg>
                                                                    Submit
                                                                </button>
                                                            </div>
                                                            <div class="col-sm-4">
                                                                <button type="button" class="btn btn-outline w-100" onclick="deleteLocation();return false;" id="btnDeleteLocation" style="background-color: #a4a4a4;">
                                                                    <table>
                                                                        <tr>
                                                                            <td align="center">
                                                                                <svg class="btn-ico" viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 7h16M9 7V4h6v3M6 7l1 13h10l1-13M10 11v5M14 11v5"/></svg></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td align="center" style="color: white; font-size: 14px; font-weight: 500;">Delete</td>
                                                                        </tr>
                                                                    </table>
                                                                </button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="modalAlert" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="NRSuccess">Alert</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <img src="../images/close-white.svg">
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="mb-3 text-center">
                                    <img src="../images/priority.png" alt="Icon Success">
                                </div>
                                <div class="mb-3 text-center">
                                    <span>OPERATIVES DETAILS ALREADY EXISTS.</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalReset" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down" style="min-width: 550px;">
                <div class="modal-content">
                    <div class="modal-header">
                        <h6 class="modal-title">Click 'Confirm' If You Are Ok To Reset  &nbsp;&nbsp;<span id="spanResetUserName"></span>'s Password</h6>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg">
                        </button>
                    </div>
                    <div class="headFoot" style="height: 0px; margin-top: -2px;">
                    </div>
                    <div id="DivReset" align="center" style="overflow-y: auto;">
                        <div id="OnHoldReleaseContent" class="Content" style="margin-bottom: 10px;">
                            <table width="95%">
                                <tr>
                                    <td align="center" style="padding: 20px; vertical-align: middle;">
                                        <span style="cursor: pointer; background-color: #FF725E; padding: 14px 10px; border-radius: 10px; margin: 5px; font-weight: bold; font-size: 15px; color: white;" onclick="Reset();return false;">Confirm </span>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="modalSuccess" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <img src="../images/close-white.svg">
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="mb-3 text-center">
                                    <img src="../images/icon-success.gif" alt="Icon Success">
                                    <div class="mb-3 text-center">
                                        <span id="LBLRequestResult"></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="modalNearByList" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="headNearbyLocations">Nearby Zones</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <img src="../images/close-white.svg">
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-12 completeRemarks" id="divNearByLocations" style="max-height: 310px; overflow-y: auto; padding: 5px;">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="modalAlertExport" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Alert</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <img src="../images/close-white.svg">
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="mb-3 text-center">
                                    <img src="../images/priority.png" alt="Icon Success">
                                </div>
                                <div class="mb-3 text-center">
                                    <span>Downloading Operatives Details... This may take few seconds, please wait..</span>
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
        <script type="text/javascript">
            // keeps the header in line with the rows when the grid is scrolled sideways
            document.addEventListener('scroll', function (e) {
                var data = e.target;
                if (!data.classList || !data.classList.contains('rgDataDiv')) return;
                var header = data.parentNode.querySelector('.rgHeaderDiv');
                if (header) header.scrollLeft = data.scrollLeft;
            }, true);
        </script>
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

            function toggleMastersSection(event) {
                if (event) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                var list = document.getElementById('mastersMenuList');
                var chev = document.getElementById('mastersChevron');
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