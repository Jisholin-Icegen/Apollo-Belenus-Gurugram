<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Locations.aspx.cs" Inherits="Master_Locations" EnableEventValidation="false" %>

<html lang="en">

<head>
    <title>Locations | TRACZO</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <!-- Favicon -->
    <link rel="icon" href="../favicon.png" />
    <!-- CSS -->
    <link rel="stylesheet" type="text/css" href="../css/bootstrap.min.css" />
    <link rel="stylesheet" type="text/css" href="../css/sumoselect.min.css">
    <link rel="stylesheet" type="text/css" href="../css/style.css" />
    <link href="../css/changepwd.css" rel="stylesheet" />

    <script src="../js/jquery-3.6.4.min.js" type="text/javascript"></script>
    <script src="../js/Location.js" type="text/javascript"></script>

    <script src="../js/aes.js" type="text/javascript"></script>
    <script src="../js/bulk.js" type="text/javascript"></script>
    <script src="../js/ChangePassword.js" type="text/javascript"></script>
    <telerik:RadCodeBlock ID="RadCodeBlock" runat="server">

        <script type="text/javascript">
            var dataSet = [], hurl =  '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' +'<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/Master/",
                CryptoKey = '<%=ConfigurationManager.AppSettings["CryptoKey"].ToString() %>',
                CryptoPwd = '<%=ConfigurationManager.AppSettings["CryptoIV"].ToString() %>',
                ConProtocol = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>',
                urlPageValidation =  '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' +'<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/MasterPage/Service/Service.aspx?",
                olddatetime = '', prebook = '', TimerHome, ToUpdate = false, ServiceCode = '1',
                FPatientName = '', TPatientName = '', MRDPatientName = '', GCancelReason, GFinishReason, GTagID, CurrentDStatus, GReqID, GPorterID, IsEdit, GMIndex = '0', GExtn = '', ReqDate = '', ReqTime = '', ReqCat = '0', RFromID = '0', RToID = '0', RPreBook = '0',
                Efrom, ETo, ECategory, EDate, EPatient, Remarks, AReqID, APorter1, APorter2, ADept, Isclear = false, PorterID1 = ''; PorterName1 = ''; PorterID = ''; PorterName = '', PORTERGROUP = '', ISMULTIPORTER = 'NO', IsReturn = 'NO',
                    MAReqID = '', MADept = '', MACount = 60, MANReqID = '', MANCount = 60, MANPorterID = '', MANPorterName = '', GPatientName = '', GFrom = '', GStatus = '2', GOMI = '0', GUser = '', ATReqNB = '',
                    IsMRD = 'NO';

            var PorterCurTasks = '', PendingTasks = '', ATPorterID = '', ATPorterName = '', ATStatus = '', ATReqNB = '';

            var EZoneID = '', EZoneName = '', EZone = '', EApName = '', EDepartment = '', EIsTwoPorterTask = '', EAddressEAddress = '', EIsActive = '', EFloorName = '', ENearByZoneArr = '', ENearByZoneIDs = '', ETag = '',
                EIsPorteringLocation = '', EIscateringLocation = '', EIsCleaningLocation = '', EIsSecurityLocation = '', EIsFeedbackLocation = '', ECleaningGroupID = '', ECleaningGroupName = '', EShortName = '';

            var grid, gridMasterTable, pageSize = 15, pageIndex = 0;


            $(document).ready(function () {

                ServiceCode = sessionStorage.getItem('ServiceCode');
                InitChangePassword();

                LoaddrFloorandKitchen();
                LoadProcess();
                LoaddrDevice();
                // LoaddrRoles();
                LoaddrFloor();
                $("#txtsearchNearbyZones").keyup(function () {

                    loadNBsuggesstion($(this).val());
                });


                $('textarea').keypress(function (event) {

                    var regex = new RegExp("^[a-zA-Z0-9]+$");
                    var arrValid = ["*", ",", "."];
                    var key = String.fromCharCode(!event.charCode ? event.which : event.charCode);

                    //alert(event.which);
                    if (!regex.test(key) && (event.which !== 32) && (event.which !== 13) && (!(arrValid.indexOf(key) > -1))) {
                        event.preventDefault();
                        return false;
                    }

                });



                $('input[type=search]').keypress(function (event) {

                    var regex = new RegExp("^[a-zA-Z0-9]+$");
                    var arrValid = ["*", ",", "."];
                    var key = String.fromCharCode(!event.charCode ? event.which : event.charCode);

                    //alert(key);
                    if (!regex.test(key) && (event.which !== 32) && (event.which !== 13) && (!(arrValid.indexOf(key) > -1))) {
                        event.preventDefault();
                        return false;
                    }

                });


                $('.services-btn-icon').click(function () {
                    // Remove 'active' class from all buttons
                    $('.services-btn-icon').removeClass('active');

                    // Add 'active' class to the clicked button
                    $(this).addClass('active');
                    ServiceCode = $(this).attr('id').replace("divService", "");
                    setServiceUpdates(ServiceCode);

                    // Get the rgb color of the clicked button
                    var rgbColor = $(this).data('color'); sessionStorage.setItem('ServiceCode', ServiceCode);

                    // Convert rgb to rgba by appending the opacity
                    var rgbaColor = rgbColor.replace('rgb', 'rgba').replace(')', ', 0.1)');
                    // Set the new rgba color to the CSS variable
                    $(':root').css('--active-color', rgbColor);
                    $(':root').css('--active-bg-color', rgbaColor);
                });

                $('#divService' + ServiceCode).trigger('click');


            });


            function setServiceUpdates(ServiceCode) {
                switch (ServiceCode) {
                    case "2":
                        $("#pageLinkPlanner").html('<a href="../Planner/SheduledBreakfast.aspx"> <span> <img src="../images/spiral-calendar.png" alt="Planner"></span> Shed. Breakfast </a> ');
                        break;
                    default:
                        $("#pageLinkPlanner").html('<a href="../Planner/Planner.aspx"> <span> <img src="../images/spiral-calendar.png" alt="Planner"></span> Planner </a>');


                }
                LoadProcess();
            }

            function LoadProcess() {
                //sessionStorage.getItem('ROLE', 'CONTROL ROOM');
                grid = $find('<%= GridLocation.ClientID %>');
                gridMasterTable = $find('<%= GridLocation.ClientID %>').get_masterTableView();
                LoadGrid();
            }

            function DatValidate() {
                var serviceId = $('#HFDWServiceId').val();
                document.getElementById("<%= HFDWExportHeader.ClientID %>").value = BuildHeader();
                document.getElementById("<%= HFDWSearchQuery.ClientID %>").value = Encrypt($('#TextSearchLocation').val());
                ShowModalPopUp("modalAlertExport");
                setTimeout('HideModalPopUp("modalAlertExport");', 3000);
                return true;
            }

            $(document).ready(function () {
                var storedServiceCode = sessionStorage.getItem('ServiceCode');
                if (storedServiceCode !== null) {
                    $('.services-btn-icon').removeClass('active');
                    $('#divService' + storedServiceCode).addClass('active');
                    $('#HFDWServiceId').val(storedServiceCode);
                } else {
                    $('#divService0').addClass('active');
                    $('#HFDWServiceId').val('0');
                    sessionStorage.setItem('ServiceCode', '0');
                }

                $('.services-btn-icon').click(function () {
                    $('.services-btn-icon').removeClass('active');
                    $(this).addClass('active');
                    var ServiceCode = $(this).attr('id').replace("divService", "");
                    sessionStorage.setItem('ServiceCode', ServiceCode);
                    $('#HFDWServiceId').val(ServiceCode);
                });

                $('#<%= LinkButton1.ClientID %>').click(function () {
                    var sc = sessionStorage.getItem('ServiceCode');
                    if (sc !== null) {
                        $('#HFDWServiceId').val(sc);
                    }
                });
            });



            function changeCheckBed(img) {
                var bedDiv = document.getElementById("bedContainer");

                if (img.getAttribute("data-checked") === "1") {
                    // UNCHECK
                    img.src = "../images/CNoCheck.png";
                    img.setAttribute("data-checked", "0");
                    bedDiv.style.display = "none";
                    $('#search_Device')[0].sumo.selectItem('0');

                    // Reset dropdown
                    // document.getElementById("txtBedNo").value = " ";
                } else {
                    // CHECK
                    img.src = "../images/CCheck.png";
                    img.setAttribute("data-checked", "1");
                    bedDiv.style.display = "block";
                }
            }


        </script>
    </telerik:RadCodeBlock>
    <style type="text/css">
        legend {
            font-size: 1rem !important;
            color: red;
            padding: 0px 15px;
            font-weight: bold;
            margin-top: -10px;
            margin-left: 20px;
            background: white;
            text-align: left;
            max-width: 100px;
        }

        fieldset {
            border: 1px solid gray;
            padding-left: 15px;
            padding-bottom: 15px;
            width: 100%;
        }

        .MultiPorter {
            display: block;
            margin-top: 15px;
            margin-left: 15px;
            cursor: pointer;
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
            font-weight: 12px;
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
                .input-error {
                    border: 1px solid red !important;
                }

                .error-message {
                    color: red;
                    font-size: 12px;
                    margin-top: 5px;
                    display: block;
                }

    </style>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <style type="text/css">
        /* ===== Theme copied from Index.aspx ===== */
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

        #mainRightPanel, #mainRightPanel button, #mainRightPanel input, #mainRightPanel select, #mainRightPanel textarea, .modal-content, .modal-content .form-control {
            font-family: var(--font) !important;
            -webkit-font-smoothing: antialiased
        }

        .screen-left-panel,
        .screen-left-panel .screen-left-sticky {
            background: var(--side) !important;
            background-color: var(--side) !important;
            color: #fff !important;
        }

            .screen-left-panel .hospital-title h5,
            .screen-left-panel .hospital-title h6,
            .screen-left-panel .hospital-title p,
            .screen-left-panel .left-panel-menu a,
            .screen-left-panel .profile-designation h6 {
                color: #E2EEF2 !important;
            }

            .screen-left-panel .left-panel-menu ul li > a {
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 8px;
            }

        .home-menu-toggle-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 24px;
            height: 24px;
            border: 0;
            border-radius: 6px;
            background: rgba(255, 255, 255, 0.14);
            color: #fff;
            cursor: pointer;
            flex-shrink: 0;
        }

        .home-expand-arrow {
            display: inline-block;
            font-size: 11px;
            transition: transform .2s ease;
        }

            .home-expand-arrow.is-rotated {
                transform: rotate(180deg);
            }

        .home-child-dashboards {
            display: none;
            list-style: none;
            margin: 4px 0 6px 14px;
            padding: 4px 0 4px 10px;
            border-left: 1.5px solid rgba(255, 255, 255, 0.28);
        }

            .home-child-dashboards.is-open {
                display: flex;
                flex-direction: column;
                gap: 2px;
            }

        .home-child-link {
            display: flex;
            align-items: center;
            width: 100%;
            padding: 6px 10px;
            border: 0;
            border-radius: 7px;
            background: transparent;
            color: #CFE2E8;
            font-size: 12px;
            font-weight: 600;
            text-align: left;
            cursor: pointer;
        }

            .home-child-link:hover {
                background: rgba(255, 255, 255, 0.1);
                color: #fff;
            }

            .home-child-link.is-active {
                background: rgba(255, 255, 255, 0.18);
                color: #fff;
                font-weight: 700;
            }

        .screen-left-panel .add-task-link {
            display: none !important;
        }

        #btnTraczoTabToggle,
        .btn-traczo-menu-toggle,
        .traczo-menu-popover {
            display: none !important;
        }

        .app-main {
            flex: 1;
            min-width: 0;
            display: flex;
            flex-direction: column
        }

        .app-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            flex-wrap: wrap;
            background: #fff;
            border-bottom: 1px solid var(--line);
            padding: 10px 18px;
            min-height: 68px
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

        .top-right {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
            margin-left: auto
        }

        .btn-add-task-top {
            display: inline-flex !important;
            align-items: center !important;
            justify-content: center !important;
            gap: 6px;
            height: 36px !important;
            padding: 0 16px !important;
            border: 0 !important;
            border-radius: 9px !important;
            background-color: var(--amber) !important;
            background: var(--amber) !important;
            color: #102A36 !important;
            font-size: 12.5px !important;
            font-weight: 700 !important;
            cursor: pointer;
            white-space: nowrap;
            opacity: 1 !important;
            visibility: visible !important;
            box-shadow: 0 2px 8px rgba(253, 185, 19, 0.35);
        }

            .btn-add-task-top:hover {
                background: #FFC93C !important;
                color: #102A36 !important;
            }

            .btn-add-task-top span {
                color: #102A36 !important;
            }

        .refresh-button {
            width: 36px;
            height: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid var(--line);
            border-radius: 10px;
            background: #fff;
            color: var(--navy);
            font-size: 17px;
            cursor: pointer
        }

            .refresh-button:hover {
                background: #EEF6F9
            }

            .refresh-button.refresh-spinning span {
                display: inline-block;
                animation: spinOnce .75s ease-in-out
            }

        @keyframes spinOnce {
            to {
                transform: rotate(360deg)
            }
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
            height: 36px;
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
            width: 26px;
            height: 26px;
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
            white-space: nowrap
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
            top: 44px;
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

        #mainRightPanel.screen-right-panel {
            min-width: 0;
            padding: 0 !important;
            background: var(--page) !important;
            border: 1px solid var(--line) !important;
            border-radius: 16px;
            color: var(--ink);
            font-size: 13.5px;
            text-align: left;
            overflow: visible !important
        }

        #mainRightPanel * {
            box-sizing: border-box
        }

        #mainRightPanel .app-top {
            position: relative;
            z-index: 50;
            border-radius: 16px 16px 0 0;
            padding: 10px 16px
        }
        #leftNavigationPanel.screen-left-panel,
        #leftNavigationPanel .screen-left-sticky,
        .screen-left-panel, .screen-left-panel .screen-left-sticky {
            background: #02465C !important;
            background-color: #02465C !important;
            background-image: none !important;
            color: #fff !important;
            border-right: 1px solid rgba(255,255,255,.12) !important;
        }

        #leftNavigationPanel .left-panel-menu ul li > div.home-menu-head,
        #leftNavigationPanel .hospital-title h5,
        #leftNavigationPanel .hospital-title h6,
        #leftNavigationPanel .hospital-title p,
        #leftNavigationPanel .profile-designation h6 {
            color: #E2EEF2 !important;
        }

        #leftNavigationPanel .home-child-link.is-active {
            background: rgba(255,255,255,.18) !important;
            color: #fff !important;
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

        #leftNavigationPanel .left-add-task {
            display: none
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

        #leftNavigationPanel .left-nav-item.is-active > .left-nav-row {
            background: rgba(255,255,255,.13);
            color: #fff;
            font-weight: 700
        }

            #leftNavigationPanel .left-nav-item.is-active > .left-nav-row::before {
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

            #leftNavigationPanel .left-nav-icon svg {
                width: 18px;
                height: 18px;
                fill: none;
                stroke: currentColor;
                stroke-width: 1.9;
                stroke-linecap: round;
                stroke-linejoin: round;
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
            transition: transform .2s ease;
            color: rgba(255,255,255,.7)
        }

            #leftNavigationPanel .left-nav-chevron svg {
                width: 14px;
                height: 14px;
                fill: none;
                stroke: currentColor;
                stroke-width: 2;
                stroke-linecap: round;
                stroke-linejoin: round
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

            #leftNavigationPanel .home-child-link.is-active {
                background: rgba(255,255,255,.18);
                color: #fff;
                font-weight: 700
            }

        #leftNavigationPanel .left-nav-masters {
            display: none
        }

            #leftNavigationPanel .left-nav-masters.is-open {
                display: block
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

            #leftNavigationPanel .left-footer-logout svg {
                width: 18px;
                height: 18px;
                fill: none;
                stroke: currentColor;
                stroke-width: 1.9;
                stroke-linecap: round;
                stroke-linejoin: round
            }

        #leftNavigationPanel .home-menu-toggle-btn,
        #leftNavigationPanel .home-menu-head,
        #leftNavigationPanel .home-expand-arrow,
        #leftNavigationPanel .home-child-dashboards {
            display: none !important
        }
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

        #addTask .addtask-header {
            padding: 14px 18px !important;
            border-radius: 10px;
            margin: 0 0 16px
        }

            #addTask .addtask-header h5, #addTask .addtask-header span {
                font-weight: 700 !important
            }

            #addTask .addtask-header .btn-close {
                border: 0;
                border-radius: 50%;
                padding: 6px;
                opacity: 1;
                display: flex;
                align-items: center;
                cursor: pointer
            }

                #addTask .addtask-header .btn-close img, #addTask .floating.btn-close img {
                    width: 18px;
                    height: 18px
                }

        #leftNavigationPanel .left-nav-icon img,
        #leftNavigationPanel .left-footer-logout img {
            width: 18px;
            height: 18px;
            object-fit: contain;
            filter: brightness(0) invert(1);
            opacity: 0.92;
            display: block;
        }

        #leftNavigationPanel .left-nav-chevron img {
            width: 14px;
            height: 14px;
            object-fit: contain;
            filter: brightness(0) invert(1);
            opacity: 0.75;
            display: block;
        }

        /* ===== Locations page layout ===== */
        body { background: var(--page); font-family: var(--font); color: var(--ink); }
        .dept-toolbar { display: flex; flex-wrap: wrap; align-items: center; gap: 12px; margin-bottom: 10px; padding: 10px 12px; background: #fff; border: 1px solid var(--line); border-radius: 14px; box-shadow: 0 3px 10px rgba(16,42,54,.05); }
        .dept-toolbar .dept-right { display: flex; align-items: center; gap: 12px; margin-left: auto; }
        #mainRightPanel .dept-btn { display: inline-flex; align-items: center; justify-content: center; gap: 6px; height: 36px; padding: 0 16px; border: 0; border-radius: 9px; background: var(--amber); color: var(--ink); font-size: 12.5px; font-weight: 700; text-decoration: none; cursor: pointer; }
        #mainRightPanel .dept-btn:hover { background: #FFC93C; color: var(--ink); }
        
        .dept-search { position: relative; width: 280px; max-width: 100%; }
        #mainRightPanel #TextSearchLocation { width: 100%; height: 36px; padding: 0 44px 0 10px; border: 1px solid #C9D6DE; border-radius: 8px; font-size: 12.5px; }
        #mainRightPanel .dept-search .search-submit { position: absolute; top: 0; right: 0; transform: none; width: 36px; height: 36px; border: 0; border-radius: 0 8px 8px 0; cursor: pointer; background: var(--navy) url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='2.2' stroke-linecap='round'%3E%3Ccircle cx='11' cy='11' r='8'/%3E%3Cpath d='M21 21l-4.35-4.35'/%3E%3C/svg%3E") center / 15px no-repeat; }
        .custom-tabs { gap: 6px; padding: 6px; background: #EEF3F6; border-radius: 12px; }
        .custom-tabs .nav-link { padding: 9px 22px; border: 0; border-radius: 9px; background: transparent; color: var(--muted); font-size: 12.5px; font-weight: 700; }
        .custom-tabs .nav-link:hover { background: #E3F1F5; color: var(--ink); }
        .custom-tabs .nav-link.active, .custom-tabs .nav-link.active:hover { background: var(--navy); color: #fff; box-shadow: 0 6px 14px rgba(4,71,91,.25); }

        /* add / edit popup */
        #addLocation label { color: var(--muted); font-size: 11.5px; font-weight: 700; }
        #addLocation .form-control, #addLocation .SumoSelect > .CaptionCont { border: 1px solid #C9D6DE; border-radius: 8px; font-size: 13px; }
        #addLocation .RequestIcons .btn { display: flex; align-items: center; justify-content: center; gap: 6px; height: 40px; padding: 0 10px; border-radius: 9px; font-size: 13px; font-weight: 700; }
        #addLocation .RequestIcons .btn img { width: 16px; height: 16px; object-fit: contain; }
        #addLocation .RequestIcons .btn-outline { border: 1px solid #C9D6DE; background: #fff; color: var(--ink); }
        #addLocation .RequestIcons .btn-secondary { border: 0; background: var(--navy); color: #fff; }
        #addLocation #btnDeleteLocation { border: 0; background: #C0392B !important; color: #fff; }
        #addLocation .RequestIcons table, #addLocation .RequestIcons tbody, #addLocation .RequestIcons tr { display: flex; align-items: center; gap: 6px; }
        #addLocation .RequestIcons td { padding: 0; }

        /* icons */
        #addLocation #btnDeleteLocation .dept-ico { color: #fff; }
        .dept-ico { flex: 0 0 auto; }
        /* row edit button: the image is added by Location.js, so it is redrawn here */
        #mainRightPanel .RadGrid .add-task-link a { display: inline-flex; align-items: center; justify-content: center; width: 32px; height: 32px; padding: 0; border: 0; border-radius: 8px; background: #E3F1F5; }
        #mainRightPanel .RadGrid .add-task-link a:hover { background: #CBE6EE; }
        #mainRightPanel .RadGrid .add-task-link img, #mainRightPanel .RadGrid .rgRow td:first-child img, #mainRightPanel .RadGrid .rgAltRow td:first-child img { box-sizing: border-box; width: 18px !important; height: 18px !important; object-fit: none; object-position: -999px -999px; cursor: pointer; background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%2304475B' stroke-width='2.2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M12 20h9M16.5 3.500a2.100 2.100 0 0 1 3 3L7 19l-4 1 1-4z'/%3E%3C/svg%3E") center / contain no-repeat; }
        /* page size box in the grid pager */
        #mainRightPanel .RadGrid .rgPager .RadComboBox { width: 72px !important; }
        #mainRightPanel .RadGrid .rgPager .RadComboBox input.rcbInput { width: 100% !important; height: 24px !important; min-height: 0 !important; margin: 0 !important; padding: 0 4px !important; color: var(--ink) !important; font-size: 12.5px !important; line-height: 24px !important; opacity: 1 !important; }

        #addLocation h5 { color: var(--navy); font-weight: 800; }
        #addLocation .btn-close { width: 32px; height: 32px; padding: 0; border: 0; border-radius: 50%; opacity: 1; background: #EEF3F8 url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23102A36' stroke-width='2.4' stroke-linecap='round'%3E%3Cpath d='M6 6l12 12M18 6L6 18'/%3E%3C/svg%3E") center / 14px no-repeat; }
        #addLocation .btn-close img { display: none; }

        #addLocation h5 { font-family: var(--font) !important; }
        #mainRightPanel .RadGrid input[type=submit] { height: 28px; padding: 0 14px; border: 0; border-radius: 8px; background: #E3F1F5; color: var(--navy); font-size: 12px; font-weight: 700; cursor: pointer; }
        #mainRightPanel .RadGrid input[type=submit]:hover { background: #CBE6EE; }

        /* ===== Grid ===== */
        #mainRightPanel .RadGrid { max-width: calc(100vw - 320px); text-align: left; border: 1px solid var(--line) !important; border-radius: 14px; overflow: hidden; background: #fff; font-family: var(--font); }
        #mainRightPanel .RadGrid .rgHeader, #mainRightPanel .RadGrid th.rgResizeCol, #mainRightPanel .RadGrid .rgHeaderDiv, #mainRightPanel .RadGrid .rgHeaderWrapper { background: var(--navy) !important; border: 0 !important; }
        #mainRightPanel .RadGrid .rgHeader, #mainRightPanel .RadGrid .rgHeader a { color: #fff !important; font-family: var(--font) !important; font-size: 12px !important; font-weight: 700 !important; padding: 12px 8px !important; vertical-align: middle !important; }
        #mainRightPanel .RadGrid .rgRow td, #mainRightPanel .RadGrid .rgAltRow td { padding: 10px 8px !important; border-style: none none solid !important; border-width: 0 0 1px !important; border-color: var(--line) !important; font-family: var(--font) !important; font-size: 12.5px !important; vertical-align: middle !important; overflow: hidden; overflow-wrap: anywhere; }
        #mainRightPanel .RadGrid .rgRow td { background: #fff; }
        #mainRightPanel .RadGrid .rgAltRow td { background: #F8FAFB; }
        #mainRightPanel .RadGrid .rgHoveredRow td { background: #EEF6F9; }
        #mainRightPanel .RadGrid .rgSelectedRow td { background: #E3F1F5 !important; color: var(--ink) !important; }
        #mainRightPanel .RadGrid .TatExceed td, #mainRightPanel .RadGrid tr.TatExceed > td { background-color: #fce4ec; }
        #mainRightPanel .RadGrid .rgPager td { padding: 8px 10px; background: #fff; border: 0; border-bottom: 1px solid var(--line); color: var(--muted); font-size: 12.5px; font-weight: 600; }

        @media (max-width: 900px) {
            #mainRightPanel .RadGrid { max-width: calc(100vw - 40px); }
            #mainRightPanel .rpt-toolbar > [class*="col-"]:last-child { margin-left: 0; }
        }
        #mainRightPanel .rpt-toolbar > .rpt-period { display: flex; flex-wrap: wrap; align-items: center; gap: 10px 16px; flex: 0 1 auto; max-width: 100%; }
        #mainRightPanel .rpt-period > .row { flex-wrap: nowrap; }
        #mainRightPanel .rpt-period > .rpt-org { flex-basis: 100%; }
        #tdGridPorter .RadGrid { max-width: 440px !important; }
    </style>
</head>
<body>
    <form id="formCategory" runat="server">
        <telerik:RadScriptManager ID="RadScriptManager" runat="server">
        </telerik:RadScriptManager>
        <asp:HiddenField ID="HFCancelReqID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFDWServiceId" runat="server" ClientIDMode="Static" />

        <asp:HiddenField ID="HFERID" runat="server" ClientIDMode="Static" />

        <asp:HiddenField ID="HFERNO" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFStatusID" runat="server" ClientIDMode="Static" />

        <asp:HiddenField ID="HFDWExportHeader" runat="server" ClientIDMode="Static" />

        <asp:HiddenField ID="HFDWSearchQuery" runat="server" ClientIDMode="Static" />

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

                    <!-- Left Panel -->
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
                                    <div class="crumb">Masters &amp; settings / <b>Locations</b></div>
                                    <h1 id="dashboardMainTitle">
                                        <span>Locations</span>
                                        <button type="button" id="watchTutorial" title="Diet Type Management Info">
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
                                    <div class="user-dept" style="display: none;"><span id="spnUserTypeLabel"></span><span id="spndepNurslocdept"></span></div>
                                </div>
                            </div>
                        </div>

                        <div class="app-content">
                        <div class="services-tabs-wrapper"  style="display: none;">

                                <div class="services-btn-icon" data-color="rgb(255, 116, 0)" id="divService0">
                                    <img src="../images/All-icon.png" />
                                    <span>Division</span>
                                </div>
                                <div class="services-btn-icon" data-color="rgb(255, 116, 0)" id="divService1">
                                    <img src="../images/porter-icon.svg" />
                                    <span>Portering</span>
                                </div>
                                <div class="services-btn-icon" data-color="rgb(12, 188, 139)" id="divService2">
                                    <img src="../images/cater-icon.png" />
                                    <span>Receipt and Distribution</span>
                                </div>
                                <div class="services-btn-icon" data-color="rgb(110, 48, 243)" id="divService3" style ="display:none">
                                    <img src="../images/clean-icon.svg" />
                                    <span>Clean</span>
                                </div>
                                <div class="services-btn-icon" data-color="rgb(255, 87, 51)" id="divService4" style ="display:none">
                                    <img src="../images/pest-icon.svg" />
                                    <span>Feedback</span>
                                </div>
                                <div class="services-btn-icon" data-color="rgb(255, 87, 51)" id="divService5" style ="display:none">
                                    <img src="../images/security-icon.svg" />
                                    <span>Security</span>
                                </div>
                            </div>
                        <div class="dept-toolbar">
                            <button type="button" class="dept-btn" id="BtnRemarks" onclick="AddLocation();">
                                <svg class="dept-ico" viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 5v14M5 12h14"/></svg>
                                <span id="txtBtnRemarks">Add</span>
                            </button>
                            <div class="dept-right">
                                <div id="tdExport">
                                    <asp:LinkButton ID="LinkButton1" runat="server" class="GridHeader dept-btn" OnClientClick="return DatValidate();"
                                            OnClick="Export_Location"> <svg class="dept-ico" viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 4v11M7 11l5 5 5-5M5 20h14"/></svg> <span>Export</span>
                                        </asp:LinkButton>
                                </div>
                                <div class="search-box dept-search">
                                    <input type="search" maxlength="30" autocomplete="off webauthn" id="TextSearchLocation" class="form-control" placeholder="Search">
                                    <input type="submit" value="" class="search-submit" onclick="LoadProcess(); return false;">
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-12" align="center">
                                <telerik:RadGrid ID="GridLocation" runat="server" AllowSorting="false" AllowPaging="true"
                                    AutoGenerateColumns="false" Width="99%" AllowMultiRowSelection="true" Style="min-height: 800px; background-color: rgba(254, 254, 254, 1);"
                                    Skin="Metro">
                                    <PagerStyle AlwaysVisible="true" Position="Top"></PagerStyle>
                                    <ClientSettings EnableRowHoverStyle="true">
                                        <%--<Selecting AllowRowSelect="false" EnableDragToSelectRows="false" UseClientSelectColumnOnly="false" />--%>
                                        <ClientEvents OnRowDataBound="GridLocation_RowDataBound" OnRowCreated="OnRowCreated"
                                            OnCommand="GridLocation_Command" OnRowClick="rowOnClick" />
                                        <Scrolling AllowScroll="True" UseStaticHeaders="true" ScrollHeight="700px"></Scrolling>
                                    </ClientSettings>
                                    <MasterTableView ClientDataKeyNames="ID,ZONENAME , SHORTNAME , ZONE , DEPARTMENT, DIVISION,ISTWOPORTERTASK , FLOORID, ISACTIVE,FLOORNAME, TAG,
                                                                         ISPORTERINGLOCATION,ISCATERINGLOCATION,ISCLEANINGLOCATION,ISSECURITYLOCATION,ISFEEDBACKLOCATION,CATERINGGROUPID,
                                                                         CLEANINGGROUPID,CLEANINGGROUPNAME,NEARBYZONES,DEVICEID,DEVICENAME,IMEINumber,ISBED"
                                        NoMasterRecordsText="NO REQUEST FOUND." TableLayout="Fixed" PageSize="15">
                                        <NoRecordsTemplate>
                                            <div class="LinkFont" style="padding-left: 10%">
                                                NO REQUEST FOUND.
                                            </div>
                                        </NoRecordsTemplate>
                                        <Columns>
                                            <%--<telerik:GridClientSelectColumn UniqueName="SELECT">
                                                                        <HeaderStyle Width="70px" HorizontalAlign="Center"></HeaderStyle>
                                                                    </telerik:GridClientSelectColumn>--%>

                                        <telerik:GridTemplateColumn UniqueName="EDIT" HeaderText="EDIT">
                                            <HeaderStyle Width="100px" />
                                            <ItemTemplate>
                                                <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="Edit" OnClientClick="editRow(this);" />
                                            </ItemTemplate>
                                        </telerik:GridTemplateColumn>

                                        <telerik:GridBoundColumn HeaderText="ZONE NAME" DataField="ZONENAME" UniqueName="ZONENAME">
                                            <HeaderStyle Width="250px" />
                                        </telerik:GridBoundColumn>

                                        <telerik:GridBoundColumn HeaderText="SHORT NAME" DataField="SHORTNAME" UniqueName="SHORTNAME">
                                            <HeaderStyle Width="200px" />
                                        </telerik:GridBoundColumn>
                                             <telerik:GridBoundColumn HeaderText="FLOOR NAME" DataField="FLOORNAME" UniqueName="FLOORNAME">
                                             <HeaderStyle Width="200px" />
                                         </telerik:GridBoundColumn>
                                                <telerik:GridBoundColumn HeaderText="DEVICE NAME" DataField="DEVICENAME" UniqueName="DEVICENAME">
                                            <HeaderStyle Width="200px" />
                                        </telerik:GridBoundColumn>
                                                    <telerik:GridBoundColumn HeaderText="IS BED" DataField="ISBED" UniqueName="ISBED">
                                                        <HeaderStyle Width="200px" />
                                                    </telerik:GridBoundColumn>



                                      <%--  <telerik:GridBoundColumn HeaderText="DIVISION" DataField="DIVISION" UniqueName="DIVISION">
                                            <HeaderStyle Width="250px" />
                                        </telerik:GridBoundColumn>--%>

                                       <%-- <telerik:GridBoundColumn HeaderText="ZONE" DataField="ZONE" UniqueName="ZONE">
                                            <HeaderStyle Width="200px" />
                                        </telerik:GridBoundColumn>--%>

                                       <%-- <telerik:GridBoundColumn HeaderText="DEPARTMENT" DataField="DEPARTMENT" UniqueName="DEPARTMENT">
                                            <HeaderStyle Width="250px" />
                                        </telerik:GridBoundColumn>--%>

                                        <telerik:GridBoundColumn HeaderText="ISACTIVE" DataField="ISACTIVE" UniqueName="ISACTIVE">
                                            <HeaderStyle Width="150px" />
                                        </telerik:GridBoundColumn>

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
                    <!-- /Right Panel -->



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
                                                            <!-- <div class="date">
                                        <img src="../images/spiral-calendar.png" alt="Date"> 03-Mar-2023
                                    </div> -->

                                                        </div>
                                                        <div class="export-link" onclick="ValidatePassword()">
                                                            <a href="#" class="btn btn-secondary">
                                                                <img src="../images/memo.png" alt="Change">
                                                                Change
                                                            </a>
                                                        </div>
                                                        <%--<asp:Button ID="BtnSave" runat="server" Text="CHANGE" Style="background-color: rgba(32, 72, 132, 1);
                                                    border: none; padding: 5px 10px; color: white; font-weight: lighter !important;
                                                    font-size: 14px; border-radius: 0px !important; font-family: monospace;" OnClientClick="ValidatePassword();return false;" />--%>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>

                            </div>
                            <div style="text-align: justify;">
                                <span style="color: red; /* font-size: 15px; */">*</span><%-- The password must contain at least one digit and one lowercase English character and one uppercase English character and one special character from the specified set [!@#$%^&amp;*()\-+.]--%>

                                <div id="message">
                                    <h6>Password must contain the following:</h6>
                                    <p id="letter" class="invalid">A lowercase letter</p>
                                    <p id="capital" class="invalid">A capital (uppercase) letter</p>
                                    <p id="splChar" class="invalid">A special harecter [!@#$%^&*()\-+.] letter</p>

                                    <p id="number" class="invalid">A number</p>
                                    <p id="length" class="invalid">Minimum 6 characters</p>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade addTask" id="addLocation" tabindex="-1" aria-labelledby="addLocationLabel" aria-hidden="true" style="margin-top: 50px;">
            <div class="modal-dialog modal-xl">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="d-flex justify-content-between">
                            <div class="form-wrap me-4">
                                <div class="d-flex align-items-center justify-content-between mb-4">
                                    <h5 id="LocationHeader" style="font-family: monospace;"></h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                                        <img src="../images/close-white.svg">
                                    </button>
                                </div>
                                <form id="formRequest">


                                    <div class="row">
                                        <div class="col-md-7">
                                            <div class="row">

                                                <div class="col-md-12" id="containerFrom">
                                                    <div class="mb-3">
                                                        <label>ZONE NAME <span style="color: red;">*</span></label>
                                                        <span id="errorZoneName" class="error-message"></span>
                                                        <textarea maxlength="50" name="txtZoneName" rows="1" class="form-control" placeholder="Zone Name" id="txtZoneName" style="padding: 15px;"></textarea>

                                                    </div>
                                                </div>

                                               <div class="mb-3">
                                                <label>SHORT NAME </label>
                                                  <input type="text" maxlength="20" name="txtShortName" class="form-control" placeholder="Short Name" id="txtShortName" style="padding: 10px;">
                                                </div>
<%--                                              <div class="col-md-12">
                                                    <div class="mb-3">
                                                        <label>ZONE</label>
                                                        <select name="selectFloor" id="search_floorName" tabindex="1" class="form-control search_test">
                                                            <option value="0">--Select--</option>
                                                        </select>
                                                    </div>
                                                </div>


                                                <div class="col-md-12">
                                                    <div class="mb-3">
                                                        <label id="lblZoneType">DEPARTMENT</label>
                                                        <select name="selectFloor" id="search_KitchenZone" tabindex="1" class="form-control search_test">
                                                            <option value="0">--Select--</option>
                                                        </select>
                                                    </div>
                                                </div>--%>

                                                 <div class="col-md-12">
                                                     <div class="mb-3">
                                                         <label>FLOOR NAME <span style="color: red;">*</span></label>
                                                         <span id="errorFloor" class="error-message"></span>
                                                         <select name="selectFloor" id="search_FloorName" tabindex="1" class="form-control search_test">
                                                             <option value="0">--Select--</option>
                                                         </select>
                                                     </div>
                                                 </div>

                                                <div class="col-md-12" style="display:none">
                                                    <div class="mb-3">
                                                        <label>ZONE</label>
                                                        <select name="selectZones" id="search_ZonesName" tabindex="1" class="form-control search_test">
                                                            <option value="0">--Select--</option>
                                                        </select>
                                                    </div>
                                                </div>

                                                <%-- <div class="col-md-12">
                                                 <div class="mb-3">
                                                     <label>Nearby Zones</label>

                                                     <textarea maxlength="50" name="txtsearchNearbyZones" rows="1" class="form-control" placeholder="Enter here.." id="txtsearchNearbyZones" style="padding: 15px;"></textarea>
                                                     <div id="suggesstionNearBy" class="col-md-6"></div>

                                                 </div>
                                             </div>--%>
                                                  <div style="display: flex; align-items: center; gap: 20px; padding: 15px; background-color: #f8f9fa; border-radius: 8px;">
                                                  <img 
                                                      src="../images/CNoCheck.png" 
                                                      id="chkIsActive" 
                                                      onclick="changeCheck(this);" 
                                                      data-value="ISACTIVE"
                                                      style="width: 23px; cursor: pointer;" />
                                                  <label style="font-weight: 600; font-size: 16px;">
                                                      IS ACTIVE <span style="color: red;">*</span>
                                                  </label>
                                              </div>


                                                <div class="col-md-12" style="display:none">
                                                    <div class="mb-3">
                                                        <label id="lblZoneType">DEPARTMENT</label>
                                                        <select name="selectDepartments" id="search_DepartmentZone" tabindex="1" class="form-control search_test">
                                                            <option value="0">--Select--</option>
                                                        </select>
                                                    </div>
                                                </div>

                                                
                                                <div class="col-md-12" id="containerAddress" style="display:none">
                                                    <div class="mb-3">
                                                        <label>ADDRESS</label>
                                                        <textarea maxlength="250" name="txtAddress" rows="1" class="form-control" placeholder="Address" id="txtAddress" style="padding: 15px;"></textarea>
                                                    </div>
                                                </div>

<%--                                                <div class="col-md-12">
                                                    <div class="mb-3">
                                                        <label>CLEANING ZONE</label>
                                                        <select name="selectFloor" id="search_CleaningZone" tabindex="1" class="form-control search_test">
                                                            <option value="0">--Select--</option>
                                                        </select>
                                                    </div>
                                                </div>--%>

                                                <div class="col-md-12" id="containerMac" style="display: none">
                                                    <div class="mb-3">
                                                        <label>MAC ID</label>
                                                        <textarea maxlength="50" name="txtMacId" rows="1" class="form-control" placeholder="Mac ID" id="txtMacId" style="padding: 15px;"></textarea>
                                                    </div>
                                                </div>

                                                <div class="col-md-12" id="containerAP" style="display: none">
                                                    <div class="mb-3">
                                                        <label>AP NAME</label>
                                                        <textarea maxlength="50" name="txtAPName" rows="1" class="form-control" placeholder="AP Name" id="txtAPName" style="padding: 15px;"></textarea>
                                                    </div>
                                                </div>

<%--                                                <div class="col-md-12" id="containerMP" style="padding-top: 20px; margin-bottom: 30px;" align="center">
                                                    <table style="width: 100%;">
                                                        <tr>
                                                            <td style="padding-left: 10px; padding-top: 15px;">
                                                                <label>DIRECTORATE</label>
                                                            </td>
                                                            <td style="padding-left: 10px; padding-right: 10px;">
                                                                <img 
                                                                    src="../images/CNoCheck.png" 
                                                                    id="chkDirectorate" 
                                                                    onclick="changeCheck(this);" 
                                                                    data-value="DIRECTORATE"
                                                                    style="width: 23px" 
                                                                    class="MultiPorter" />
                                                            </td>

                                                            <td style="padding-left: 10px; padding-top: 15px;">
                                                                <label>LICENSED</label>
                                                            </td>
                                                            <td style="padding-left: 10px; padding-right: 10px;">
                                                                <img 
                                                                    src="../images/CNoCheck.png" 
                                                                    id="chkLicensed" 
                                                                    onclick="changeCheck(this);" 
                                                                    data-value="LICENSED"
                                                                    style="width: 23px" 
                                                                    class="MultiPorter" />
                                                            </td>
                                                        </tr>

                                                        <tr>
                                                            <td style="padding-left: 10px; padding-top: 15px;">
                                                                <label>LOG IDENTIFIERS</label>
                                                            </td>
                                                            <td style="padding-left: 10px; padding-right: 10px;">
                                                                <img 
                                                                    src="../images/CNoCheck.png" 
                                                                    id="chkLogIdentifiers" 
                                                                    onclick="changeCheck(this);" 
                                                                    data-value="LOG_IDENTIFIERS"
                                                                    style="width: 23px" 
                                                                    class="MultiPorter" />
                                                            </td>

                                                            <td style="padding-left: 10px; padding-top: 15px;">
                                                                <label>IS ACTIVE</label>
                                                            </td>
                                                            <td style="padding-left: 10px; padding-right: 10px;">
                                                                <img 
                                                                    src="../images/CNoCheck.png" 
                                                                    id="chkIsActive" 
                                                                    onclick="changeCheck(this);" 
                                                                    data-value="ISACTIVE"
                                                                    style="width: 23px" 
                                                                    class="MultiPorter" />
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </div>--%>
                                                <div class="col-md-12" id="containerMP" style="padding-top: 20px; margin-bottom: 30px;" align="center">
                                                    <table style="width: 100%;">
                                                        <tr style="display: none;">
                                                            <td style="padding-left: 10px; padding-top: 15px;">
                                                                <label>DIRECTORATE</label>
                                                            </td>
                                                            <td style="padding-left: 10px; padding-right: 10px;">
                                                                <img 
                                                                    src="../images/CNoCheck.png" 
                                                                    id="chkDirectorate" 
                                                                    onclick="changeCheck(this);" 
                                                                    data-value="DIRECTORATE"
                                                                    style="width: 23px" 
                                                                    class="MultiPorter" />
                                                            </td>
                                                            <td style="padding-left: 10px; padding-top: 15px;">
                                                                <label>LICENSED</label>
                                                            </td>
                                                            <td style="padding-left: 10px; padding-right: 10px;">
                                                                <img 
                                                                    src="../images/CNoCheck.png" 
                                                                    id="chkLicensed" 
                                                                    onclick="changeCheck(this);" 
                                                                    data-value="LICENSED"
                                                                    style="width: 23px" 
                                                                    class="MultiPorter" />
                                                            </td>
                                                        </tr>

                                                        <tr>
                                                            <td style="display: none;">
                                                                <label>LOG IDENTIFIERS</label>
                                                            </td>
                                                            <td style="display: none;">
                                                                <img 
                                                                    src="../images/CNoCheck.png" 
                                                                    id="chkLogIdentifiers" 
                                                                    onclick="changeCheck(this);" 
                                                                    data-value="LOG_IDENTIFIERS"
                                                                    style="width: 23px" 
                                                                    class="MultiPorter" />
                                                            </td>

<%--                                                            <td style="padding-left: 100px; padding-top: 15px;">
                                                                <label>IS ACTIVE</label>
                                                            </td>
                                                            <td style="padding-left: 10px; padding-right: 360px;">
                                                                <img 
                                                                    src="../images/CNoCheck.png" 
                                                                    id="chkIsActive" 
                                                                    onclick="changeCheck(this);" 
                                                                    data-value="ISACTIVE"
                                                                    style="width: 23px" 
                                                                    class="MultiPorter" />
                                                            </td>--%>
                                                        </tr>
                                                    </table>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-5">
                                            <div class="row">
                                                
<%--                                                    <div class="mb-3">
                                                        <label>TAG</label>
                                                        <textarea maxlength="50" name="txtTAG" rows="1" class="form-control" placeholder="#Tag" id="txtTAG" style="padding: 15px;"></textarea>
                                                    </div>
                                                </div>--%>
                                                  
                                                        <div style="display: flex; align-items: center; gap: 20px; padding: 15px; background-color: #f8f9fa; border-radius: 8px;">
                                                            <img 
                                                                src="../images/CNoCheck.png" 
                                                                id="chkIsBed" 
                                                                onclick="changeCheckBed(this);" 
                                                                data-value="ISBED"
                                                                style="width: 23px; cursor: pointer;" />
                                                            <label style="font-weight: 600; font-size: 16px;">IS BED</label>
                                                       

                                                        
                                                             
                                                            </div>
                                                <br />
                                                 <br />
                                                       <div>
                                                        <div class="mb-3" id="bedContainer" style="display:none;">

                                                             
                                                             <div class="col-md-12">
                                                                     <div class="mb-3">
                                                                         <label id="lblDeviceType">DEVICE  NAME</label>
                                                                         <select name="search_Device" id="search_Device" tabindex="1" class="form-control search_test">
                                                                             <option value="0">--Select--</option>
                                                                         </select>
                                                                     </div>
                                                                 </div>

                                                           <%-- <label id="lblbedType">BED NO:</label>
                                                            <select name="selectBed" id="search_Bed" tabindex="1" class="form-control search_test">
                                                                <option value="0">--Select--</option>
                                                            </select>--%>
                                                        </div>
                                                           </div>
                                                  <br />
                                                <div>

                                                </div>

                                                          
                                                        <br />

                                                    <div class="col-md-12">
                                                                <div class="mb-3">
                                                                    <label>Nearby Zones</label>

                                                                    <textarea maxlength="50" name="txtsearchNearbyZones" rows="1" class="form-control" placeholder="Enter here.." id="txtsearchNearbyZones" style="padding: 15px;"></textarea>
                                                                    <div id="suggesstionNearBy" class="col-md-6"></div>

                                                                </div>
                                                            </div>

                                                  <%--  <div style="display: flex; align-items: center; gap: 20px; padding: 15px; background-color: #f8f9fa; border-radius: 8px;">
                                                        <img 
                                                            src="../images/CNoCheck.png" 
                                                            id="chkIsActive" 
                                                            onclick="changeCheck(this);" 
                                                            data-value="ISACTIVE"
                                                            style="width: 23px; cursor: pointer;" />
                                                        <label style="font-weight: 600; font-size: 16px;">
                                                            IS ACTIVE <span style="color: red;">*</span>
                                                        </label>
                                                    </div>--%>
                                                <div class="col-md-12" id="containerTurnaroundTime" style="display:none">
                                                  <div class="mb-3">
                                                    <label>TURNAROUND TIME</label>
                                                    <input type="time" name="turnaroundTime" id="turnaroundTime" class="form-control" required />
                                                  </div>
                                                </div>

                                                <div class="col-md-12" id="containerSkillsSome" style="display:none">
                                                  <div class="mb-3">
                                                    <label>Skills Required by Some Employees</label>
                                                    <textarea maxlength="40" name="skillsRequiredBySome" rows="1" class="form-control" placeholder="Enter skills" id="skillsRequiredBySome" style="padding: 15px;"></textarea>
                                                  </div>
                                                </div>

                                                <div class="col-md-12" id="containerSkillsAll" style="display:none">
                                                  <div class="mb-3">
                                                    <label>Skills Required by All Employees</label>
                                                    <textarea maxlength="40" name="skillsRequiredByAll" rows="1" class="form-control" placeholder="Enter skills" id="skillsRequiredByAll" style="padding: 15px;"></textarea>
                                                  </div>
                                                </div>
                                                 <div class="col-md-12">


<%--                                                  <div class="mb-3">
                                                    <label style="font-weight: 600;">DIVISION <span style="color: red;">*</span></label> 
                                                    <div id="containerDivision" style="padding-top: 10px;">
                                                      <table>
                                                        <tr>
                                                          <td style="padding-left: 10px; padding-top: 10px;">
                                                            <div style="display: inline-flex; align-items: center; cursor: pointer;">
                                                              <img 
                                                                src="../images/CNoCheck.png" 
                                                                id="chkQAH" 
                                                                onclick="changeCheck(this);" 
                                                                data-value="Queen Alexandra Hospital" 
                                                                class="MultiPorter MultiPorterDivision" 
                                                                style="width: 18px; height: 18px; margin-right: 8px;" />
                                                              <span>Queen Alexandra Hospital</span>
                                                            </div>
                                                          </td>
                                                        </tr>
                                                        <tr>
                                                          <td style="padding-left: 10px; padding-top: 10px;">
                                                            <div style="display: inline-flex; align-items: center; cursor: pointer;">
                                                              <img 
                                                                src="../images/CNoCheck.png" 
                                                                id="chkRAD" 
                                                                onclick="changeCheck(this);" 
                                                                data-value="Receipt and Distribution" 
                                                                class="MultiPorter MultiPorterDivision" 
                                                                style="width: 18px; height: 18px; margin-right: 8px;" />
                                                              <span>Receipt and Distribution</span>
                                                            </div>
                                                          </td>
                                                        </tr>
                                                      </table>
                                                    </div>
                                                  </div>--%>
                                                </div>

<%--                                                <div class="col-md-12">
                                                    <div class="mb-3">
                                                        <label>Nearby Zones</label>

                                                        <textarea maxlength="50" name="txtsearchNearbyZones" rows="1" class="form-control" placeholder="Enter here.." id="txtsearchNearbyZones" style="padding: 15px;"></textarea>
                                                        <div id="suggesstionNearBy" class="col-md-6"></div>

                                                    </div>
                                                </div>--%>

                                                <div id="divNearByZones" class="completeRemarks" style="max-height: 310px; overflow-y: auto; padding: 5px;"></div>
                                                <div class="col-md-12">
                                                    <div class="RequestIcons" style="padding: 10px">
                                                        <div class="mb-3 row">
                                                            <div class="col-sm-4">
                                                                <button type="button" class="btn btn-outline w-100"
                                                                    data-bs-dismiss="modal">
                                                                    <img src="../images/multiply.svg">
                                                                    Close</button>
                                                            </div>

                                                            <div class="col-sm-4">
                                                                <button type="button" class="btn btn-secondary w-100" onclick="submitLocation();">
                                                                    <svg class="dept-ico" viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20 6L9 17l-5-5"/></svg>
                                                                    Submit</button>
                                                            </div>
                                                            <div class="col-sm-4">
                                                                <button type="button" class="btn btn-outline w-100" onclick="deleteLocation();return false;" id="btnDeleteLocation" style="background-color: #a4a4a4;">
                                                                    <table>
                                                                        <tr>
                                                                            <td align="center">
                                                                                <svg class="dept-ico" viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 7h16M9 7V4h6v3M6 7l1 13h10l1-13M10 11v5M14 11v5"/></svg></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td align="center" style="color: white; transition: 0.5s; border-radius: 10px; font-size: 14px; font-weight: 500;">Delete</td>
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

<%--                                    <div class="col-md-12" id="containerServices" style="padding-top: 20px; padding-left: 20px; margin-bottom: 30px;" align="center">
                                                <fieldset>
                                                        <legend>SERVICES</legend>
                                                        <div class="row">
                                                            <div class="col-md-5">
                                                                <table style="width: 100%">
                                                                    <tr>
                                                                        <td style="padding-left: 10px; padding-top: 15px;">
                                                                            <label style="font-size: 15px;">Portering</label>
                                                                        </td>
                                                                        <td style="padding-left: 10px; padding-right: 10px;">
                                                                            <img src="../images/CNoCheck.png" id="chkIsPortering" onclick="changeCheck(this);" style="width: 23px" class="MultiPorter">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </div>
                                                            <div class="col-md-5">
                                                                <table style="width: 100%">
                                                                    <tr>
                                                                        <td style="padding-left: 10px; padding-top: 15px;">
                                                                            <label style="font-size: 15px;">Receipt and Distribution</label>
                                                                        </td>
                                                                        <td style="padding-left: 10px; padding-right: 10px;">
                                                                            <img src="../images/CNoCheck.png" id="chkIsCatering" onclick="changeCheck(this);" style="width: 23px" class="MultiPorter">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </fieldset>
                                                </div>--%>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col"></div>
                                </form>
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
                        <form>
                            <div class="row">
                                <div class="col-md-12">
                                    <div class="mb-3 text-center">
                                        <img src="../images/priority.png" alt="Icon Success">
                                    </div>
                                    <div class="mb-3 text-center">
                                        <span>LOCATION DETAILS ALREADY EXISTS.</span>
                                    </div>
                                </div>
                            </div>
                        </form>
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
                        <form>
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
                        </form>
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
                        <form>
                            <div class="row">
                                <div class="col-md-12 completeRemarks" id="divNearByLocations" style="max-height: 310px; overflow-y: auto; padding: 5px;">
                                </div>
                            </div>
                        </form>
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
                        <form>
                            <div class="row">
                                <div class="col-md-12">
                                    <div class="mb-3 text-center">
                                        <img src="../images/priority.png" alt="Icon Success">
                                    </div>
                                    <div class="mb-3 text-center">
                                        <span>Downloading Location Details... This may take few seconds, please wait..</span>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <!-- JS CSS -->
        <script src="../js/bootstrap.bundle.min.js"></script>
        <script src="../js/jquery.sumoselect.min.js"></script>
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

            /* Home child menus live on Index.aspx: remember the chosen tab, then open Index */
            function goHomeTab(tabId) {
                try { sessionStorage.setItem('TraczoTargetTab', tabId); } catch (err) { }
                window.location = "../Index/Index.aspx";
            }

            $(function () {
                var userName = sessionStorage.getItem('NAME') || 'Admin';
                $('#spndepNursname, #spanUserName').text(userName);
                var initials = $.trim(userName).split(/\s+/).map(function (p) { return p.charAt(0).toUpperCase(); }).join('').substring(0, 2);
                $('#leftFooterAvatar').text(initials || 'AD');

                /* same role-wise child menus as Index.aspx */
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
<script>

    function loadZoneDepartmentDropdowns() {
        var FinalUrl = hurl + "Service/Service.aspx?" +
            "Process=" + encodeURIComponent(Encrypt("GETZONEDEPARTMENT"));

        $.ajax({
            type: "POST",
            url: FinalUrl,
            data: {},
            dataType: "json",
            success: function (data) {

                var $zoneSelect = $('#search_ZonesName');
                $zoneSelect.empty().append($('<option>', {
                    value: '0',
                    text: '--Select--'
                }));

                if (data && data.zones && Array.isArray(data.zones)) {
                    data.zones.forEach(function (zone) {
                        $zoneSelect.append($('<option>', {
                            value: zone.id || '',
                            text: zone.name || 'Unknown'
                        }));
                    });
                }

                if ($zoneSelect[0] && $zoneSelect[0].sumo) {
                    $zoneSelect[0].sumo.reload();
                }

                var $deptSelect = $('#search_DepartmentZone');
                $deptSelect.empty().append($('<option>', {
                    value: '0',
                    text: '--Select--'
                }));

                if (data && data.departments && Array.isArray(data.departments)) {
                    data.departments.forEach(function (dept) {
                        $deptSelect.append($('<option>', {
                            value: dept.id || '',
                            text: dept.name || 'Unknown'
                        }));
                    });
                }

                if ($deptSelect[0] && $deptSelect[0].sumo) {
                    $deptSelect[0].sumo.reload();
                }
            },
            error: function (xhr, status, error) {
                console.error("Error loading dropdown data:", status, xhr.status, xhr.responseText.substring(0, 200));
            }
        });
    }
    function changeCheck(imgElem) {
        if (imgElem.src.includes("CNoCheck.png")) {
            imgElem.src = "../images/CCheck.png";
        } else {
            imgElem.src = "../images/CNoCheck.png";
        }
    }

    function getSelectedMultiCheckValue(className) {
        let values = [];
        $(className).each(function () {
            if ($(this).attr('src').includes("CCheck.png")) {
                values.push($(this).data('value'));
            }
        });
        return values.join(', ');
    }


    $(document).ready(function () {
        $('#search_ZonesName').SumoSelect();
        $('#search_DepartmentZone').SumoSelect();

        loadZoneDepartmentDropdowns();
    });

    function isChecked(selector) {
        return $(selector).attr('src') && $(selector).attr('src').includes("CCheck.png");
    }

    function getCheckedValues(className) {
        var values = [];
        $('.' + className).each(function () {
            if ($(this).attr('src') && $(this).attr('src').includes("CCheck.png")) {
                values.push($(this).data('value'));
            }
        });
        return values.join(',');
    }

   <%-- function editRow(button) {
        var row = button.closest('tr');

        var grid = $find("<%= GridLocation.ClientID %>");
        var dataItem = grid.get_masterTableView().get_dataItems()[row.rowIndex];

        var ZoneID = dataItem.get_dataKeyValue("ID");

        $.ajax({
            type: "POST",
            url: "Service/Service.aspx/GetLocationDetails",
            data: JSON.stringify({ ZoneID: ZoneID }),
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (response) {
                var location = response.d;

                setEditLocation(location.ZoneID, location.ZoneName, location.ShortName, location.Zone, location.Department, location.IsActive);
            },
            error: function (xhr, status, error) {
                console.error("Error fetching location data: " + error);
            }
        });
    }--%>

    function selectSumoByValue(sumoId, value) {
        var options = $('#' + sumoId + ' option');
        var indexToSelect = -1;
        options.each(function (index) {
            var optionValue = $(this).val().trim();
            var optionText = $(this).text().trim();

            if (optionValue === value || optionText === value) {
                indexToSelect = index;
                return false;
            }
        });

        if (indexToSelect !== -1) {
            $('#' + sumoId)[0].sumo.selectItem(indexToSelect);
        } else {
            console.warn("Value not found in dropdown:", value);
        }
    }
    function clearLocationForm() {
        $('#errorZoneName').text('');
        $('#errorFloor').text('');

        $('#txtZoneName').val('');
        $('#txtShortName').val('');
        $('#search_ZonesName').val('0');
        $('#search_ZonesName')[0].sumo.reload();

        $('#search_DepartmentZone').val('0');
        $('#search_DepartmentZone')[0].sumo.reload();

        $('#chkIsActive').attr("src", "../images/CNoCheck.png");

        $('#chkQAH').attr('src', "../images/CNoCheck.png");
        $('#chkRAD').attr('src', "../images/CNoCheck.png");

        $('#LocationHeader').html('Add New Location');
    }

    //function AddLocation() {
    //    clearLocationForm();
    //    $('#addLocation').modal('show');
    //}

    //function setEditLocation(ZoneID, ZoneName, ShortName, Division, Zone, Department, IsActive) {
    //    console.log({
    //        ZoneID,
    //        ZoneName,
    //        ShortName,
    //        Division,
    //        Zone,
    //        Department,
    //        IsActive
    //    });
    //    $('#txtZoneName').val(ZoneName);
    //    $('#txtShortName').val(ShortName);
    //    $('#search_ZonesName').val(Zone);
    //    $('#search_DepartmentZone').val(Department);

    //    const active = (IsActive && (IsActive.toString().toLowerCase() === 'yes' || IsActive === '1'));
    //    $('#chkIsActive').attr("src", active ? "../images/CCheck.png" : "../images/CNoCheck.png");

    //    if (Division) {
    //        var divs = Division.split(',');
    //        divs.forEach(function (div) {
    //            div = div.trim();
    //            if (div === 'Queen Alexandra Hospital') {
    //                $('#chkQAH').attr('src', "../images/CCheck.png");
    //            }
    //            else {
    //                $('#chkRAD').attr('src', "../images/CCheck.png");
    //            }
    //        });
    //    }

    //    selectSumoByValue('search_ZonesName', Zone);
    //    selectSumoByValue('search_DepartmentZone', Department);


    //    $('#editModal').modal('show');
    //    $('#LocationHeader').html('Edit Location #' + ZoneName);
    //}

    //$('#chkIsActive').on('change', function () {
    //});

    //function encryptAES(text) {
    //    const key = CryptoJS.enc.Utf8.parse('9090909090909090');
    //    const iv = CryptoJS.enc.Utf8.parse('9090909090909090');

    //    const encrypted = CryptoJS.AES.encrypt(text, key, {
    //        iv: iv,
    //        mode: CryptoJS.mode.CBC,
    //        padding: CryptoJS.pad.Pkcs7
    //    });

    //    return encodeURIComponent(encrypted.toString());
    //}

    //function submitLocation()
    //{
    //    $('#txtZoneName, #search_ZonesName, #search_DepartmentZone').removeClass('input-error');
    //    $('#errorZoneName, #errorZone, #errorDepartment').text('');

    //    let isValid = true;

    //    var ZoneName = $('#txtZoneName').val().trim();
    //    var ShortName = $('#txtShortName').val().trim();
    //    var Zone = $('#search_ZonesName').val();
    //    var Department = $('#search_DepartmentZone').val();
    //    var Address = $('#txtAddress').val().trim();
    //    var TurnaroundTime = $('#turnaroundTime').val() || "00:00:00";
    //    if (TurnaroundTime.length === 5) TurnaroundTime += ":00";

    //    var SkillRequiredSome = $('#skillsRequiredBySome').val();
    //    var SkillRequiredAll = $('#skillsRequiredByAll').val();

    //    var Division = getCheckedValues('MultiPorterDivision');
    //    var Directorate = isChecked('#chkDirectorate') ? "1" : "0";
    //    var Licensed = isChecked('#chkLicensed') ? "1" : "0";
    //    var IsActive = isChecked('#chkIsActive') ? "1" : "0";
    //    var LogIdentifiers = isChecked('#chkLogIdentifiers') ? "1" : "0";

    //    if (!ZoneName) {
    //        $('#txtZoneName').addClass('input-error');
    //        $('#errorZoneName').text('Zone Name is required.');
    //        isValid = false;
    //    }

    //    //if (!Zone || Zone === '0') {
    //    //    $('#search_ZonesName').addClass('input-error');
    //    //    $('#errorZone').text('Short name is required.');
    //    //    isValid = false;
    //    //}

    //    if (!isValid) return;

    //    console.log('ZoneName:', ZoneName);
    //    console.log('ShortName:', ShortName);
    //    console.log('Zone:', Zone);
    //    console.log('Department:', Department);
    //    console.log('Address:', Address);
    //    console.log('Division:', Division);
    //    console.log('Directorate:', Directorate);
    //    console.log('Licensed:', Licensed);
    //    console.log('IsActive:', IsActive);
    //    console.log('TurnaroundTime:', TurnaroundTime);
    //    console.log('SkillRequiredSome:', SkillRequiredSome);
    //    console.log('SkillRequiredAll:', SkillRequiredAll);
    //    console.log('LogIdentifiers:', LogIdentifiers);

    //    var FinalUrl = hurl + "Service/Service.aspx?" +
    //        "Process=" + encodeURIComponent(Encrypt("UPDATLOCATIONS")) +
    //        "&ZoneName=" + encodeURIComponent(Encrypt(ZoneName)) +
    //        "&ShortName=" + encodeURIComponent(Encrypt(ShortName)) +
    //        "&Zone=" + encodeURIComponent(Encrypt(Zone)) +
    //        "&Department=" + encodeURIComponent(Encrypt(Department)) +
    //        "&Address=" + encodeURIComponent(Encrypt(Address)) +
    //        "&Division=" + encodeURIComponent(Encrypt(Division)) +
    //        "&Directorate=" + encodeURIComponent(Encrypt(Directorate)) +
    //        "&Licensed=" + encodeURIComponent(Encrypt(Licensed)) +
    //        "&IsActive=" + encodeURIComponent(Encrypt(IsActive)) +
    //        "&TurnaroundTime=" + encodeURIComponent(Encrypt(TurnaroundTime)) +
    //        "&SkillRequiredSome=" + encodeURIComponent(Encrypt(SkillRequiredSome)) +
    //        "&SkillRequiredAll=" + encodeURIComponent(Encrypt(SkillRequiredAll)) +
    //        "&LogIdentifiers=" + encodeURIComponent(Encrypt(LogIdentifiers));

    //    $.ajax({
    //        type: "POST",
    //        url: FinalUrl,
    //        data: {},
    //        dataType: "json",
    //        success: function (data) {
    //            console.log('Update response:', data);

    //            if (data && data.result === "TRUE") {
    //                $('#LBLRequestResult').text(`Location "${ZoneName}" updated successfully!`);
    //                var successModal = new bootstrap.Modal(document.getElementById('modalSuccess'), { keyboard: false });
    //                successModal.show();

    //                setTimeout(function () {
    //                    successModal.hide();
    //                    location.reload();
    //                }, 2000);

    //            } else {
    //                $('#modalAlert span').text(`Failed to update location: ${data ? data.result || 'Unknown error' : 'No response'}`);
    //                var alertModal = new bootstrap.Modal(document.getElementById('modalAlert'), { keyboard: false });
    //                alertModal.show();

    //                setTimeout(function () {
    //                    alertModal.hide();
    //                }, 2000);
    //            }
    //        },

    //        error: function (xhr, status, error) {
    //            alert("Failed to save. Error: " + error);
    //        }
    //    });
    //}

    //function deleteLocation() {
    //    var ZoneName = $('#txtZoneName').val().trim();

    //    if (!ZoneName) {
    //        alert('Zone Name is required for deletion.');
    //        return;
    //    }

    //    console.log('Deleting ZoneName:', ZoneName);

    //    var FinalUrl = hurl + "Service/Service.aspx?" + "Process=" + encodeURIComponent(Encrypt("DELETE")) + "&ZoneName=" + encodeURIComponent(Encrypt(ZoneName));
    //    var FinalUrl = hurl + "SERVICE/Service.aspx?Process=UPDATELOCATION&ACTION=" + encodeURIComponent(Encrypt('DELETE')) + "&NEARBY=" + encodeURIComponent(Encrypt(ENearByZoneIDs)) + "&ID=" + encodeURIComponent(Encrypt(EZoneID));


    //    $.ajax({
    //        type: "POST",
    //        url: FinalUrl,
    //        data: {},
    //        dataType: "json",
    //        success: function (data) {
    //            console.log('Delete response:', data);

    //            if (data && data.result === 'TRUE') {
    //                $('#LBLRequestResult').html('Location Details Removed Successfully.. Zone Name: ' + ZoneName);
    //                HideModalPopUp('addLocation');
    //                ShowModalPopUp('modalSuccess');
    //                setTimeout(function () {
    //                    HideModalPopUp('modalSuccess');
    //                    LoadProcess();
    //                }, 2500);
    //            } else {
    //                alert('Failed to delete location: ' + (data ? data.result || 'Unknown error' : 'No response'));
    //            }
    //        },
    //        error: function (xhr, status, error) {
    //            console.error("Delete error:", status, error);
    //            alert('Error deleting location: ' + error);
    //        }
    //    });
    //}




</script>