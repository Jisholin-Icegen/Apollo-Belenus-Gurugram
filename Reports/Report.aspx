<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Report.aspx.cs" Inherits="Planner_Planner" EnableEventValidation="false" %>

<html lang="en">

<head>
    <title>Reports | TRACZO</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="icon" href="../favicon.png" />
    <link rel="stylesheet" type="text/css" href="../css/bootstrap.min.css" />
    <link rel="stylesheet" type="text/css" href="../css/sumoselect.min.css">
    <link rel="stylesheet" type="text/css" href="../css/style.css" />
    <link href="../css/changepwd.css" rel="stylesheet" />

    <script type="text/javascript" src="../FUSIONCHARTS/fusioncharts.js"></script>
    <script type="text/javascript" src="../FUSIONCHARTS/themes/fusioncharts.theme.fint.js"></script>
    <script src="../js/jquery-3.6.4.min.js" type="text/javascript"></script>
    <script src="../js/aes.js" type="text/javascript"></script>
    <script src="../js/Report6.js"></script>
    <script src="../js/bulk.js" type="text/javascript"></script>
    <script src="../js/ChangePassword.js" type="text/javascript"></script>
    <telerik:RadCodeBlock ID="RadCodeBlock" runat="server">

        <script type="text/javascript">
            var dataSet = [], ReportUrl = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/Reports/Service/Service.aspx?",
                EReportUrl = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/Reports/Service/ServiceFinance.aspx?",
                CryptoKey = '<%=ConfigurationManager.AppSettings["CryptoKey"].ToString() %>',
                CryptoPwd = '<%=ConfigurationManager.AppSettings["CryptoIV"].ToString() %>',
                ConProtocol = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>',
                urlPageValidation = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/MasterPage/Service/Service.aspx?",
                RenderAt = 'ChartRenderAt', InnerReport = '1', InnerOption = '1', selDeptIDs = '', PFrom = '', PTo = '', pageSize = 10, pageIndex = 0, OldCatID = 0, ServiceCode = '1', EServiceCode = '', callFrom = 'Parent';
            var ackImgPath1 = "", ackImgPath2 = "", ackImgPath3 = "", ackLoc1 = "", ackLoc2 = "", ackLoc3 = "";

            var width = ($(window).width() * 70) / 100, ChartHeight = '420';

            $(document).ready(function () {

                ServiceCode = sessionStorage.getItem('ServiceCode');
                document.getElementById("<%= HFServiceCode.ClientID %>").value = ServiceCode;
                InitChangePassword();
                LoadCategory();
                selectReport('Report7', 'Cat');
                Sfrom = document.getElementById("<%= HFFrom.ClientID %>").value;
                Sto = document.getElementById("<%= HFTo.ClientID %>").value;
                document.getElementById("txtfromdate").value = Sfrom;
                document.getElementById("txttodate").value = Sto;

                $('.services-btn-icon').click(function () {
                    ServiceCode = $(this).attr('id').replace("divService", ""); callFrom = 'Parent'
                    setRootServices(this);
                });
                if (ServiceCode == null)
                    $('.services-btn-icon').first().trigger('click');
                else {
                    ServiceCode = (ServiceCode == '0') ? "1" : ServiceCode;
                    sessionStorage.setItem('ServiceCode', ServiceCode);
                    document.getElementById("<%= HFServiceCode.ClientID %>").value = ServiceCode;
                    $('#divService' + ServiceCode).trigger('click');
                }

                $('.services-btn-icon-modal').click(function () {
                    var Process = (($("#TaskHeader").html() == 'New Task') ? "New" : "Edit");
                    var selServiceCode = $(this).attr('id').replace("divRService", "");

                    if (EServiceCode == selServiceCode) {
                        ServiceCode = selServiceCode;
                        callFrom = "innerElement";
                        setRequestChanges(selServiceCode, Process);
                        setInnerServices(this);
                    }
                });

                $('.services-btn-icon-modal').first().trigger('click');

                $('textarea').keypress(function (event) {
                    var regex = new RegExp("^[a-zA-Z0-9]+$");
                    var arrValid = ["*", ",", ".", "-", "_"];
                    var key = String.fromCharCode(!event.charCode ? event.which : event.charCode);
                    if (!regex.test(key) && (event.which !== 32) && (event.which !== 13) && (!(arrValid.indexOf(key) > -1))) {
                        event.preventDefault();
                        return false;
                    }
                });

                $('input[type=search]').keypress(function (event) {
                    var regex = new RegExp("^[a-zA-Z0-9]+$");
                    var arrValid = ["*", ",", ".", "-", "_"];
                    var key = String.fromCharCode(!event.charCode ? event.which : event.charCode);
                    if (!regex.test(key) && (event.which !== 32) && (event.which !== 13) && (!(arrValid.indexOf(key) > -1))) {
                        event.preventDefault();
                        return false;
                    }
                });

                $('#txtSearchTask, #txtSearchPatient').on('keydown', function (event) {
                    if (event.which === 13) {
                        event.preventDefault();
                        GetReport();
                        return false;
                    }
                });
                return false;

            });
            function setRequestChanges(ServiceCode, Process) {

                switch (ServiceCode) {
                    case "1":

                        $('#containerMP').css("display", "inline-block");
                        $('#containerPatient').css("display", "inline-block");
                        $('#divQuantity').css("visibility", "hidden");
                        $('#txtFromLoc').prop("readonly", false);
                        setTimeout(function () { $('#txtFromLoc').focus(); }, 500)

                        $("#suggesstionTo").hide();
                        $('#lblKPITS').html('-');
                        $('#lblKPITE').html('-');
                        $('#containerCat').css('background-color', '#6dadff'); $('#containerKPI').css('background-color', '#6dadff');
                        $('#tdKPICompletion').css('background-color', '#6dadff'); $('#tdKPIResponse').css('background-color', '#6dadff'); $('#parentcontainerMP').css('background-color', '#6dadff');
                        break;
                    case "2":
                        var bgcolor = "#6dadff";
                        $('#containerMP').css("display", "none");
                        $('#containerPatient').css("display", "none");
                        $('#divQuantity').css("visibility", "visible");

                        $("#suggesstionFrom").hide();
                        setTimeout(function () { $('#txtFromLoc').prop("readonly", true); $('#txtToLoc').focus(); }, 500)
                        $('#lblKPITS').html('-');
                        $('#lblKPITE').html('-');
                        $('#containerCat').css('background-color', bgcolor); $('#containerKPI').css('background-color', bgcolor);
                        $('#tdKPICompletion').css('background-color', bgcolor); $('#tdKPIResponse').css('background-color', bgcolor); $('#parentcontainerMP').css('background-color', bgcolor);
                        break;
                }
                if (Process == 'New')
                    LoadCategories('');

            }
            function setRootServices(ele) {
                $('.services-btn-icon').removeClass('active');
                $(ele).addClass('active');
                var rgbColor = $(ele).data('color'); sessionStorage.setItem('ServiceCode', ServiceCode);

                document.getElementById("<%= HFServiceCode.ClientID %>").value = ServiceCode;
                var rgbaColor = rgbColor.replace('rgb', 'rgba').replace(')', ', 0.1)');
                setServiceUpdates(ServiceCode);
                $(".caterEles").css("display", ((ServiceCode == "2") ? "flex" : "none"));
                $(':root').css('--active-color', rgbColor);
                $(':root').css('--active-bg-color', rgbaColor);
            }
            function setInnerServices(ele) {

                $('.services-btn-icon-modal').removeClass('active');
                $(ele).addClass('active');
                var rgbColor = $(ele).data('color');

                var rgbaColor = rgbColor.replace('rgb', 'rgba').replace(')', ', 0.1)');

                $(':root').css('--active-color-modal', rgbColor);
                $(':root').css('--active-bg-color-modal', rgbaColor);
            }

            function setServiceUpdates(ServiceCode) {
                var isBreakfast = (ServiceCode == "2");
                var href = isBreakfast ? '../Planner/SheduledBreakfast.aspx' : '../Planner/Planner.aspx';
                var label = isBreakfast ? 'Shed. Breakfast' : 'Planner';
                $("#pageLinkPlanner").html('<a href="' + href + '"><span class="left-nav-icon"><img src="../images/spiral-calendar.png" alt="Planner"></span><span class="left-nav-text">' + label + '</span></a>');
                if (callFrom == "Parent")
                    GetReport();
            }

            function GetReport(sender, args) {
                var locationIds = $('#search_NurseLocation').val() || [];
                var departmentIds = $('#search_Department').val() || [];

                var locationIdParam = ""; var departmentIdParam = "";
                if (locationIds.length > 0) {
                    locationIds = locationIds.filter(function (id) {
                        return id !== "All" && id !== "0";
                    });
                    if (locationIds.length > 0) {
                        locationIdParam = locationIds.join(',');
                    }
                }
                if (departmentIds.length > 0) {
                    departmentIds = departmentIds.filter(function (id) {
                        return id !== "All" && id !== "0";
                    });
                    if (departmentIds.length > 0) {
                        departmentIdParam = departmentIds.join(',');
                    }
                }
                var from = convertDate(document.getElementById("txtfromdate").value + "T00:00");
                var to = convertDate(document.getElementById("txttodate").value + "T23:59");
                var FromDate = new Date(from), ToDate = new Date(to);

                if (document.getElementById("txtfromdate").value.length == 0) {
                    document.getElementById("txtfromdate").focus();
                    return;
                }
                if (document.getElementById("txttodate").value.length == 0) {
                    document.getElementById("txttodate").focus();
                    return;
                }
                if (FromDate > ToDate) {
                    document.getElementById("txttodate").focus();
                    return;
                }
                width = ($(window).width() * 70) / 100, ChartHeight = '420';
                ChartType = $('#ChartType').val();
                Sfrom = document.getElementById("txtfromdate");
                Sto = document.getElementById("txttodate");
                $('#pillDatewise').toggle(InnerReport == 'Report7');
                $('#pillPorter').toggle(InnerReport == 'Report0');
                $('#divselRequestStatus').toggle(InnerReport == 'Report7');
                $('#trDatewiseFilters').css("display", "none");
                if (InnerReport == 'Report1')
                    SValidate(false, Sfrom, Sto);
                else if (InnerReport == 'Report2')
                    CValidate(false, Sfrom, Sto);
                else if (InnerReport == 'Report3') {
                    TValidate(false, Sfrom, Sto);
                    return false;
                }
                else if (InnerReport == 'Report4') {
                    width = ($(window).width() * 50) / 100, ChartHeight = '390';
                    PValidate(false, Sfrom, Sto);
                    return false;
                }
                else if (InnerReport == 'Report5') {
                    var fileName = ((InnerOption == "OROption1") ? "General_Response_Overruns" : "General_Duration_Overruns");
                    CSValidate(false, Sfrom, Sto, fileName);
                    return false;
                } else if (InnerReport == 'Report6') {
                    var fileName = "General_Resource_Usage";
                    ResouceUsage(false, Sfrom, Sto, fileName);
                    return false;
                } else if (InnerReport == 'Report7') {
                    $('#trDatewiseFilters').css("display", "flex");
                    LoadPresetRemarks();
                    Datewise(false, Sfrom, Sto);
                    return false;
                }
                else if (InnerReport == "Report8") {
                    var chartTypeElement = $('#ChartType');
                    if (chartTypeElement.length === 0 || !chartTypeElement.val()) {
                        if (InnerOption == "EOption1") {
                            $('#ChartType').val('line');
                        } else if (InnerOption == "EOption2" || InnerOption == "EOption3") {
                            $('#ChartType').val('column2d');
                        }
                    }
                    EscalationReport(false, document.getElementById("txtfromdate"), document.getElementById("txttodate"));
                }
                else if (InnerReport == 'Report0') {
                    $('#trDatewiseFilters').css("display", "none");
                    LoadPresetRemarks();
                    Datewises(false, Sfrom, Sto);
                    return false;
                }
                return false;
            }

            function BindGrid() {
                $('.loaderElement').css("display", "inline-block");
                PFrom = document.getElementById("txtfromdate").value + "T00:00";
                PTo = document.getElementById("txttodate").value + "T23:59";
                grid = $find('<%= GridPorter.ClientID %>');
                BindGridPorter();
            }

            function BindDateGrid() {
                $('.loaderElement').css("display", "inline-block");
                PFrom = document.getElementById("txtfromdate").value + "T00:00";
                PTo = document.getElementById("txttodate").value + "T23:59";
                grid = $find('<%= GridReport.ClientID %>');
                BindGridDateWise();
            }

            function BindDateGrids() {
                $('.loaderElement').css("display", "inline-block");
                PFrom = document.getElementById("txtfromdate").value + "T00:00";
                PTo = document.getElementById("txttodate").value + "T23:59";
                grid = $find('<%= GridReports.ClientID %>');
                BindGridDateWises();
            }

            function FinaceReport() {
                var Sfrom = document.getElementById("txtfromdate"),
                    Sto = document.getElementById("txttodate");
                ExportFinancialReport(Sfrom, Sto);
            }

            function DetailReport() {
                var Sfrom = document.getElementById("txtfromdate"),
                    Sto = document.getElementById("txttodate");
                ExportDetailReport(Sfrom, Sto);
            }

            function DatValidate() {
                var DStatus = $('#selRequestStatus').val();
                Sfrom = document.getElementById("txtfromdate");
                Sto = document.getElementById("txttodate");
                document.getElementById("<%= HFFrom.ClientID %>").value = Sfrom.value;
                document.getElementById("<%= HFTo.ClientID %>").value = Sto.value;
                document.getElementById("<%= RStatus.ClientID %>").value = DStatus;

                var userId = sessionStorage.getItem('ID') || 0;
                var locationIds = getSumoSelectValues('#search_NurseLocation');
                var departmentIds = getSumoSelectValues('#search_Department');

                if (locationIds.includes('All') || locationIds.length === 0) {
                    locationIds = '';
                } else {
                    locationIds = locationIds.filter(function (id) {
                        return id !== "0";
                    });
                    locationIds = locationIds.join(',');
                }

                if (departmentIds.includes('All') || departmentIds.length === 0) {
                    departmentIds = '';
                } else {
                    departmentIds = departmentIds.filter(function (id) {
                        return id !== "0";
                    });
                    departmentIds = departmentIds.join(',');
                }

                document.getElementById("<%= hdnLocationIds.ClientID %>").value = locationIds;
                document.getElementById("<%= hdnDepartmentIds.ClientID %>").value = departmentIds;
                document.getElementById("<%= hdnUserId.ClientID %>").value = userId;

                var returnValue = DatewiseValidate();
                if (returnValue) {
                    document.getElementById("<%= HFDWExportHeader.ClientID %>").value = BuildHeader();
                    document.getElementById("<%= HFDWSearchQuery.ClientID %>").value = DWQueryBuilder();
                    ShowModalPopUp("modalAlert");
                    setTimeout('HideModalPopUp("modalAlert");', 3000);
                }
                return returnValue;
            }

            window.addEventListener('DOMContentLoaded', () => {

                document.querySelectorAll('.services-btn-icon').forEach((btn) => {
                    btn.addEventListener('click', function () {
                        document.querySelectorAll('.services-btn-icon.active')
                            .forEach((activeBtn) => activeBtn.classList.remove('active'));

                        this.classList.add('active');

                        ServiceCode = this.id.replace("divService", "");
                        sessionStorage.setItem('ServiceCode', ServiceCode);
                    });
                });

                const defaultBtn = document.getElementById('divService1');
                if (defaultBtn) {
                    defaultBtn.click();
                }
            });
        </script>
    </telerik:RadCodeBlock>
    <style type="text/css">
        .valignmid {
            vertical-align: middle;
        }

        div.polaroid {
            width: 90%;
            background-color: white;
            box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2), 0 6px 20px 0 rgba(0, 0, 0, 0.19);
            margin-bottom: 25px;
        }

        div.container {
            text-align: center;
            padding: 10px 20px;
        }

        .form-control {
            background-color: white;
        }

        .btnOk {
            color: white !important;
            background-color: #2870ff !important;
        }

        .btnCancel {
            color: black !important;
            background-color: #f5f5f5 !important;
        }

        .TatExceed {
            background-color: #fce4ec !important;
        }

        .msgContainer {
            border-bottom: 2px dotted gray;
            background-color: #f1f1f1;
            border-radius: 5px 0px;
            padding: 10px;
            margin: 10px 0;
            font-family: monospace;
        }

            .msgContainer::after {
                content: "";
                clear: both;
                display: table;
            }

        .mitigation-right {
            float: right;
            font-size: 11px;
            margin-right: 10px;
            font-weight: 600;
            color: white;
            background-color: #0a57c7;
            padding: 5px;
            text-decoration: underline;
        }

        .time-right {
            float: right;
            color: gray;
            font-size: 12px;
            margin-right: 10px;
        }

        .msgUser {
            font-size: 15pt;
            font-weight: bold;
        }

        .RadGrid_Metro .rgMasterTable .rgSelectedCell, .RadGrid_Metro .rgSelectedRow {
            color: #fff !important;
            background: #9E9E9E !important;
        }

        .legend-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin: 20px 0;
            flex-wrap: wrap;
        }

        .legend-item {
            display: flex;
            align-items: center;
            margin: 0 10px;
        }

        .legend-color {
            width: 20px;
            height: 20px;
            margin-right: 8px;
            border-radius: 3px;
        }

        .legend-label {
            font-size: 14px;
            color: #333;
        }

        .color-not-escalated {
            background-color: #4CAF50;
        }

        .color-esc1 {
            background-color: #FF9800;
        }

        .color-esc2 {
            background-color: #F44336;
        }

        .color-esc3 {
            background-color: #9C27B0;
        }

        .color-service-level {
            background-color: #2196F3;
            border: 1px solid #1565C0;
        }

        .chart-container {
            min-height: 400px;
            width: 100%;
            position: relative;
        }

        .fusioncharts-container,
        .fusioncharts-container svg {
            display: block !important;
            margin: 0 !important;
        }
    </style>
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
            --orange: #E8A55D;
            --font: 'Plus Jakarta Sans','Inter','Segoe UI',Arial,sans-serif
        }

        body {
            background: var(--page);
            font-family: var(--font);
            color: var(--ink);
        }

        #mainRightPanel, #mainRightPanel button, #mainRightPanel input, #mainRightPanel select, #mainRightPanel textarea, .modal-content, .modal-content .form-control {
            font-family: var(--font) !important;
            -webkit-font-smoothing: antialiased
        }

        .navigation-tabs-wrapper, .section-head-right {
            display: none !important;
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

            .screen-left-panel .add-task-link {
                display: none !important;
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

            #leftNavigationPanel .home-child-link.is-active {
                background: rgba(255,255,255,.18) !important;
                color: #fff !important;
                font-weight: 700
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
            padding: 6px 16px;
            min-height: 54px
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
            font-size: 13px;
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
            padding: 6px 16px
        }

        .app-content {
            padding: 8px 12px 10px;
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

        #mainRightPanel .section-head, #mainRightPanel .Report-master {
            margin: 0;
            padding: 0;
            background: transparent;
            border: 0;
            box-shadow: none;
            display: block;
        }

        #mainRightPanel .table-wrap {
            padding: 0;
            background: transparent;
            box-shadow: none;
            border: 0;
        }

        #rptTypeTabs, #rptTypeTabs tbody {
            display: block;
            width: 100%;
        }

            #rptTypeTabs tr {
                display: flex;
                flex-wrap: nowrap;
                gap: 6px;
                padding: 6px;
                margin-bottom: 8px;
                background: #fff;
                border: 1px solid var(--line);
                border-radius: 14px;
                box-shadow: 0 1px 3px rgba(16,42,54,.06);
                overflow-x: auto;
                scrollbar-width: thin;
            }

        .InnerReqIcon {
            display: flex;
            align-items: center;
            justify-content: center;
            flex: 1 0 120px;
            height: 38px !important;
            min-height: 0 !important;
            padding: 0 8px !important;
            background: #fff;
            color: var(--muted);
            border: 1px solid var(--line);
            border-radius: 12px;
            cursor: pointer;
            text-align: center;
            transition: background .15s ease, border-color .15s ease, box-shadow .15s ease;
        }

            .InnerReqIcon:hover {
                background: #F3FAFC;
                border-color: var(--teal);
            }

            .InnerReqIcon.SelectReqIcon, .InnerReqIcon.SelectReqIcon:hover {
                background: var(--navy);
                border-color: var(--navy);
                color: #fff;
                box-shadow: 0 8px 18px rgba(4,71,91,.28);
            }

        .InnerReqText {
            margin: 0 !important;
            line-height: 1.2;
            font-size: 11.5px;
            font-weight: 700;
            color: inherit;
            text-transform: uppercase;
        }

        .rpt-filter-card {
            display: flex;
            flex-wrap: wrap;
            align-items: flex-end;
            gap: 8px 12px;
            margin: 0 0 8px;
            padding: 0 2px;
        }

        .rpt-field {
            display: flex;
            flex-direction: column;
            gap: 4px;
            min-width: 0;
        }

        .rpt-label {
            margin: 0;
            color: var(--ink);
            font-size: 13px;
            font-weight: 500;
            line-height: 16px;
        }

        .rpt-date-line {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 6px 18px;
            min-height: 34px;
        }

        .rpt-date-pair {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .rpt-to {
            margin: 0;
            color: var(--muted);
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
        }

        .rpt-date {
            height: 34px;
            width: 146px;
            padding: 0 8px;
            border: 1px solid #C9D6DE;
            border-radius: 8px;
            background: #fff;
            color: var(--ink);
            font-size: 13px;
            font-weight: 500;
            outline: none;
        }

            .rpt-date:focus {
                border-color: var(--teal);
                box-shadow: 0 0 0 2px rgba(0,122,154,.15);
            }

        .rpt-quick {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 6px 16px;
        }

        .rpt-quick-item {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
        }

        .MultiPorter {
            display: block;
            width: 18px;
            height: 18px;
            margin: 0;
            cursor: pointer;
        }

        .rpt-check {
            margin: 0;
            font-size: 13px;
            font-weight: 500;
            color: var(--ink);
            line-height: 1.2;
            cursor: pointer;
            white-space: nowrap;
        }

        .rpt-break {
            flex: 0 0 100%;
            height: 0;
        }

        .rpt-push {
            margin-left: auto;
        }

        #roleWiseLoc, #roleWiseDept {
            flex: 0 0 220px;
            width: 220px;
            max-width: 100%;
        }

        #divselRequestStatus {
            flex: 0 0 150px;
            width: 150px;
            max-width: 100%;
        }

        .rpt-datewise {
            flex: 1 1 480px;
            gap: 12px;
            min-width: 0;
            align-items: flex-end;
        }

        #trDatewiseFilters[style*="table-row"] {
            display: flex !important;
        }

        .rpt-card {
            flex: 1 1 220px;
            min-width: 0;
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .rpt-card-row {
            display: flex;
            align-items: stretch;
            gap: 8px;
        }

        .rpt-card-select {
            flex: 0 0 185px;
            width: 185px;
            min-width: 0;
        }

        .rpt-searchbox {
            flex: 1 1 auto;
            display: flex;
            align-items: stretch;
            min-width: 0;
        }

            .rpt-searchbox input[type="search"] {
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

            .rpt-searchbox .search-submit {
                flex: 0 0 40px;
                width: 40px;
                height: 34px;
                padding: 0;
                border: 0;
                border-radius: 0 8px 8px 0;
                cursor: pointer;
                font-size: 0;
                background: var(--navy) url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='2.2' stroke-linecap='round'%3E%3Ccircle cx='11' cy='11' r='8'/%3E%3Cpath d='M21 21l-4.35-4.35'/%3E%3C/svg%3E") center / 15px no-repeat;
            }

        .rpt-hidden-fields {
            display: none;
        }

        @media (max-width: 900px) {
            #roleWiseLoc, #roleWiseDept, #divselRequestStatus {
                flex: 1 1 100%;
                width: 100%;
            }

            .rpt-card {
                flex: 1 1 100%;
            }

            .rpt-push {
                margin-left: 0;
            }
        }


        #divChartType {
            min-width: 130px;
        }

        .rpt-count {
            display: inline-flex;
            align-items: center;
            height: 32px;
            padding: 0 18px;
            border-radius: 20px;
            background: #E3F1F5;
            color: var(--navy);
            font-size: 13px;
            font-weight: 700;
            white-space: nowrap;
        }

            .rpt-count b {
                margin-left: 4px;
                font-weight: 700;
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

            .rpt-btn svg {
                width: 16px;
                height: 16px;
                fill: none;
                stroke: currentColor;
                stroke-width: 2;
                stroke-linecap: round;
                stroke-linejoin: round;
                flex-shrink: 0;
            }

        .rpt-btn-primary, .rpt-btn-primary:hover {
            background: var(--navy);
            color: #fff;
        }

            .rpt-btn-primary:hover {
                background: #035670;
            }

        .caterEles {
            display: none;
        }

        .rpt-charge {
            align-items: center;
            gap: 10px;
            margin: 0 0 8px;
        }

            .rpt-charge select {
                min-width: 260px;
            }

        .SumoSelect {
            min-width: 0 !important;
            width: 100% !important;
            max-width: 100% !important;
            text-align: left;
        }

            .SumoSelect > .CaptionCont {
                display: flex;
                align-items: center;
                height: 34px !important;
                padding: 0 30px 0 12px !important;
                border: 1px solid #C9D6DE !important;
                border-radius: 8px !important;
                background-color: #fff !important;
                color: var(--ink);
                font-size: 13px;
                font-weight: 500;
                overflow: hidden !important;
                box-sizing: border-box !important;
            }

            .SumoSelect.open > .CaptionCont, .SumoSelect:focus > .CaptionCont {
                border-color: var(--teal) !important;
                box-shadow: 0 0 0 2px rgba(0,122,154,.15);
            }

            .SumoSelect > .optWrapper {
                z-index: 2000;
                text-align: left;
                border-radius: 10px;
                box-shadow: 0 12px 28px rgba(4,40,55,.16);
            }

                .SumoSelect > .optWrapper > .options li label {
                    font-size: 14px !important;
                }

                .SumoSelect .select-all > span,
                .SumoSelect > .optWrapper.multiple > .options li.opt span {
                    position: absolute;
                    display: none !important;
                    width: 30px;
                    top: 0;
                    bottom: 0;
                    margin-left: -35px;
                }

        #roleWiseLoc .SumoSelect > .CaptionCont,
        #roleWiseDept .SumoSelect > .CaptionCont,
        #divselRequestStatus .SumoSelect > .CaptionCont {
            border: 1.5px solid var(--orange) !important;
        }

        .rpt-category-cell {
            padding: 0 8px;
            vertical-align: middle;
        }

        .rpt-category td {
            padding: 0 4px;
            font-family: var(--font);
            font-size: 11.5px;
            font-weight: 700;
            color: var(--muted);
        }

        #mainRightPanel #DrpCategory {
            width: 200px;
            height: 34px;
            padding: 0 10px;
            border: 1px solid #C9D6DE;
            border-radius: 8px;
            background: #fff;
            color: var(--ink);
            font-size: 12.5px;
            font-weight: 600;
        }

        .rpt-options-wrap {
            text-align: center;
        }

        .rpt-options {
            margin: 0 auto 6px;
            max-width: 100%;
            border-collapse: separate;
            border-spacing: 4px;
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 10px;
        }

            .rpt-options td.ChartOption {
                height: 30px !important;
                max-height: 30px !important;
                min-width: 92px;
                padding: 2px 10px !important;
                line-height: 1.05 !important;
                vertical-align: middle !important;
                text-align: center;
                background: #fff;
                color: var(--muted);
                border: 1px solid var(--line);
                border-radius: 8px;
                font-size: 10.5px;
                font-weight: 700;
                cursor: pointer;
                white-space: nowrap;
            }

                .rpt-options td.ChartOption span {
                    display: inline-block;
                    line-height: 1.05 !important;
                }

                .rpt-options td.ChartOption br {
                    display: none;
                }

            .rpt-options td.ChartOptionSelected,
            .rpt-options td.ChartOptionSelected:hover {
                background: var(--navy);
                border-color: var(--navy);
                color: #fff;
            }

        .ChartOption, .ChartOption span {
            font-family: var(--font) !important;
        }

        .ChartOption {
            height: 32px !important;
            min-width: 96px;
            padding: 2px 10px !important;
            line-height: 1.15;
            vertical-align: middle;
            text-align: center;
            background: #fff;
            color: var(--muted);
            border: 1px solid var(--line);
            border-radius: 9px;
            font-size: 11px;
            font-weight: 700;
            cursor: pointer;
        }

            .ChartOption br {
                display: none;
            }

            .ChartOption:hover {
                background: #F3FAFC;
                border-color: var(--teal);
            }

        .ChartOptionSelected, .ChartOptionSelected:hover {
            background: var(--navy);
            border-color: var(--navy);
            color: #fff;
        }

        #ChartDept {
            padding: 0 0 8px;
        }

            #ChartDept[style*="table-row"], #tdDatewise[style*="table-row"], #tdDatewises[style*="table-row"] {
                display: block !important;
            }

        #tdGridPorter[style*="table-cell"] {
            display: block !important;
        }

        .rpt-chart-row {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            width: 100%;
            max-width: 100%;
        }

        .rpt-chart-cell {
            flex: 1 1 0;
            min-width: 0;
            max-width: 100%;
            text-align: center;
            overflow: hidden;
        }

        #DivPorter {
            margin-top: 0 !important;
            min-width: 440px;
            display: inline-block;
        }

        #tdGridPorter .RadGrid {
            max-width: 440px !important;
        }

        #ChartRenderAt, #EscalationChart {
            background-color: white;
            border: 1px solid var(--line);
            border-radius: 14px;
            max-width: 100%;
            overflow-x: auto;
        }

        #ChartRenderAt {
            padding: 8px;
        }

        #EscalationChart {
            width: 100% !important;
            min-height: 500px;
            padding: 8px;
        }

            #ChartRenderAt:empty, #EscalationChart:empty {
                height: 0 !important;
                min-height: 0 !important;
                padding: 0;
                border: 0;
            }

        .dataTable th {
            background: var(--navy);
            color: #fff;
            padding: 10px;
        }

        .vm-text {
            display: -webkit-box;
            -webkit-box-orient: vertical;
            -webkit-line-clamp: 2;
            overflow: hidden;
            overflow-wrap: anywhere;
            line-height: 1.35;
        }

            .vm-text.is-open {
                display: block;
                -webkit-line-clamp: unset;
            }

        .vm-toggle {
            display: inline-block;
            margin-top: 2px;
            color: var(--teal);
            font-size: 11px;
            font-weight: 700;
            text-decoration: underline;
            cursor: pointer;
        }

        .rpt-grid-wrap {
            width: 100%;
            min-width: 0;
        }

        #mainRightPanel .RadGrid {
            width: 100% !important;
            max-width: 100%;
            text-align: left;
            border: 1px solid var(--line) !important;
            border-radius: 14px;
            overflow: hidden;
            background: #fff;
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
                    padding: 8px 6px !important;
                    vertical-align: middle !important;
                }

            #mainRightPanel .RadGrid .rgRow td, #mainRightPanel .RadGrid .rgAltRow td {
                padding: 6px 8px !important;
                border-style: none none solid !important;
                border-width: 0 0 1px !important;
                border-color: var(--line) !important;
                font-family: var(--font) !important;
                font-size: 12.5px !important;
                vertical-align: middle !important;
                overflow: hidden;
                overflow-wrap: anywhere;
            }

            #mainRightPanel .RadGrid .rgRow td {
                background: #fff;
            }

            #mainRightPanel .RadGrid .rgAltRow td {
                background: #F8FAFB;
            }

            #mainRightPanel .RadGrid .rgHoveredRow td {
                background: #EEF6F9;
            }

            #mainRightPanel .RadGrid .rgSelectedRow td {
                background: #E3F1F5 !important;
                color: var(--ink) !important;
            }

            #mainRightPanel .RadGrid .TatExceed td, #mainRightPanel .RadGrid tr.TatExceed > td {
                background-color: #fce4ec;
            }

            #mainRightPanel .RadGrid .rgPager td {
                padding: 4px 10px;
                background: #fff;
                border: 0;
                border-bottom: 1px solid var(--line);
                color: var(--muted);
                font-size: 12.5px;
                font-weight: 600;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <telerik:RadScriptManager ID="scriptMangager" runat="server"></telerik:RadScriptManager>
        <asp:HiddenField ID="HFCancelReqID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFERID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFERNO" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFStatusID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFDWExportHeader" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFDWSearchQuery" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="hdnLocationIds" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="hdnDepartmentIds" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="hdnUserId" runat="server" ClientIDMode="Static" />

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
                                        <li class="left-nav-item is-active"><a class="left-nav-row" href="../Reports/Report.aspx"><span class="left-nav-icon">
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
                                    <div class="crumb">Dashboards / <b>Reports</b></div>
                                    <h1 id="dashboardMainTitle">
                                        <span>Reports</span>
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
                                    <div class="user-dept" style="display: none;"><span id="spnUserTypeLabel"></span><span id="spndepNurslocdept"></span></div>
                                </div>
                            </div>
                        </div>

                        <div class="app-content">
                            <div class="navigation-tabs-wrapper" style="margin-bottom: 1em; visibility: hidden;">
                                <div class="services-button">
                                    <label>Services</label>
                                </div>
                                <div class="services-tabs-wrapper">
                                    <div class="services-btn-icon" data-color="rgb(255, 116, 0)" id="divService1">
                                        <img src="../images/porter-icon.svg">
                                        <span>Porter</span>
                                    </div>
                                    <div class="services-btn-icon active" data-color="rgb(12, 188, 139)" id="divService3">
                                        <img src="../images/cater-icon.png">
                                        <span>Receipt and Distribution</span>
                                    </div>
                                    <div class="services-btn-icon" data-color="rgb(12, 188, 139)" id="divService2" style="visibility: hidden;">
                                        <img src="../images/cater-icon.svg">
                                        <span>Cater</span>
                                    </div>
                                    <div class="services-btn-icon" data-color="rgb(255, 87, 51)" id="divService4" style="visibility: hidden;">
                                        <img src="../images/pest-icon.svg">
                                        <span>Feedback</span>
                                    </div>
                                    <div class="services-btn-icon" data-color="rgb(255, 87, 51)" id="divService5" style="visibility: hidden;">
                                        <img src="../images/security-icon.svg">
                                        <span>Security</span>
                                    </div>
                                </div>
                                <div class="action-btn-wrapper"></div>
                            </div>

                            <div class="section-head">
                                <div class="section-head-left">
                                    <table id="rptTypeTabs">
                                        <tr>
                                            <td class="InnerReqIcon" valign="middle" align="center" id="Report7" onclick="selectReport('Report7','Cat'); return false;">
                                                <p class="InnerReqText">DATE-WISE</p>
                                            </td>
                                            <td class="InnerReqIcon" valign="middle" align="center" id="Report0" onclick="selectReport('Report0','Cat'); return false;">
                                                <p class="InnerReqText">Porter-Trac</p>
                                            </td>
                                            <td align="center" valign="middle" class="InnerReqIcon SelectReqIcon" id="Report1" onclick="selectReport('Report1','Cat'); return false;">
                                                <p class="InnerReqText">STATUS-WISE</p>
                                            </td>
                                            <td style="display: none" class="InnerReqIcon" valign="middle" align="center" id="Report2" onclick="selectReport('Report2','Cat'); return false;">
                                                <p class="InnerReqText">CATEGORY-WISE</p>
                                            </td>
                                            <td class="InnerReqIcon" valign="middle" align="center" id="Report3" onclick="selectReport('Report3','Cat'); return false;">
                                                <p class="InnerReqText">TIME-WISE</p>
                                            </td>
                                            <td class="InnerReqIcon" valign="middle" align="center" id="Report4" onclick="selectReport('Report4','Cat'); return false;">
                                                <p class="InnerReqText">PORTER-WISE</p>
                                            </td>
                                            <td class="InnerReqIcon" valign="middle" align="center" id="Report5" onclick="selectReport('Report5','Cat'); return false;">
                                                <p class="InnerReqText">OVERRUNS</p>
                                            </td>
                                            <td class="InnerReqIcon" valign="middle" align="center" id="Report6" onclick="selectReport('Report6','Cat'); return false;">
                                                <p class="InnerReqText">RESOURCE USAGE</p>
                                            </td>
                                            <td class="InnerReqIcon" valign="middle" align="center" id="Report8" onclick="selectReport('Report8','Cat'); return false;">
                                                <p class="InnerReqText">ESCALATION REPORTS</p>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <div class="section-head-right d-flex align-items-center" style="visibility: hidden">
                                    <div class="search-wrap shadow w-100">
                                        <div class="search-box">
                                            <form>
                                                <input type="search" maxlength="30" autocomplete="off webauthn" class="form-control">
                                                <input type="submit" value="" class="search-submit">
                                            </form>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="Report-master">
                                <div class="table-wrap">
                                    <div id="tblReports">
                                        <asp:HiddenField ID="HFFrom" ClientIDMode="Static" runat="server" />
                                        <asp:HiddenField ID="HFTo" ClientIDMode="Static" runat="server" />
                                        <asp:HiddenField ID="RStatus" ClientIDMode="Static" runat="server" />
                                        <asp:HiddenField ID="HFServiceCode" ClientIDMode="Static" runat="server" />

                                        <div class="rpt-filter-card">

                                            <div class="rpt-field rpt-date-field">
                                                <label class="rpt-label" for="txtfromdate">Date Range</label>
                                                <div class="rpt-date-line">
                                                    <div class="rpt-date-pair" id="DateFilter">
                                                        <input type="date" id="txtfromdate" class="rpt-date" required />
                                                        <label class="rpt-to" for="txttodate">to</label>
                                                        <input type="date" id="txttodate" class="rpt-date" required />
                                                    </div>
                                                    <div class="rpt-quick" id="divDWDateFilter">
                                                        <div class="rpt-quick-item" onclick="setRCheckbyIDDW('chkThisMonth','chkLastMonth','chkThisYear');GetReport(); return false;">
                                                            <img src="../images/CNoCheck.png" id="chkThisMonth" class="MultiPorter" alt="This Month">
                                                            <label class="rpt-check">This Month</label>
                                                        </div>
                                                        <div class="rpt-quick-item" onclick="setRCheckbyIDDW('chkLastMonth','chkThisMonth','chkThisYear');GetReport(); return false;">
                                                            <img src="../images/CNoCheck.png" id="chkLastMonth" class="MultiPorter" alt="Last Month">
                                                            <label class="rpt-check">Last Month</label>
                                                        </div>
                                                        <div class="rpt-quick-item" onclick="setRCheckbyIDDW('chkThisYear','chkThisMonth','chkLastMonth');GetReport(); return false;">
                                                            <img src="../images/CNoCheck.png" id="chkThisYear" class="MultiPorter" alt="This Year">
                                                            <label class="rpt-check">This Year</label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <span class="rpt-count" id="pillDatewise" style="display: none">Total Count : <b id="spanRequestCounts">0</b></span>
                                            <span class="rpt-count" id="pillPorter" style="display: none">Total Count : <b id="spanRequestCount">0</b></span>

                                            <div id="divChartType" class="rpt-push">
                                                <select id="ChartType" name="selectFloor" class="form-control search_test" onchange="GetReport();return false;">
                                                    <option value="bar2d">bar</option>
                                                    <option value="line">line</option>
                                                    <option value="doughnut3d">doughnut</option>
                                                    <option value="pie3d">pie</option>
                                                </select>
                                            </div>
                                            <asp:ImageButton ID="BBtnSearch" runat="server" ImageUrl="~/Reports/Images/search.PNG" OnClientClick="GetReport(); return false;" Style="display: none" />
                                            <a href="#" id="btnSearchRpt" class="rpt-btn rpt-btn-primary" onclick="GetReport(); return false;">
                                                <svg viewBox="0 0 24 24">
                                                    <circle cx="11" cy="11" r="8" />
                                                    <path d="M21 21l-4.35-4.35" />
                                                </svg>
                                                <span>Search</span>
                                            </a>
                                            <div id="tdRefresh" style="display: none">
                                                <a href="#" class="rpt-btn" onclick="RefreshDW(); return false;">
                                                    <svg viewBox="0 0 24 24">
                                                        <path d="M21 12a9 9 0 1 1-3-6.7" />
                                                        <path d="M21 3v6h-6" />
                                                    </svg>
                                                    <span>Refresh</span>
                                                </a>
                                            </div>
                                            <div id="tdExport" style="display: none">
                                                <asp:LinkButton ID="ExportDatewise" runat="server" CssClass="rpt-btn" OnClientClick="return DatValidate();" OnClick="Export_Datewise">
                                                    <svg viewBox="0 0 24 24"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4" /><path d="M7 10l5 5 5-5" /><path d="M12 15V3" /></svg>
                                                    <span>Export</span>
                                                </asp:LinkButton>
                                            </div>
                                            <div id="tdExports" style="display: none">
                                                <asp:LinkButton ID="LinkButton12" runat="server" CssClass="rpt-btn" OnClientClick="return DatValidate();" OnClick="ExportTrack_Datewise">
                                                    <svg viewBox="0 0 24 24"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4" /><path d="M7 10l5 5 5-5" /><path d="M12 15V3" /></svg>
                                                    <span>Export</span>
                                                </asp:LinkButton>
                                            </div>
                                            <div class="caterEles">
                                                <div id="Div1" onclick="FinaceReport();return false;" class="rpt-btn">
                                                    <svg viewBox="0 0 24 24">
                                                        <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4" />
                                                        <path d="M7 10l5 5 5-5" />
                                                        <path d="M12 15V3" />
                                                    </svg>
                                                    <span>Finance Report</span>
                                                </div>
                                            </div>
                                            <div class="caterEles">
                                                <div id="Div2" onclick="DetailReport();return false;" class="rpt-btn">
                                                    <svg viewBox="0 0 24 24">
                                                        <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4" />
                                                        <path d="M7 10l5 5 5-5" />
                                                        <path d="M12 15V3" />
                                                    </svg>
                                                    <span>Detailed Report</span>
                                                </div>
                                            </div>

                                            <div class="rpt-break"></div>

                                            <div class="rpt-field" id="roleWiseLoc">
                                                <label for="search_NurseLocation" class="rpt-label">Location</label>
                                                <select name="search_NurseLocation" id="search_NurseLocation" multiple="multiple" class="form-control">
                                                    <option value="0">--Select--</option>
                                                </select>
                                            </div>

                                            <div class="rpt-field" id="roleWiseDept">
                                                <label for="search_Department" class="rpt-label">Department</label>
                                                <select name="search_Department" id="search_Department" multiple="multiple" class="form-control">
                                                    <option value="0">--Select--</option>
                                                </select>
                                            </div>

                                            <div class="rpt-datewise" id="trDatewiseFilters" style="display: none;">
                                                <div class="rpt-card">
                                                    <label class="rpt-label" for="search_TaskFields">Task Filters</label>
                                                    <div class="rpt-card-row">
                                                        <div class="rpt-card-select">
                                                            <select name="selectFloor" id="search_TaskFields" tabindex="1" class="form-control search_test" onchange="OnchangeFilter('search_TaskFields','txtSearchTask');return false;">
                                                                <option value="R.REQUESTID" selected>REQ #</option>
                                                                <option value="REQUESTORNAME">Requested By</option>
                                                                <option value="CATEGORYNAME_LONG#CategoryName">Task Type</option>
                                                                <option value="[FROM]">From Location</option>
                                                                <option value="[TO]">To Location</option>
                                                                <option value="ZONE_FROM">Zone Name</option>
                                                                <option value="CONTACTNO">Contact No</option>
                                                                <option value="PORTERNAME">Porter Name</option>
                                                            </select>
                                                        </div>
                                                        <div class="rpt-searchbox">
                                                            <input type="search" maxlength="30" autocomplete="off webauthn" id="txtSearchTask" placeholder="Enter Here">
                                                            <input type="button" value="" class="search-submit" aria-label="Search" onclick="GetReport(); return false;">
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="rpt-card">
                                                    <label class="rpt-label" for="search_PatientRemarks">Patient/Notes Filters</label>
                                                    <div class="rpt-card-row">
                                                        <div class="rpt-card-select">
                                                            <select name="selectFloor" id="search_PatientRemarks" class="form-control search_test" onchange="OnchangeFilter('search_PatientRemarks','txtSearchPatient');return false;">
                                                                <option value="PATIENTNAME" selected>Name</option>
                                                                <option value="COMPLETEDREMARKS">Task Notes</option>
                                                                <option value="PORTERREMARKS">Porter Remarks</option>
                                                                <option value="REMARKS">Cancel Remarks</option>
                                                                <option value="REQUESTDESKREMARKS">Request Desk Remarks</option>
                                                            </select>
                                                        </div>
                                                        <div class="rpt-searchbox">
                                                            <input type="search" maxlength="30" autocomplete="off webauthn" id="txtSearchPatient" placeholder="Enter Here">
                                                            <input type="button" value="" class="search-submit" aria-label="Search" onclick="GetReport(); return false;">
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="rpt-hidden-fields">
                                                    <img src="../images/CNoCheck.png" onclick="setRCheckbyID('chkADF','chkADP');GetReport(); return false;" id="chkADF" class="MultiPorter" alt="">
                                                    <img src="../images/CNoCheck.png" onclick="setRCheckbyID('chkRDF','chkRDP');GetReport(); return false;" id="chkRDF" class="MultiPorter" alt="">
                                                    <img src="../images/CNoCheck.png" onclick="setRCheckbyID('chkCDF','chkCDP');GetReport(); return false;" id="chkCDF" class="MultiPorter" alt="">
                                                    <img src="../images/CNoCheck.png" onclick="setRCheckbyID('chkADP','chkADF');GetReport(); return false;" id="chkADP" class="MultiPorter" alt="">
                                                    <img src="../images/CNoCheck.png" onclick="setRCheckbyID('chkRDP','chkRDF');GetReport(); return false;" id="chkRDP" class="MultiPorter" alt="">
                                                    <img src="../images/CNoCheck.png" onclick="setRCheckbyID('chkCDP','chkCDF');GetReport(); return false;" id="chkCDP" class="MultiPorter" alt="">
                                                    <img src="../images/CNoCheck.png" onclick="setRCheckbyID('chkMitigated','chkNotMitigated');GetReport(); return false;" id="chkMitigated" class="MultiPorter" alt="">
                                                    <img src="../images/CNoCheck.png" onclick="setRCheckbyID('chkNotMitigated','chkMitigated');GetReport(); return false;" id="chkNotMitigated" class="MultiPorter" alt="">
                                                    <img src="../images/CNoCheck.png" onclick="setRCheckbyID('chkCRDF','chkCDF','chkRDF');GetReport(); return false;" id="chkCRDF" class="MultiPorter" alt="">
                                                    <img src="../images/NoMCheck.jpg" id="chkMitigationIcon" style="width: 20px; cursor: pointer;" onclick="setCheckbyID('chkMitigationIcon');GetReport(); return false;" alt="">
                                                    <img src="../images/NoMCheck.jpg" id="chkKPIFailed" style="width: 20px; cursor: pointer;" onclick="setCheck(this);GetReport(); return false;" alt="">
                                                </div>
                                            </div>

                                            <div class="rpt-field" id="divselRequestStatus" style="display: none">
                                                <label class="rpt-label" for="selRequestStatus">Status</label>
                                                <select id="selRequestStatus" name="selectFloor" class="form-control search_test" onchange="BindDateGrid();return false;">
                                                    <option value="0">All</option>
                                                    <option value="6">Completed</option>
                                                    <option value="7">Cancelled</option>
                                                </select>
                                            </div>
                                        </div>

                                        <div class="rpt-charge caterEles">
                                            <label class="rpt-label" for="search_CatChargeGroup">Charge Group</label>
                                            <select name="selectFloor" id="search_CatChargeGroup" tabindex="1" class="form-control search_test search_CatChargeGroup" onchange="GetReport();return false;">
                                                <option value="All" selected>All</option>
                                                <option value="Non-chargable">Non-chargable</option>
                                                <option value="Cooked BreakFast">Cooked BreakFast</option>
                                                <option value="Cultural Requisitions">Cultural Requisitions</option>
                                                <option value="Gluten Free Requisitions">Gluten Free Requisitions</option>
                                                <option value="Kosher Requisitions">Kosher Requisitions</option>
                                                <option value="Renal/Low Potassium Requisitions">Renal/Low Potassium Requisitions</option>
                                                <option value="Snack Boxes">Snack Boxes</option>
                                                <option value="Requisitions-Normal via Patient Services">Requisitions-Normal via Patient Services</option>
                                            </select>
                                        </div>

                                        <div class="rpt-options-wrap" id="trCatOptions">
                                            <table class="rpt-options" style="display: none;" id="tblCatOptions">
                                                <tr>
                                                    <td class="ChartOption" id="Option1" onclick="selectOption('Option1','Cat'); return false;">
                                                        <span>COUNT</span>
                                                    </td>
                                                </tr>
                                            </table>
                                            <table class="rpt-options" style="display: none;" id="tblTimeOptions">
                                                <tr>
                                                    <td class="ChartOption" id="TOption1" onclick="selectOption('TOption1','Time'); return false;" style="height: 28px; min-height: 28px; padding: 2px 10px;">
                                                        <span>PEAK HOUR</span>
                                                    </td>
                                                    <td class="ChartOption" id="TOption2" onclick="selectOption('TOption2','Time'); return false;" style="height: 28px; min-height: 28px; padding: 2px 10px;">
                                                        <span>REQ - ASSIGN (AVG-TIME)</span>
                                                    </td>
                                                    <td class="ChartOption" id="TOption3" onclick="selectOption('TOption3','Time'); return false;" style="height: 28px; min-height: 28px; padding: 2px 10px;">
                                                        <span>ASSIGN - START (AVG-TIME)</span>
                                                    </td>
                                                    <td class="ChartOption" id="TOption4" onclick="selectOption('TOption4','Time'); return false;" style="height: 28px; min-height: 28px; padding: 2px 10px;">
                                                        <span>START - END (AVG-TIME)</span>
                                                    </td>
                                                    <td class="ChartOption" id="TOption5" onclick="selectOption('TOption5','Time'); return false;" style="height: 28px; min-height: 28px; padding: 2px 10px;">
                                                        <span>REQUEST - END (AVG-TIME)</span>
                                                    </td>
                                                    <td class="rpt-category-cell" style="height: 28px; padding: 0 6px; vertical-align: middle;">
                                                        <div style="display: inline-flex; align-items: center; gap: 6px; height: 28px;">
                                                            <span style="font-size: 11px; font-weight: 700; color: var(--muted);">CATEGORY</span>
                                                            <select id="DrpCategory" class="form-control" onchange="GetReport();return false;" style="height: 28px; min-height: 28px; padding: 0 8px; font-size: 12px;">
                                                            </select>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </table>
                                            <table class="rpt-options" style="display: none;" id="tblPorterOptions">
                                                <tr>
                                                    <td class="ChartOption" id="POption1" onclick="selectOption('POption1','Porter'); return false;">
                                                        <span>PEAK HOUR</span>
                                                    </td>
                                                    <td class="ChartOption" id="POption2" onclick="selectOption('POption2','Porter'); return false;">
                                                        <span>PERFORMANCE<br />
                                                            (SLOT-WISE)</span>
                                                    </td>
                                                    <td class="ChartOption" id="POption3" onclick="selectOption('POption3','Porter'); return false;">
                                                        <span>CATEGORY-WISE</span>
                                                    </td>
                                                    <td class="ChartOption" id="POption4" onclick="selectOption('POption4','Porter'); return false;">
                                                        <span>PERFORMANCE<br />
                                                            (CATEGORY-WISE)</span>
                                                    </td>
                                                </tr>
                                            </table>
                                            <table class="rpt-options" style="display: none;" id="tblOROptions">
                                                <tr>
                                                    <td class="ChartOption" id="OROption1" onclick="selectOption('OROption1','OR'); return false;">
                                                        <span>RESPONSE<br />
                                                            OVERRUN</span>
                                                    </td>
                                                    <td class="ChartOption" id="OROption2" onclick="selectOption('OROption2','OR'); return false;">
                                                        <span>DURATION<br />
                                                            OVERRUN</span>
                                                    </td>
                                                </tr>
                                            </table>
                                            <table class="rpt-options" style="display: none;" id="tblEscalationOptions">
                                                <tr>
                                                    <td class="ChartOption" id="EOption1" onclick="selectOption('EOption1','Escalation'); return false;">
                                                        <span>WEEKLY<br />
                                                            TREND</span>
                                                    </td>
                                                    <td class="ChartOption" id="EOption2" onclick="selectOption('EOption2','Escalation'); return false;">
                                                        <span>BY<br />
                                                            DEPARTMENT</span>
                                                    </td>
                                                    <td class="ChartOption" id="EOption3" onclick="selectOption('EOption3','Escalation'); return false;">
                                                        <span>BY<br />
                                                            TOP 7 TASKS</span>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>

                                        <div id="ChartDept" style="display: none;">
                                            <div id="EscalationChart"></div>
                                        </div>

                                        <table id="tblEscalationData" class="dataTable" style="display: none; width: 100%;">
                                            <thead>
                                                <tr>
                                                    <th>Department/Task</th>
                                                    <th>Service Level %</th>
                                                    <th>Escalated</th>
                                                    <th>Not Escalated</th>
                                                    <th>Total Requests</th>
                                                </tr>
                                            </thead>
                                            <tbody id="tblEscalationBody">
                                            </tbody>
                                        </table>

                                        <div class="rpt-chart-row">
                                            <div id="tdGridPorter" style="display: none">
                                                <div id="DivPorter" style="margin-top: 20px;">
                                                    <telerik:RadGrid ID="GridPorter" runat="server" AllowSorting="false" AutoGenerateColumns="false"
                                                        Style="height: 390px; width: 440px; background-color: #ffffff;" Skin="Metro">
                                                        <HeaderStyle HorizontalAlign="Center" />
                                                        <ItemStyle CssClass="ReportFont" HorizontalAlign="Center" />
                                                        <AlternatingItemStyle CssClass="ReportFont" HorizontalAlign="Center" />
                                                        <ClientSettings EnableRowHoverStyle="true">
                                                            <Selecting AllowRowSelect="true" />
                                                            <ClientEvents OnRowClick="RowSelecting" />
                                                            <Scrolling AllowScroll="true" UseStaticHeaders="true" ScrollHeight="380"></Scrolling>
                                                        </ClientSettings>
                                                        <MasterTableView ClientDataKeyNames="ID,PORTERNAME,COUNT,EMPLOYEEID" NoMasterRecordsText="Please wait..">
                                                            <Columns>
                                                                <telerik:GridBoundColumn UniqueName="PORTERNAME" HeaderText="PORTER NAME" DataField="PORTERNAME">
                                                                    <HeaderStyle HorizontalAlign="Center" Width="200px" Font-Bold="true" />
                                                                </telerik:GridBoundColumn>
                                                                <telerik:GridBoundColumn UniqueName="COUNT" HeaderText="REQUEST COUNT" DataField="COUNT">
                                                                    <HeaderStyle HorizontalAlign="Center" Font-Bold="true" />
                                                                </telerik:GridBoundColumn>
                                                            </Columns>
                                                        </MasterTableView>
                                                    </telerik:RadGrid>
                                                </div>
                                            </div>
                                            <div class="rpt-chart-cell">
                                                <div id="ChartRenderAt"></div>
                                            </div>
                                        </div>

                                        <div class="rpt-grid-wrap" id="tdDatewises" style="display: none">
                                            <telerik:RadGrid ID="GridReports" runat="server" AllowPaging="true" AutoGenerateColumns="false" Width="100%"
                                                Style="background-color: White;" Skin="Metro">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <PagerStyle AlwaysVisible="true" Position="Top"></PagerStyle>
                                                <ItemStyle CssClass="ReportFont" HorizontalAlign="Center" />
                                                <AlternatingItemStyle CssClass="ReportFont" HorizontalAlign="Center" />
                                                <ClientSettings>
                                                    <Scrolling AllowScroll="true" UseStaticHeaders="true" ScrollHeight="620px"></Scrolling>
                                                    <ClientEvents OnCommand="GridEquans_Command" />
                                                </ClientSettings>
                                                <MasterTableView NoMasterRecordsText="NO REQUEST FOUND." TableLayout="Fixed" PageSize="10">
                                                    <Columns>
                                                        <telerik:GridBoundColumn HeaderText="STATUS" DataField="REQUESTSTATUS" UniqueName="REQUESTSTATUS">
                                                            <HeaderStyle Width="160px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="REF NO." DataField="REQUESTID" UniqueName="REQUESTID">
                                                            <HeaderStyle Width="150px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="TASK TYPE" DataField="CATEGORYNAME" UniqueName="CATEGORYNAME">
                                                            <HeaderStyle Width="160px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="LOCATION FROM" DataField="FROM" UniqueName="FROM">
                                                            <HeaderStyle Width="160px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="LOCATION TO" DataField="TO" UniqueName="TO">
                                                            <HeaderStyle Width="160px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="PORTER" DataField="PORTERNAME" UniqueName="PORTERNAME">
                                                            <HeaderStyle Width="160px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="ASSISTANT" DataField="ASSISTANT" UniqueName="ASSISTANT">
                                                            <HeaderStyle Width="150px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="BOOKED TIME" DataField="BOOKEDAT" UniqueName="BOOKEDAT">
                                                            <HeaderStyle Width="160px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="CREATED TIME" DataField="REQUESTTIME" UniqueName="REQUESTTIME">
                                                            <HeaderStyle Width="150px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="RESPONDED TIME" DataField="ASSIGNEDTIME" UniqueName="ASSIGNEDTIME">
                                                            <HeaderStyle Width="160px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="STARTED TIME" DataField="STARTTIME" UniqueName="STARTTIME">
                                                            <HeaderStyle Width="150px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="COMPLETED TIME" DataField="ENDTIME" UniqueName="ENDTIME">
                                                            <HeaderStyle Width="160px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="Hold Reason(s)" DataField="HoldReasons" UniqueName="HoldReasons">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="CANCEL REMARK" DataField="CANCELREMARK" UniqueName="CANCELREMARK">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                    </Columns>
                                                </MasterTableView>
                                            </telerik:RadGrid>
                                        </div>

                                        <div class="rpt-grid-wrap" id="tdDatewise" style="display: none">
                                            <telerik:RadGrid ID="GridReport" runat="server" AllowPaging="true" AutoGenerateColumns="false" Width="100%"
                                                Style="background-color: White;" Skin="Metro">
                                                <HeaderStyle HorizontalAlign="Center" />
                                                <PagerStyle AlwaysVisible="true" Position="Top"></PagerStyle>
                                                <ItemStyle CssClass="ReportFont" HorizontalAlign="Center" />
                                                <AlternatingItemStyle CssClass="ReportFont" HorizontalAlign="Center" />
                                                <ClientSettings>
                                                    <Scrolling AllowScroll="true" UseStaticHeaders="true" ScrollHeight="620px"></Scrolling>
                                                    <ClientEvents OnRowDataBound="GridDateWise_RowDataBound" OnCommand="GridDateWise_Command" />
                                                </ClientSettings>
                                                <MasterTableView ClientDataKeyNames="ROW_NO,REQUESTNO,REQUESTID,REQUESTSTATUSID,REQUESTLOCATIONID,DESTINATIONLOCATIONID,CATEGORYID,USERID,PORTERID,SUBPORTERID,CATEGORYNAME,FROM,TO,REQUESTDATE,REQUESTTIME,ASSIGNEDTIME,STARTTIME,ENDTIME,TAT,TTAT,MULTITASKFLAG,PRIORITY,PORTERREMARKS,REQUESTSTATUS,REQUESTORNAME,PORTERNAME,ISMULTIPORTER,REMARKS,ISADHOC,PATIENTID,REQUESTDESKREMARKS,PATIENTNAME,CANCELLEDAT,COMPLETEDREMARKS,ISRETURNREQUIRED,RETURNREQUESTOF,TATEXCEEDED,VIC,CONTACTNO,MULTITASKINDEX,QUANTITY,USER,LOGS,BOOKEDAT,ENTEREDBY,ACKSIGN,ACKPHOTO,ACKPHOTOTIMESTAMP,SERVICEID,KITCHEN,ACKNAME,ACKCONTACT,ACKLOCATION,CLEANINGZONENAME,CLEANINGNOTES,STARTDATE,ENDDATE,AUTHORISER,ACKPHOTO2,ACKPHOTOTIMESTAMP2,ACKLOCSTAMP2,ACKPHOTO3,ACKPHOTOTIMESTAMP3,ACKLOCSTAMP3,CLEAN_FEEDBACKMAIL,CLEAN_DAILYMAIL,BC_REQID"
                                                    NoMasterRecordsText="NO REQUEST FOUND." TableLayout="Fixed" PageSize="10">
                                                    <Columns>
                                                        <telerik:GridBoundColumn HeaderText="DATE" DataField="REQUESTDATE" UniqueName="REQUESTDATE">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="REQ #" DataField="REQUESTNO" UniqueName="REQUESTNO">
                                                            <HeaderStyle Width="60px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridTemplateColumn UniqueName="COMPLETEREMARKS" HeaderText="NOTES">
                                                            <HeaderStyle Width="130px" />
                                                            <ClientItemTemplate>
                                                            </ClientItemTemplate>
                                                        </telerik:GridTemplateColumn>
                                                        <telerik:GridTemplateColumn UniqueName="LOGS" HeaderText="LOGS">
                                                            <HeaderStyle Width="130px" />
                                                            <ClientItemTemplate>
                                                            </ClientItemTemplate>
                                                        </telerik:GridTemplateColumn>
                                                        <telerik:GridTemplateColumn HeaderText="ACK.<BR/> SIGN" UniqueName="ACKSIGN">
                                                            <HeaderStyle Width="100px" />
                                                            <ClientItemTemplate>
                                                            </ClientItemTemplate>
                                                        </telerik:GridTemplateColumn>
                                                        <telerik:GridTemplateColumn HeaderText="ACK.<BR/>PHOTO" UniqueName="ACKPHOTO">
                                                            <HeaderStyle Width="100px" />
                                                            <ClientItemTemplate>
                                                            </ClientItemTemplate>
                                                        </telerik:GridTemplateColumn>
                                                        <telerik:GridBoundColumn HeaderText="BOOKED ON" DataField="BOOKEDAT" UniqueName="BOOKEDAT">
                                                            <HeaderStyle Width="80px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="REQ <br/> TIME" DataField="REQUESTTIME" UniqueName="REQUESTTIME">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="REQUEST STATUS" DataField="REQUESTSTATUS" UniqueName="REQUESTSTATUS">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="PORTER(S)" DataField="PORTERNAME" UniqueName="PORTERNAME">
                                                            <HeaderStyle Width="120px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="ASSIGNED <br/> TIME" DataField="ASSIGNEDTIME" UniqueName="ASSIGNEDTIME">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="RE-ASSIGNED <br/> TIME" DataField="ASSIGNEDTIME1" UniqueName="ASSIGNEDTIME1">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="ASSIGNED <br/> LOCATION" DataField="ASSIGNEDLOCATION" UniqueName="ASSIGNEDLOCATION" Display="false">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="ASSIGN. LOC <br/> TIMESTAMP" DataField="ASSIGNEDLOCATIONTIMESTAMP" UniqueName="ASSIGNEDLOCATIONTIMESTAMP" Display="false">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="START <br/> TIME" DataField="STARTTIME" UniqueName="STARTTIME">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="RE-STARTED <br/> TIME" DataField="STARTTIME1" UniqueName="STARTTIME1">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="STARTED <br/> AT" DataField="STARTLOCATION" UniqueName="STARTLOCATION" Display="false">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="STARTED. LOC <br/> TIMESTAMP" DataField="STARTLOCATIONTIMESTAMP" UniqueName="STARTLOCATIONTIMESTAMP" Display="false">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="END <br/> TIME" DataField="ENDTIME" UniqueName="ENDTIME">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="COMPLETED <br/> AT" DataField="ENDLOCATION" UniqueName="ENDLOCATION" Display="false">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="COMPLETED. LOC <br/> TIMESTAMP" DataField="ENDLOCATIONTIMESTAMP" UniqueName="ENDLOCATIONTIMESTAMP" Display="false">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="RESPONSE TIME<br/>(Request to Start)" DataField="RSTIME" UniqueName="RSTIME">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="TAT(Start to End)<br/>  (MIN)" DataField="TAT" UniqueName="TAT">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="TAT(Request to End)<br/>  (MIN)" DataField="TTAT" UniqueName="TTAT">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="FROM" DataField="FROM" UniqueName="FROM">
                                                            <HeaderStyle Width="200px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="TO" DataField="TO" UniqueName="TO">
                                                            <HeaderStyle Width="200px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="TASK TYPE" DataField="CATEGORYNAME" UniqueName="CATEGORYNAME">
                                                            <HeaderStyle Width="120px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="CONVERSATION ID" DataField="ConversationId" UniqueName="ConversationId">
                                                            <HeaderStyle Width="120px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="RATING" DataField="Rating" UniqueName="Rating">
                                                            <HeaderStyle Width="120px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="FEEDBACK" DataField="Feedback" UniqueName="Feedback">
                                                            <HeaderStyle Width="120px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="CHARGE GROUP" DataField="CHARGEGROUP" UniqueName="CHARGEGROUP">
                                                            <HeaderStyle Width="120px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="KPI REFERENCE" DataField="KPI_Reference" UniqueName="KPI_Reference">
                                                            <HeaderStyle Width="120px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="QUANTITY" DataField="QUANTITY" UniqueName="QUANTITY">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="REQUESTED BY" DataField="REQUESTORNAME" UniqueName="REQUESTORNAME">
                                                            <HeaderStyle Width="130px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="ENTERED BY" DataField="ENTEREDBY" UniqueName="ENTEREDBY">
                                                            <HeaderStyle Width="130px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="REMARKS" DataField="REQUESTDESKREMARKS" UniqueName="REMARKS">
                                                            <HeaderStyle Width="160px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="PORTER REMARKS" DataField="PORTERREMARKS" UniqueName="PORTERREMARKS">
                                                            <HeaderStyle Width="160px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="KPI met" DataField="KPIMET" UniqueName="KPIMET">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText=" KPI RESPONSE<br/> met" DataField="KPIRESPONSEMET" UniqueName="KPIRESPONSEMET">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText=" KPI COMPLETION <br/>met" DataField="KPICOMPLETIONMET" UniqueName="KPICOMPLETIONMET">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="PATIENT<br/> NAME" DataField="PATIENTNAME" UniqueName="PATIENTNAME">
                                                            <HeaderStyle Width="130px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="CONTACT<br/>  NO." DataField="CONTACTNO" UniqueName="CONTACTNO">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="CANCEL <br/> REASON" DataField="REMARKS" UniqueName="CANCELREMARKS">
                                                            <HeaderStyle Width="200px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="CANCELLED<br/>  TIME" DataField="CANCELLEDAT" UniqueName="CANCELLEDAT">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="ACK.<br/> TIME STAMP" DataField="ACKPHOTOTIMESTAMP" UniqueName="ACKPHOTOTIMESTAMP">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="ACK.<br/> BY" DataField="ACKNAME" UniqueName="ACKNAME">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="ACK.<br/> CONTACT" DataField="ACKCONTACT" UniqueName="ACKCONTACT">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="ACK.<br/> LOCATION" DataField="ACKLOCATION" UniqueName="ACKLOCATION">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="CANCELLED<br/>  BY" DataField="UPDATEDBY" UniqueName="UPDATEDBY">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                        <telerik:GridBoundColumn HeaderText="REMARKS" DataField="REQUESTDESKREMARKS" UniqueName="REQUESTDESKREMARKS">
                                                            <HeaderStyle Width="100px" />
                                                        </telerik:GridBoundColumn>
                                                    </Columns>
                                                </MasterTableView>
                                            </telerik:RadGrid>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="loaderElement" style="display: none">
                        <div class="loader-spinner"></div>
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

        <div class="modal fade addTask" id="addTask" data-backdrop="static" tabindex="-1" aria-labelledby="addTaskLabel" aria-hidden="true">
            <div class="modal-dialog modal-xx2">
                <div class="modal-content">
                    <div class="search-header" style="display: none;">
                        <div class="search-wrap shadow">
                            <div class="search-box">
                                <form>
                                    <input type="search" maxlength="30" autocomplete="off webauthn" class="form-control">
                                    <input type="submit" value="" class="search-submit">
                                </form>
                            </div>
                        </div>
                    </div>
                    <div class="modal-body">
                        <div class="d-flex justify-content-between">
                            <div class="form-wrap me-4" style="display: none">
                                <div class="align-items-center justify-content-between mb-5">
                                    <div class="addtask-header row">
                                        <div class="col-md-6">
                                            <h5><span id="TaskHeader"></span></h5>
                                        </div>
                                        <div class="col-md-6 text-with-btn">
                                            <h5><span id="ReqUserLogin"></span></h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                                                <img src="../images/close-white.svg">
                                            </button>
                                        </div>
                                    </div>
                                </div>

                                <div class="navigation-tabs-wrapper-modal mb-0 p-0">
                                    <div class="services-button-modal">
                                        <label>Services</label>
                                    </div>
                                    <div class="services-tabs-wrapper-modal">
                                        <div class="services-btn-icon-modal" data-color="rgb(255, 116, 0)" id="divRService1">
                                            <img src="../images/porter-icon.svg" />
                                            <span>Porter</span>
                                        </div>
                                        <div class="services-btn-icon-modal" data-color="rgb(12, 188, 139)" id="divRService2">
                                            <img src="../images/cater-icon.svg" />
                                            <span>Cater</span>
                                        </div>
                                        <div class="services-btn-icon-modal" data-color="rgb(110, 48, 243)" id="divRService3">
                                            <img src="../images/clean-icon.svg" />
                                            <span>Clean</span>
                                        </div>
                                        <div class="services-btn-icon-modal" data-color="rgb(255, 87, 51)" id="divRService4">
                                            <img src="../images/pest-icon.svg" />
                                            <span>Feedback</span>
                                        </div>
                                        <div class="services-btn-icon-modal" data-color="rgb(255, 87, 51)" id="divRService5">
                                            <img src="../images/security-icon.svg" />
                                            <span>Security</span>
                                        </div>
                                    </div>
                                </div>
                                <form id="formRequest">
                                    <div class="row">
                                        <div class="col-md-12" id="divReqDate">
                                            <div class="mb-3">
                                                <h5 style="font-family: monospace; width: 700px; font-size: 20px;"><span id="spanRequestDate"></span></h5>
                                            </div>
                                        </div>

                                        <div class="col-md-6" id="containerFrom">
                                            <div class="mb-3">
                                                <label>From</label>
                                                <textarea maxlength="50" name="txtFromLoc" rows="1" class="form-control" placeholder="-- Select --" id="txtFromLoc" style="padding: 15px;"></textarea>
                                                <div id="suggesstionFrom" class="col-md-6"></div>
                                            </div>
                                        </div>

                                        <div class="col-md-6" id="containerTo">
                                            <div class="mb-3">
                                                <label>To</label>
                                                <textarea maxlength="50" name="txtToLoc" rows="1" class="form-control" placeholder="-- Select --" id="txtToLoc" style="padding: 15px;"></textarea>
                                                <div id="suggesstionTo" class="col-md-6"></div>
                                            </div>
                                        </div>

                                        <div class="col-md-12" id="containerCat" style="background-color: #6dadff; padding: 25px 25px 10px 25px; margin-top: 30px; min-height: 325px;">
                                            <div class="row mb-2 align-items-center search-bar-modal justify-content-between" style="padding: 10px;">
                                                <div class="col-md-2">
                                                    <label>Task Type</label>
                                                </div>
                                                <div class="col-md-6">
                                                </div>

                                                <div class="col-md-3">
                                                    <div class="d-flex gap-2 align-items-center" id="divQuantity">
                                                        <label class="mb-0">Quantity <span style="font-size: 11px">(optional)</span></label>
                                                        <input type="number" max="5" min="0" name="txtQty" class="form-control" placeholder="" id="txtQty" value="1" />
                                                    </div>
                                                </div>

                                            </div>
                                            <div class="icon-section" id="ReqCategories">
                                            </div>
                                        </div>

                                        <div class="col-md-8" id="containerKPI" style="background-color: #84abf9; padding-bottom: 10px;">
                                            <table style="height: 74px; background: white; width: 470px; margin-bottom: -15px;" cellpadding="8px">
                                                <tr style="border: 3px solid white;">
                                                    <td style="text-align: center; width: 130px; background-color: #7eafff;" id="tdKPIResponse">
                                                        <label style="font-size: 14px;">
                                                            KPI
                                                           
                                                            <br />
                                                            Response</label></td>
                                                    <td style="text-align: center; width: 105px;">
                                                        <label id="lblKPITS" style="font-size: 13px;">- </label>
                                                    </td>
                                                    <td style="text-align: center; width: 130px; background-color: #7eafff;" id="tdKPICompletion">
                                                        <label style="font-size: 14px;">
                                                            KPI
                                                           
                                                            <br />
                                                            Completion</label></td>
                                                    <td style="text-align: center; width: 105px;">
                                                        <label id="lblKPITE" style="font-size: 13px;">- </label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>
                                        <div class="col-md-4" style="background-color: #84abf9;" id="parentcontainerMP">
                                            <table style="width: 100%; margin-top: 35px;" id="containerMP">
                                                <tr>
                                                    <td>
                                                        <div align="right">
                                                            <table style="background-color: white; margin-bottom: -1px; border-radius: 5px 5px 0px 0px;">
                                                                <tr>
                                                                    <td style="padding-left: 10px; padding-top: 10px;">
                                                                        <label>Two Porters</label></td>
                                                                    <td style="padding-left: 20px; padding-right: 10px;">
                                                                        <label class="switch">
                                                                            <input type="checkbox" id="chkMultiPorter">
                                                                            <span class="slider round"></span>
                                                                        </label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </div>
                                                    </td>
                                                    <td onclick="setReturnCalls();" style="display: none">
                                                        <div class="mb-3" align="center">
                                                            <table>
                                                                <tr>
                                                                    <td>
                                                                        <label>Return call</label></td>
                                                                    <td style="padding-left: 20px;">
                                                                        <label class="switch">
                                                                            <input type="checkbox" id="chkReturnCalls">
                                                                            <span class="slider round"></span>
                                                                        </label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>

                                        <div class="col-md-12 mt-4" id="containerPatient">
                                            <div class="row mb-3">
                                                <label>Patient Details <span style="font-size: 11px">(Name/ DOB / Hospital No)</span></label>
                                                <div class="col-md-12">
                                                    <textarea maxlength="75" name="txtPatientName" rows="3" class="form-control" placeholder="Name" id="txtPatientName"></textarea>

                                                    <div class="row">
                                                        <div class="col-md-6">
                                                        </div>
                                                        <div class="col-md-3" style="display: none;">
                                                            <label>DOB </label>
                                                            <input type="date" id="txtPatientDOB" class="form-control" style="padding: 20px 12px;">
                                                        </div>
                                                        <div class="col-md-3" style="display: none;">
                                                            <label>Hospital No. </label>
                                                            <textarea name="txtPatientHNO" rows="2" class="form-control" placeholder="Hospital No." id="txtPatientHNO"></textarea>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                    </div>
                                    <div class="col"></div>
                                </form>
                            </div>

                            <div class="custom-calendar-wrap">

                                <div class="RequestIcons" style="padding: 20px">

                                    <div class="col-md-12" id="containerRequestor">
                                        <div class="mb-3">
                                            <div class="modal-body" id="taskDetailsContent">
                                            </div>
                                            <p><strong>Request Id:</strong> <span id="spanEReqId"></span></p>
                                            <p><strong>Request Date:</strong> <span id="spanRequestdate"></span></p>
                                            <p><strong>Category Name:</strong> <span id="CATEGORYNAME"></span></p>
                                            <p><strong>Remarks:</strong> <span id="RequestDeskRemarks"></span></p>
                                            <p><strong>From:</strong> <span id="FROM"></span></p>
                                            <p><strong>To:</strong> <span id="TO"></span></p>
                                            <p><strong>Requestor:</strong> <span id="REQUESTORNAME"></span></p>
                                            <p><strong>Porter Description:</strong> <span id="IsMultiPorterDescription"></span></p>
                                            <p><strong>Porter:</strong> <span id="PORTERNAME"></span></p>
                                            <p><strong>Status:</strong> <span id="REQUESTSTATUS"></span></p>
                                            <p><strong>Time Difference:</strong> <span id="TimeDifference"></span></p>

                                            <label></label>
                                            <div></div>
                                            <textarea maxlength="50" style="display: none" name="txtRequestorName" rows="2" class="form-control" placeholder="Requestor Name" id="txtRequestorName"></textarea>
                                        </div>
                                    </div>
                                    <div style="display: none">
                                        <div class="col-md-12" id="containerContact">
                                            <div class="mb-3">
                                                <label>Request date. <span style="font-size: 11px"></span></label>
                                                <div><span id="spanERequestDate"></span></div>
                                                <textarea maxlength="50" style="display: none" name="txtContactNumber" rows="2" class="form-control" placeholder="Contact No." id="txtContactNumber"></textarea>
                                            </div>
                                        </div>

                                        <div class="col-md-12">
                                            <div class="mb-3">
                                                <label>From</label>
                                                <div><span id="spanEFrom"></span></div>
                                                <div id="divSelRemarks">
                                                    <select name="search_Remarks" style="display: none; margin-bottom: 10px; background-color: white !important;" id="search_Remarks" tabindex="10" multiple="multiple" class="form-control search_test"></select>
                                                </div>
                                                <textarea maxlength="100" style="display: none" name="task-description" rows="4" class="form-control" placeholder="Remarks" id="txtRemarks"></textarea>
                                            </div>
                                        </div>

                                        <div class="col-md-12">
                                            <div class="mb-3">
                                                <label>To</label>
                                                <div><span id="spanETo"></span></div>
                                            </div>
                                        </div>
                                        <div class="col-md-12">
                                            <div class="mb-3">
                                                <label>Task Type</label>
                                                <div><span id="spanECat"></span></div>
                                            </div>
                                        </div>

                                        <div id="divEditRemarks" class="col-md-12">

                                            <div class="col-md-12" id="divPorterRemarks">
                                                <div class="mb-3">
                                                    <label>Remarks</label>
                                                    <div><span id="spanERema"></span></div>
                                                    <textarea maxlength="100" style="display: none" name="task-description" rows="4" class="form-control" placeholder="Porter Remarks" id="txtPorterRemarks"></textarea>
                                                </div>
                                            </div>
                                            <br />
                                            <div class="col-md-12" id="divCancelRemarks" style="display: none">
                                                <label>Cancel Remarks</label>
                                                <div id="divSelCRemarks">
                                                    <select name="selectFloor" id="search_CancelRemarks" tabindex="12" multiple="multiple" class="form-control search_test" style="margin-bottom: 10px; background-color: white !important;"></select>
                                                </div>
                                                <textarea maxlength="100" name="task-description" rows="3" class="form-control" placeholder="Cancel Remarks" id="txtCanceRemarks" style="display: inline-block;"></textarea>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="RequestIcons" style="padding: 10px">
                                    <div class="mb-3 row">

                                        <div class="col-sm-3" id="divIconAckPhoto" style="text-align: center; padding: 15px 10px;"></div>
                                        <div class="col-sm-2" id="divIconAckSign" style="text-align: center; padding: 15px 10px;"></div>
                                        <div class="col-sm-3" id="divIconLog" style="text-align: center; padding: 15px 10px;"></div>
                                        <div class="col-sm-4">
                                            <button type="button" class="btn btn-outline w-100"
                                                data-bs-dismiss="modal">
                                                <img src="../images/multiply.svg">
                                                Close</button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalImage" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md" style="min-width: 1050px;">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <img id="imgAckHead" src="../images/Photo.png" alt="Logs" style="width: 35px;" />&nbsp;
                           
                            <span style="font-size: 16px;"><span id="spanReqID"></span><span id="spanAckHead"></span>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                           
                                <span style="font-size: 16px; visibility: hidden; cursor: pointer" id="imgAckHolder1">1.
                               
                                    <img id="imgAck1" src="../images/Photo.png" alt="Logs" style="width: 35px;" />&nbsp; </span>
                                <span style="font-size: 16px; visibility: hidden; cursor: pointer" id="imgAckHolder2">2.
                                   
                                    <img id="imgAck2" src="../images/Photo.png" alt="Logs" style="width: 35px;" />&nbsp;</span>
                                <span style="font-size: 16px; visibility: hidden; cursor: pointer" id="imgAckHolder3">3.
                                   
                                    <img id="imgAck3" src="../images/Photo.png" alt="Logs" style="width: 35px;" />&nbsp;</span></span>
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg">
                        </button>
                    </div>
                    <div class="modal-body" style="height: 1000px;">
                        <form>
                            <div class="row">

                                <div class="col-md-12" align="center">
                                    <div class="polaroid">
                                        <img id="ImgACK" alt="ACK" />
                                        <div class="container">
                                            <div class="row">
                                                <div class="col-md-3">
                                                    <p id="ACK_ON"></p>
                                                </div>
                                                <div class="col-md-3">
                                                    <p id="ACK_BY"></p>
                                                </div>
                                                <div class="col-md-3">
                                                    <p id="ACK_LOC"></p>
                                                </div>
                                                <div class="col-md-3">
                                                    <p id="ACK_CONTACT"></p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalReqLogs" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md" style="min-width: 800px;">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <img src="../images/Logr.png" alt="Logs" style="width: 35px;" />&nbsp;
                           
                            <span id="spanLogReq" style="font-size: 18px;"></span>
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg">
                        </button>
                    </div>
                    <div class="modal-body" style="height: 650px;">
                        <form>
                            <div class="row">
                                <div class="col-md-12">
                                    <div id="divReqLogs" class="completeRemarks" style="display: none; max-height: 600px; overflow-y: auto; padding: 5px;">
                                    </div>
                                </div>
                            </div>
                        </form>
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
                        <form>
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
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="modalAlert" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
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
                                        <span>Generating report. This may take few seconds, please wait..</span>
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
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalDoneAddRemarks" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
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
                                    </div>
                                    <div class="mb-3 text-center">
                                        <span style="font-size: 11pt;">Notes submitted Successfully </span>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalCompleteNotes" tabindex="-1" aria-labelledby="reportsModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Notes
                           
                            <img src="../images/memo.png" alt="Notes" />
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <img src="../images/close-white.svg">
                        </button>
                    </div>
                    <div class="modal-body" style="height: 630px;">
                        <form>
                            <div class="row">
                                <div id="divCompleteselect" class="col-md-12">
                                    <select name="selectFloor" id="search_CompleteRemarks" tabindex="11" multiple="multiple" class="form-control search_test" onchange="OnChangeRemarks(this,'txtCompleteRemarks');return false;" style="margin-bottom: 10px; background-color: white !important;"></select>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-8">
                                    <textarea maxlength="100" name="txtComRemarks" rows="3" class="form-control" placeholder=" Notes " id="txtComRemarks" style="display: inline-block;"></textarea>
                                </div>
                                <div class="col-md-4">
                                    <div class="row">

                                        <div class="col-md-3" align="center" style="padding-top: 17px;">
                                            <img src="../images/NoMCheck.jpg" id="chkMitigationCom" style="width: 20px; cursor: pointer;" onclick="setCheck(this);">
                                        </div>
                                        <div class="col-md-9 mb-3" align="center" style="margin-top: 10px; margin-bottom: 3px !important;">
                                            <label style="font-weight: 600; color: white; margin-bottom: 6px; background-color: #0a57c7; padding: 5px; margin-left: -10px; text-decoration: underline;"
                                                onclick="setCheckbyID('chkMitigationCom');">
                                                Mitigation
                                           
                                            </label>
                                        </div>
                                        <div class="col-md-8" align="right">
                                            <div class="col-sm-6">
                                                <button type="button" class="btn btn-secondary " onclick="submitNotes();" style="padding: 7px 13px;">
                                                    <img src="../images/envelope.png">
                                                    Submit</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-12">
                                    <div id="divComNotes" class="completeRemarks" style="display: none; max-height: 400px; overflow-y: auto; padding: 5px;">
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div id="ModalLoading" class="modal fade" role="dialog" style="display: none; padding-right: 17px; background-color: rgba(255,255,255,.7);">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-dialogLoc" align="center">
                    <table style="margin-top: 100px;">
                        <tr>
                            <td>
                                <img id="LoadingGif" style="width: 80px; border-radius: 5px;"
                                    src="../Images/LoadingN.gif" />
                            </td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>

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

            function goHomeTab(tabId) {
                try { sessionStorage.setItem('TraczoTargetTab', tabId); } catch (err) { }
                window.location = "../Index/Index.aspx";
            }


            function initViewMore() {
                var timer = null;

                function processCells() {
                    $('#tdDatewise:visible, #tdDatewises:visible').find('tr.rgRow td, tr.rgAltRow td').each(function () {
                        var td = $(this);
                        if (td.data('vm')) return;
                        if (td.children().not('br').length) { td.data('vm', 1); return; }
                        var html = $.trim(td.html());
                        var text = $.trim(td.text());
                        if (text.length < 24) { td.data('vm', 1); return; }
                        td.data('vm', 1);
                        td.empty();
                        var box = $('<div class="vm-text"></div>').html(html).appendTo(td);
                        var toggle = $('<a href="#" class="vm-toggle">View more</a>').appendTo(td);
                        if (box[0].scrollHeight <= box[0].clientHeight + 1) toggle.hide();
                    });
                }

                function schedule() {
                    clearTimeout(timer);
                    timer = setTimeout(processCells, 120);
                }

                $(document).on('click', '.vm-toggle', function (e) {
                    e.preventDefault();
                    e.stopPropagation();
                    var link = $(this);
                    var open = link.prev('.vm-text').toggleClass('is-open').hasClass('is-open');
                    link.text(open ? 'View less' : 'View more');
                });

                var host = document.getElementById('tblReports');
                if (host && window.MutationObserver) {
                    new MutationObserver(schedule).observe(host, { childList: true, subtree: true, attributes: true, attributeFilter: ['style', 'class'] });
                }
            }

            $(function () {
                initViewMore();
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
