<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Index.aspx.cs" Inherits="Index_Index" ValidateRequest="false" EnableEventValidation="true" %>

<html lang="en">

<head>
    <title>Home | TRACZO</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="icon" href="../favicon.png" />
    <link rel="stylesheet" type="text/css" href="../css/bootstrap.min.css" />
    <link rel="stylesheet" type="text/css" href="../css/sumoselect.min.css" />
    <link rel="stylesheet" type="text/css" href="../css/style.css" />
    <link href="../css/pager.css" rel="stylesheet" />
    <link href="../css/changepwd.css" rel="stylesheet" />
    <link href="../css/ajax.min.css" rel="stylesheet" />

    <script src="../js/jquery-3.6.4.min.js" type="text/javascript"></script>
    <script type="text/javascript" src="../Scripts/echarts.min.js"></script>
    <script type="text/javascript" src="../Scripts/apexcharts.min.js"></script>
    <script type="text/javascript" src="../FUSIONCHARTS/fusioncharts.js"></script>
    <script type="text/javascript" src="../FUSIONCHARTS/themes/fusioncharts.theme.fint.js"></script>
    <script src="../js/aes.js" type="text/javascript"></script>
    <script src="../js/Index13.js" type="text/javascript"></script>
    <script src="../js/bulk.js" type="text/javascript"></script>
    <script src="../js/ChangePassword.js" type="text/javascript"></script>

    <telerik:RadCodeBlock ID="RadCodeBlock" runat="server">
        <script type="text/javascript">
            var dataSet = [],
                hurl = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/Index/",
                divServiceArray = ['divPorteringService', 'divCateringService', 'divCleaningService', 'divFeedbackService', 'divSecurityService'],
                urlPageValidation = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/MasterPage/Service/Service.aspx?",
                CryptoKey = '<%=ConfigurationManager.AppSettings["CryptoKey"].ToString() %>',
                CryptoPwd = '<%=ConfigurationManager.AppSettings["CryptoIV"].ToString() %>',
                ConProtocol = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>',
                CProcess = 10, grid, gridMasterTable, pageSize = 20, pageIndex = 0, Reload = window.setInterval(ReloadLinks, 60000), olddatetime = '', prebook = '', TimerHome, ToUpdate = false,
                FPatientName = '', TPatientName = '', MRDPatientName = '', GCancelReason, GFinishReason, GTagID, CurrentDStatus, GReqID, GPorterID, IsEdit, GMIndex = '0', GExtn = '', ReqDate = '', ReqTime = '', ReqCat = '0', RFromID = '0', RToID = '0', RHalt1 = '0', RHalt2 = '0', RPreBook = '0',
                Efrom, ETo, ECategory, EDate, EPatient, Remarks, AReqID, APorter1, APorter2, ADept, Isclear = false, PorterID1 = '', PorterName1 = '', PorterID = '', PorterName = '', PORTERGROUP = '', ISMULTIPORTER = 'NO', IsReturn = 'NO',
                MAReqID = '', MADept = '', MACount = 60, MANReqID = '', MANCount = 60, MANPorterID = '', MANPorterName = '', GPatientName = '', GFrom = '', GStatus = '2', GOMI = '0', GUser = '', ATReqNB = '',
                IsMRD = 'NO', IsMTPR = '0', IsRTC = '0', OIsMTPR = '0', ServiceCode = '1', EServiceCode = '', callFrom = 'Parent';

            var OldFromID = '', OldFrom = '', OldToID = '', OldTo = '', OldCatID = '', OldCategory = '', OldPatientName = '', OldQuantity = '', OldRequestorName = '', OldIsMultiPorter = '0', OKitchen = '',
                LBKitName = '', CatKitName = '', LBKitID = '0', CatKitID = '0',
                NewFrom = '', NewTo = '', NewCategory = '', IsHaywood = false, FHaywood = 'NO', ToHaywood = 'NO';

            const valuePage = {
                truncate: true,
                curPage: 0,
                numLinksTwoSide: 1,
                totalPages: 0
            };

            var PorterCurTasks = '', PendingTasks = '', ATPorterID = '', ATPorterName = '', ATStatus = '';
            var MTCount = 60, MTInterval = window.setInterval(function () { processMT(MTCount); }, 1000);
            var activeViolationFilter = '';
            var lastUpdatedTimestamp = Date.now();
            var lastUpdatedTickTimer = null;

            var Base64 = {
                _keyStr: "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=",
                encode: function (e) { var t = ""; var n, r, i, s, o, u, a; var f = 0; e = Base64._utf8_encode(e); while (f < e.length) { n = e.charCodeAt(f++); r = e.charCodeAt(f++); i = e.charCodeAt(f++); s = n >> 2; o = (n & 3) << 4 | r >> 4; u = (r & 15) << 2 | i >> 6; a = i & 63; if (isNaN(r)) { u = a = 64 } else if (isNaN(i)) { a = 64 } t = t + this._keyStr.charAt(s) + this._keyStr.charAt(o) + this._keyStr.charAt(u) + this._keyStr.charAt(a) } return t },
                decode: function (e) { var t = ""; var n, r, i; var s, o, u, a; var f = 0; e = e.replace(/[^A-Za-z0-9+/=]/g, ""); while (f < e.length) { s = this._keyStr.indexOf(e.charAt(f++)); o = this._keyStr.indexOf(e.charAt(f++)); u = this._keyStr.indexOf(e.charAt(f++)); a = this._keyStr.indexOf(e.charAt(f++)); n = s << 2 | o >> 4; r = (o & 15) << 4 | u >> 2; i = (u & 3) << 6 | a; t = t + String.fromCharCode(n); if (u != 64) { t = t + String.fromCharCode(r) } if (a != 64) { t = t + String.fromCharCode(i) } } t = Base64._utf8_decode(t); return t },
                _utf8_encode: function (e) { e = e.replace(/\r\n/g, "\n"); var t = ""; for (var n = 0; n < e.length; n++) { var r = e.charCodeAt(n); if (r < 128) { t += String.fromCharCode(r) } else if (r > 127 && r < 2048) { t += String.fromCharCode(r >> 6 | 192); t += String.fromCharCode(r & 63 | 128) } else { t += String.fromCharCode(r >> 12 | 224); t += String.fromCharCode(r >> 6 & 63 | 128); t += String.fromCharCode(r & 63 | 128) } } return t },
                _utf8_decode: function (e) { var t = ""; var n = 0; var r = 0, c1 = 0, c2 = 0, c3 = 0; while (n < e.length) { r = e.charCodeAt(n); if (r < 128) { t += String.fromCharCode(r); n++ } else if (r > 191 && r < 224) { c2 = e.charCodeAt(n + 1); t += String.fromCharCode((r & 31) << 6 | c2 & 63); n += 2 } else { c2 = e.charCodeAt(n + 1); c3 = e.charCodeAt(n + 2); t += String.fromCharCode((r & 15) << 12 | (c2 & 63) << 6 | c3 & 63); n += 3 } } return t }
            };

            var ArCtrl = ["TxtCurPassword", "TxtPassword", "TxtConfirmPassword"],
                UsrPassword = ((sessionStorage.getItem('PASSWORD') == null) ? "" : Base64.decode(sessionStorage.getItem('PASSWORD'))),
                arrError = ["ErCurrent", "ErPassword", "ErCPassword"],
                PageName = document.location.pathname.match(/[^\/]+$/)[0];

            var ntfUrl = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString() %>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString() %>' + "/FoodDashboard/";

            function patchTextInPlace(el, nextText) {
                if (!el) return;
                var val = String(nextText == null ? '' : nextText);
                if (el.textContent !== val) {
                    el.textContent = val;
                }
            }

            function patchHtmlInPlace(el, nextHtml) {
                if (!el) return;
                var val = String(nextHtml == null ? '' : nextHtml);
                if (el.innerHTML !== val) {
                    el.innerHTML = val;
                }
            }

            function formatRelativeUpdated(ts) {
                var elapsedSec = Math.max(0, Math.floor((Date.now() - ts) / 1000));
                if (elapsedSec < 5) return 'just now';
                if (elapsedSec < 60) return elapsedSec + ' secs ago';
                var mins = Math.floor(elapsedSec / 60);
                if (mins === 1) return '1 min ago';
                if (mins < 60) return mins + ' mins ago';
                var hrs = Math.floor(mins / 60);
                if (hrs === 1) return '1 hr ago';
                return hrs + ' hrs ago';
            }

            function renderLastUpdatedLabel() {
                var el = document.getElementById('lastUpdatedSpan');
                patchTextInPlace(el, formatRelativeUpdated(lastUpdatedTimestamp));
            }

            function startLastUpdatedTimer() {
                lastUpdatedTimestamp = Date.now();
                renderLastUpdatedLabel();
                if (lastUpdatedTickTimer) {
                    window.clearInterval(lastUpdatedTickTimer);
                }
                lastUpdatedTickTimer = window.setInterval(renderLastUpdatedLabel, 1000);
            }

            function resetViolationFilterOnReload() {
                activeViolationFilter = '';
                var sel = document.getElementById('ddlViolationAlertFilter');
                if (sel) sel.value = 'ALL_TASKS';
            }

            function executeTaskFilterSearch() {
                pageIndex = 0;
                valuePage.curPage = 0;
                setIndexscreen();
            }

            function handleViolationAlertFilterChange(selectEl) {
                if (!selectEl) return;
                var selectedVal = selectEl.value || 'ALL_TASKS';
                selectEl.value = selectedVal;

                pageIndex = 0;
                valuePage.curPage = 0;

                if (selectedVal === 'ALL_TASKS') {
                    activeViolationFilter = '';
                    var totalCard = document.getElementById('divTotalPercentage');
                    if (totalCard) {
                        $('.req-modern-card').removeClass('active SelectIndexIcon');
                        $(totalCard).addClass('active SelectIndexIcon');
                    }
                    if (typeof Select === 'function') {
                        Select('divTotalPercentage', 'TOTAL');
                    }
                    if (typeof setRequestUsers === 'function') {
                        setRequestUsers('Tasks');
                    }
                    if (typeof applyViolationRowFilter === 'function') {
                        applyViolationRowFilter();
                    }
                    selectEl.value = 'ALL_TASKS';
                    return;
                }

                activeViolationFilter = selectedVal;
                var cardMap = {
                    'SLA_VIOLATIONS': 'divSlaViolationsPercentage',
                    'ACTIVE_ALERTS': 'divActiveAlertsPercentage',
                    'COMPLAINTS': 'divSlaViolations2Percentage',
                    'VIOLATIONS_BY_DEPT': 'divViolationsByDeptPercentage'
                };
                var targetCardId = cardMap[activeViolationFilter];
                if (targetCardId && typeof Select === 'function') {
                    Select(targetCardId, activeViolationFilter);
                }
                if (typeof setRequestUsers === 'function') {
                    setRequestUsers('Tasks');
                }
                selectEl.value = selectedVal;
            }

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

            $(document).ready(function () {
                resetViolationFilterOnReload();
                var userName = sessionStorage.getItem('NAME') || 'Admin';
                patchTextInPlace(document.getElementById('spndepNursname'), userName);
                patchTextInPlace(document.getElementById('spanUserName'), userName);
                var avatarEl = document.getElementById('leftFooterAvatar');
                if (avatarEl) {
                    var parts = String(userName).trim().split(/\s+/).filter(function (p) { return p.length > 0; });
                    var initials = parts.length ? parts.map(function (p) { return p.charAt(0).toUpperCase(); }).join('').substring(0, 2) : 'AD';
                    patchTextInPlace(avatarEl, initials);
                }
                ServiceCode = sessionStorage.getItem('ServiceCode');

                setHomeChildrenExpanded(true);
                roleWiseDashboard();
                InitChangePassword();
                LoadNewRequest();
                startLastUpdatedTimer();

                $('#search_TaskFields').on('change', function () {
                    if ($.trim($('#txtSearchTask').val()) !== '') {
                        executeTaskFilterSearch();
                    }
                });

                $('#txtSearchTask').on('keydown', function (e) {
                    if (e.key === 'Enter' || e.keyCode === 13) {
                        e.preventDefault();
                        executeTaskFilterSearch();
                    }
                });

                $('#txtSearchTask').on('search', function () {
                    executeTaskFilterSearch();
                });

                $('#chkPreBook').change(function () {
                    var IsPreBook = $('#chkPreBook').prop('checked');
                    $('#containerDate').css("display", (IsPreBook) ? "inline-block" : "none");
                    $('#containerTime').css("display", (IsPreBook) ? "inline-block" : "none");
                    RPreBook = (IsPreBook) ? "1" : "0";
                    setPreBookCat();
                });

                $('#chkUserRequest').change(function () {
                    setIndexscreen(true);
                });

                $('#chkHaywoodRequests').change(function () {
                    IsHaywood = $('#chkHaywoodRequests').prop('checked');
                    setIndexscreen(false);
                });

                $("#ModalAddTask").on("hidden.bs.modal", function () {
                    clearMT();
                });

                $("#floor-map-popup").on("hidden.bs.modal", function () {
                    clearInterval(ReloadMap);
                    Reload = window.setInterval(ReloadLinks, 60000);
                });

                $("#txtFromLoc").keyup(function () {
                    if (ServiceCode != '2')
                        loadsuggesstion('from', $(this).val());
                });

                $("#txtToLoc").keyup(function () {
                    loadsuggesstion('to', $(this).val());
                });

                $('textarea, input[type=search]').keypress(function (event) {
                    var regex = new RegExp("^[a-zA-Z0-9]+$");
                    var arrValid = ["*", ",", ".", "-", "_"];
                    var key = String.fromCharCode(!event.charCode ? event.which : event.charCode);
                    if (!regex.test(key) && (event.which !== 32) && (event.which !== 13) && (!(arrValid.indexOf(key) > -1))) {
                        event.preventDefault();
                        return false;
                    }
                });

                $.xhrPool = [];
                $.ajaxSetup({
                    beforeSend: function (jqXHR) { $.xhrPool.push(jqXHR); },
                    complete: function (jqXHR) {
                        var i = $.xhrPool.indexOf(jqXHR);
                        if (i > -1) $.xhrPool.splice(i, 1);
                    }
                });

                $('.services-btn-icon').click(function () {
                    ServiceCode = $(this).attr('id').replace("divService", "");
                    callFrom = 'Parent';
                    sessionStorage.setItem('ServiceCode', ServiceCode);
                    setRootServices(this);
                });

                if (ServiceCode == null)
                    $('.services-btn-icon').first().trigger('click');
                else {
                    ServiceCode = (ServiceCode == '0') ? "1" : ServiceCode;
                    sessionStorage.setItem('ServiceCode', ServiceCode);
                    $('#divService' + ServiceCode).trigger('click');
                }

                setServiceColor(ServiceCode);

                $('.services-btn-icon-modal').click(function () {
                    var Process = (($("#TaskHeader").html() == 'New Task') ? "New" : "Edit");
                    var selServiceCode = $(this).attr('id').replace("divRService", "");

                    if (Process == 'New' || EServiceCode == selServiceCode) {
                        var eleParent = $('#divService' + selServiceCode);
                        ServiceCode = selServiceCode;
                        callFrom = "innerElement";
                        setRequestChanges(selServiceCode, Process);
                        setRootServices(eleParent);
                        setInnerServices(this);
                    }
                });

                $('.services-btn-icon-modal').first().trigger('click');
            });

            function setServiceColor(serviceCode) {
                var serviceColors = {
                    '1': 'rgb(255, 116, 0)',
                    '2': 'rgb(12, 188, 139)',
                    '3': 'rgb(110, 48, 243)',
                    '4': 'rgb(255, 87, 51)',
                    '5': 'rgb(255, 87, 51)'
                };
                var rgbColor = serviceColors[serviceCode] || 'rgb(255, 116, 0)';
                var rgbaColor = rgbColor.replace('rgb', 'rgba').replace(')', ', 0.1)');
                $(':root').css('--active-color', rgbColor);
                $(':root').css('--active-bg-color', rgbaColor);
            }

            function setRootServices(ele) {
                $('.services-btn-icon').removeClass('active');
                if (ele && ele.length > 0) {
                    $(ele).addClass('active');
                    var rgbColor = $(ele).data('color');
                    var rgbaColor = rgbColor.replace('rgb', 'rgba').replace(')', ', 0.1)');
                    $(':root').css('--active-color', rgbColor);
                    $(':root').css('--active-bg-color', rgbaColor);
                } else {
                    $(':root').css('--active-color', 'rgb(255, 116, 0)');
                    $(':root').css('--active-bg-color', 'rgba(255, 116, 0, 0.1)');
                }

                sessionStorage.setItem('ServiceCode', ServiceCode);
                $('#DivKitchenFilters').css("display", (ServiceCode == "2") ? "inline-block" : "none");
                $('#DivCleaningFilters').css("display", (ServiceCode == "3") ? "inline-block" : "none");
                setServiceUpdates(ServiceCode);
            }

            function setInnerServices(ele) {
                $('.services-btn-icon-modal').removeClass('active');
                $(ele).addClass('active');
                var rgbColor = $(ele).data('color');
                var rgbaColor = rgbColor.replace('rgb', 'rgba').replace(')', ', 0.1)');
                $(':root').css('--active-color-modal', rgbColor);
                $(':root').css('--active-bg-color-modal', rgbaColor);
            }

            function setRequestChanges(ServiceCode, Process) {
                switch (ServiceCode) {
                    case "1":
                        $('#containerMP').css("display", "inline-block");
                        $('#containerPatient').css("display", "inline-block");
                        $('#divQuantity').css("visibility", "hidden");
                        $('#txtFromLoc').prop("readonly", false);
                        $('#containerTo').css("visibility", "visible");
                        patchHtmlInPlace(document.getElementById('lblFrom'), 'From');
                        patchHtmlInPlace(document.getElementById('lblTo'), 'To');
                        patchHtmlInPlace(document.getElementById('lblPatientDetails'), 'Patient Name');
                        $('#divEndDate').css("display", "none");
                        $('#divBarrierPercentage').css("display", "none");
                        setTimeout(function () { $('#txtFromLoc').focus(); }, 500);
                        $("#suggesstionTo").hide();
                        patchHtmlInPlace(document.getElementById('lblKPITS'), '-');
                        patchHtmlInPlace(document.getElementById('lblKPITE'), '-');
                        $('#containerCat, #containerKPI, #parentcontainerMP').css('background-color', '#EEF5F8');
                        break;
                    case "2":
                        var bgcolor = "#6dadff";
                        $('#containerMP').css("display", "none");
                        $('#containerPatient').css("display", "none");
                        $('#divQuantity').css("visibility", "visible");
                        $('#containerTo').css("visibility", "visible");
                        patchHtmlInPlace(document.getElementById('lblFrom'), 'From');
                        patchHtmlInPlace(document.getElementById('lblTo'), 'To');
                        $('#divBarrierPercentage').css("display", "none");
                        $("#suggesstionFrom").hide();
                        setTimeout(function () { $('#txtFromLoc').prop("readonly", true); $('#txtToLoc').focus(); }, 500);
                        patchHtmlInPlace(document.getElementById('lblKPITS'), '-');
                        patchHtmlInPlace(document.getElementById('lblKPITE'), '-');
                        $('#containerCat, #containerKPI, #tdKPICompletion, #tdKPIResponse, #parentcontainerMP').css('background-color', bgcolor);
                        $('#divEndDate').css("display", "none");
                        break;
                    case "3":
                        $('#containerMP').css("display", "none");
                        $('#containerPatient').css("display", "none");
                        $('#divQuantity').css("visibility", "hidden");
                        $('#containerTo').css("visibility", "visible");
                        $('#txtToLoc').prop("readonly", true);
                        patchHtmlInPlace(document.getElementById('lblTo'), 'Zone Name');
                        patchHtmlInPlace(document.getElementById('lblPatientDetails'), 'Authorizer');
                        $('#txtFromLoc').prop("readonly", false);
                        setTimeout(function () { $('#txtFromLoc').focus(); }, 500);
                        patchHtmlInPlace(document.getElementById('lblFrom'), 'Request Location');
                        $('#divBarrierPercentage').css("display", "none");
                        $("#suggesstionTo").hide();
                        patchHtmlInPlace(document.getElementById('lblKPITS'), '-');
                        patchHtmlInPlace(document.getElementById('lblKPITE'), '-');
                        $('#containerCat, #containerKPI, #tdKPICompletion, #tdKPIResponse, #parentcontainerMP').css('background-color', '#6dadff');
                        if (ReqCat == '73') {
                            $('#containerPatient').css("display", "inline-block");
                            $('#divEndDate').css("display", "inline-block");
                        }
                        break;
                }
                if (Process == 'New') {
                    LoadCategories('');
                    LoadPresetRemarks();
                }
            }

            function setPagerEmpty() {
                valuePage.curPage = 0;
                valuePage.totalPages = 0;
                if (typeof btnNextPg !== 'undefined' && btnNextPg) btnNextPg.disabled = true;
                if (typeof btnLastPg !== 'undefined' && btnLastPg) btnLastPg.disabled = true;
                if (typeof btnPrevPg !== 'undefined' && btnPrevPg) btnPrevPg.disabled = true;
                if (typeof btnFirstPg !== 'undefined' && btnFirstPg) btnFirstPg.disabled = true;
                $('.page-container').css('display', 'flex');
                $('#pagination').css('display', 'none');
                $('.first-page, .prev-page, .next-page, .last-page').css('display', 'none');
            }

            function loadTraczoViewWithDefaultService() {
                ServiceCode = '1';
                sessionStorage.setItem('ServiceCode', '1');
                $('#divService1').trigger('click');
                loadTraczoView();
            }

            function destroyAllCharts() {
                if (window.ApexCharts && window.ApexCharts.instances) {
                    try {
                        window.ApexCharts.instances.forEach(chart => {
                            try { if (chart && typeof chart.destroy === 'function') chart.destroy(); } catch (e) { }
                        });
                        window.ApexCharts.instances = [];
                    } catch (e) { }
                }

                document.querySelectorAll('[id$="Chart"], [class*="chart"]').forEach(container => {
                    try {
                        container.querySelectorAll('.apexcharts-canvas, .apexcharts-tooltip, .apexcharts-legend, .apexcharts-menu').forEach(el => el.remove());
                        if (container.innerHTML !== '') container.innerHTML = '';
                    } catch (e) { }
                });

                document.querySelectorAll('.apexcharts-canvas, .apexcharts-tooltip, .apexcharts-tooltip-z').forEach(el => {
                    try { el.remove(); } catch (e) { }
                });

                const chartVarPattern = /Chart$/;
                for (let key in window) {
                    if (chartVarPattern.test(key) && window[key] && typeof window[key].destroy === 'function') {
                        try {
                            window[key].destroy();
                            window[key] = null;
                        } catch (e) { }
                    }
                }

                document.querySelectorAll('[class*="apexcharts"]').forEach(el => {
                    try { if (el && el.parentNode && !el.closest('.dashboard-card')) el.remove(); } catch (e) { }
                });
            }

            function syncHomeSubmenuActiveState(tabId) {
                document.querySelectorAll('.home-child-link').forEach(item => {
                    item.classList.toggle('is-active', item.getAttribute('data-target-tab') === tabId);
                });
            }

            function syncTopFilterVisibility(tabId) {
                var isTraczo = (tabId === 'divTraczo');
                $('#searchFiltersSection').toggleClass('is-visible', isTraczo);
            }

            function setActiveTab(clickedElement) {
                if (!clickedElement) return;
                var tabId = clickedElement.id;
                var allowed = ['divExecutiveDashboard', 'divCommandCenter', 'divWorkforce', 'divAIModules', 'divPatientExp', 'divPredictive', 'divSLA', 'divTraczo'];
                if (allowed.indexOf(tabId) === -1) return;

                document.querySelectorAll('.dashboard-tab').forEach(function (t) {
                    t.classList.toggle('active', t.id === tabId);
                });
                syncHomeSubmenuActiveState(tabId);

                var rightPanel = document.getElementById('mainRightPanel');
                if (rightPanel) rightPanel.classList.toggle('is-traczo-mode', tabId === 'divTraczo');
                if (tabId === 'divTraczo') setHomeChildrenExpanded(true);

                var titleMap = {
                    'divExecutiveDashboard': 'Executive / Operations',
                    'divCommandCenter': 'Department Command Center',
                    'divWorkforce': 'Workforce Optimization',
                    'divAIModules': 'AI Modules',
                    'divPatientExp': 'Patient Experience',
                    'divPredictive': 'Predictive Demand & Capacity Planning',
                    'divSLA': 'SLA & Compliance Intelligence',
                    'divTraczo': 'Dial 50 Tasks'
                };
                patchTextInPlace(document.getElementById('crumbTitle'), titleMap[tabId]);
                patchTextInPlace(document.getElementById('dashboardTitleText'), titleMap[tabId]);

                destroyAllCharts();
                var chartContainer = document.getElementById('EscalationChart');
                if (chartContainer) { chartContainer.innerHTML = ''; chartContainer.style.display = 'block'; }

                $('#divRequestHeaders').hide();
                $('#divUserHeaders').hide();
                $('#searchFiltersSection').removeClass('is-visible');
                $('#tasksTableSection').hide();
                $('.table-wrap').hide();
                $('#tblRequests').hide();
                $('#EscalationChart').show();
                $('.tab-content-wrapper').show();
                startLastUpdatedTimer();

                setTimeout(function () {
                    var helpBtn = document.getElementById('watchTutorial');
                    if (helpBtn) helpBtn.style.display = (tabId === 'divTraczo') ? 'none' : 'inline-flex';
                    syncTopFilterVisibility(tabId);

                    if (tabId === 'divExecutiveDashboard' && typeof loadExecutiveDashboardInIndex === 'function') loadExecutiveDashboardInIndex();
                    else if (tabId === 'divCommandCenter' && typeof loadDepartmentCommandCenter === 'function') loadDepartmentCommandCenter();
                    else if (tabId === 'divWorkforce' && typeof loadWorkforceDashboard === 'function') loadWorkforceDashboard();
                    else if (tabId === 'divAIModules' && typeof loadAIModulesDashboard === 'function') loadAIModulesDashboard();
                    else if (tabId === 'divPatientExp' && typeof loadPatientExperienceDashboard === 'function') loadPatientExperienceDashboard();
                    else if (tabId === 'divPredictive' && typeof loadPredictiveDashboard === 'function') loadPredictiveDashboard();
                    else if (tabId === 'divSLA' && typeof loadSLADashboard === 'function') loadSLADashboard();
                    else if (tabId === 'divTraczo' && typeof loadTraczoViewWithDefaultService === 'function') {
                        $('#EscalationChart').hide();
                        $('.tab-content-wrapper').hide();
                        loadTraczoViewWithDefaultService();
                    }
                }, 60);
            }

            document.addEventListener('DOMContentLoaded', function () {
                if (typeof ServiceCode !== 'undefined') ServiceCode = '1';
                if (typeof sessionStorage !== 'undefined') sessionStorage.setItem('ServiceCode', '1');
                if (typeof $('#divService1').trigger === 'function') $('#divService1').trigger('click');
                startLastUpdatedTimer();

                document.addEventListener('click', function (e) {
                    var profileWrap = document.getElementById('userProfileWrap');
                    if (profileWrap && !profileWrap.contains(e.target)) {
                        closeUserProfileDropdown();
                    }
                });

                document.addEventListener('keydown', function (e) {
                    if (e.key === 'Escape') {
                        closeUserProfileDropdown();
                    }
                });
            });

            function roleWiseDashboard() {
                var roleId = parseInt(sessionStorage.getItem("ROLE"), 10);
                if (typeof destroyAllCharts === 'function') destroyAllCharts();

                var allowedIds = ['divTraczo', 'divExecutiveDashboard', 'divCommandCenter', 'divWorkforce', 'divAIModules', 'divPatientExp', 'divPredictive', 'divSLA'];
                if (roleId === 14) allowedIds = ['divTraczo', 'divPatientExp'];
                else if (roleId === 15) allowedIds = ['divTraczo', 'divCommandCenter', 'divAIModules', 'divSLA', 'divPatientExp'];

                $('.home-child-link').each(function () {
                    var target = $(this).attr('data-target-tab');
                    $(this).closest('li').toggle(allowedIds.indexOf(target) > -1);
                });

                var activeTab = document.querySelector('.dashboard-tab.active');
                if (!activeTab || allowedIds.indexOf(activeTab.id) === -1) {
                    var preferredId = (allowedIds.indexOf('divTraczo') > -1) ? 'divTraczo' : allowedIds[0];
                    var requested = sessionStorage.getItem('TraczoTargetTab'); // set by the left menu on other pages
                    sessionStorage.removeItem('TraczoTargetTab');
                    if (allowedIds.indexOf(requested) > -1) preferredId = requested;
                    var fallback = document.getElementById(preferredId);
                    if (fallback) {
                        $('.dashboard-tab').removeClass('active');
                        fallback.classList.add('active');
                        setActiveTab(fallback);
                        activeTab = fallback;
                    }
                }
                if (activeTab) {
                    syncHomeSubmenuActiveState(activeTab.id);
                    syncTopFilterVisibility(activeTab.id);
                }
            }

            function setIndexscreen(fromPorterIcon) {
                var IsUser = $('#chkUserRequest').prop('checked');

                $('#divUserHeaders').css("display", ((IsUser) ? "grid" : "none"));
                $('#divRequestHeaders').css("display", ((IsUser) ? "none" : "block"));
                $('#taskfileters').css("display", ((IsUser) ? "none" : "flex"));
                $('#DivCleaningFilters').css("display", (!IsHaywood) ? "inline-block" : "none");

                if (IsUser) {
                    getPorterStatus('0');
                } else {
                    var divTask = (CProcess == "0") ? "divTotalPercentage" :
                        (CProcess == "2") ? "divPendingPercentage" :
                            (CProcess == "3") ? "divAssignedPercentage" :
                                (CProcess == "4") ? "divInprogressPercentage" :
                                    (CProcess == "6") ? "divCompletedPercentage" :
                                        (CProcess == "7") ? "divCancelledPercentage" :
                                            (CProcess == "8") ? "divPendingOnHoldPercentage" :
                                                (CProcess == "9") ? "divSlaViolationsPercentage" :
                                                    (CProcess == "10") ? "divActiveAlertsPercentage" :
                                                        (CProcess == "11") ? "divSlaViolations2Percentage" :
                                                            (CProcess == "12") ? "divViolationsByDeptPercentage" :
                                                                (CProcess == "100") ? "divPrebookeddPercentage" : "divPendingPercentage";

                    Select(divTask, "");
                    setRequestUsers('Tasks');
                }
            }

            function setServiceUpdates(ServiceCode) {
                var plannerEl = document.getElementById("pageLinkPlanner");
                if (plannerEl) {
                    var isBreakfast = (ServiceCode == "2");
                    var href = isBreakfast ? '../Planner/SheduledBreakfast.aspx' : '../Planner/Planner.aspx';
                    var label = isBreakfast ? 'Shed. Breakfast' : 'Planner';
                    var nextHtml = '<a href="' + href + '"><span class="left-nav-icon"><svg viewBox="0 0 24 24"><rect x="4" y="5" width="16" height="16" rx="2"/><path d="M8 3v4M16 3v4M4 11h16"/></svg></span><span class="left-nav-text">' + label + '</span></a>';
                    patchHtmlInPlace(plannerEl, nextHtml);
                }
                if (callFrom == "Parent")
                    setIndexscreen();
            }

            function setPreBookCat() {
                clearAllCheckBox('ReqCategories');
                ReqCat = '';
            }

            function LoadProcess(RequestStatusID) {
                var divReq = $("#tblRequests");
                LoadTableRequest(RequestStatusID, divReq);
            }

            function ReloadLinks() {
                if (sessionStorage.getItem('ROLE') == null)
                    window.location = "../Login.aspx";
                resetViolationFilterOnReload();
                startLastUpdatedTimer();
                ReloadLinksButton();
            }

            function applyDashboardFontFamily() {
                var fontFamily = "'Plus Jakarta Sans', 'Inter', sans-serif";
                $(':root').css('--dashboard-font-family', fontFamily);
                $('#mainRightPanel, .modal-content, .form-control, button, input, select, textarea').css('font-family', fontFamily);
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

        .switch-button_Occurrence {
            background: var(--brand-blue);
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-radius: var(--border-radius);
            padding: 0 0.5rem;
            gap: .5rem;
            min-height: 2.5rem;
            font-size: 12px;
        }

        .switchOccurrence {
            position: relative;
            display: inline-block;
            width: 50px;
            height: 20px;
            margin-bottom: 0px;
        }

            .switchOccurrence input {
                opacity: 0;
                width: 0;
                height: 0;
            }

        .slideroccurrence {
            position: absolute;
            cursor: pointer;
            inset: 0;
            background-color: #ccc;
            transition: .3s;
        }

            .slideroccurrence:before {
                position: absolute;
                content: "";
                height: 13px;
                width: 13px;
                left: 4px;
                bottom: 4px;
                background-color: white;
                transition: .3s;
            }

        input:checked + .slideroccurrence {
            background-color: #e94234;
        }

            input:checked + .slideroccurrence:before {
                transform: translateX(20px);
            }

        .slideroccurrence.round {
            border-radius: 15px;
        }

            .slideroccurrence.round:before {
                border-radius: 50%;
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
            background-color: white !important;
        }

        .imgIconsb {
            cursor: pointer !important;
            width: 28px !important;
        }

        .LocationList::-webkit-scrollbar {
            width: 13px;
            background-color: white;
        }

        .btnOk {
            color: white !important;
            background-color: var(--brand-blue) !important;
        }

        .btnCancel {
            color: black !important;
            background-color: #f5f5f5 !important;
        }

        legend {
            font-size: 1rem !important;
            color: white;
            font-weight: 600;
            margin-bottom: 1rem;
        }

        fieldset {
            width: 100%;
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

        .SumoSelect > .optWrapper > .options {
            text-align: left !important;
            max-height: 200px;
        }

        .col-md-1 {
            min-width: 135px;
        }

        .LocationList {
            z-index: 100;
            max-height: 455px;
            float: left;
            list-style: none;
            margin-top: -3px;
            padding: 0;
            position: absolute;
            overflow-y: scroll;
            min-width: 435px;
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

        .msgContainer {
            border-bottom: 2px dotted gray;
            background-color: #f1f1f1;
            border-radius: 5px 0px;
            padding: 10px;
            margin: 10px 0;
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

        .mitigation-right {
            float: right;
            font-size: 11px;
            margin-right: 10px;
            font-weight: 600;
            color: white;
            background-color: var(--brand-blue);
            padding: 5px;
            text-decoration: underline;
        }

        .CounterItems {
            font-size: 13px;
            font-weight: bold;
            color: white;
            background-color: var(--brand-blue);
            padding: 5px;
            text-decoration: underline;
        }

        .msgUser {
            font-size: 15pt;
            font-weight: bold;
        }

        .modal-body .form-control {
            background: white !important;
        }

        .profile-link {
            position: relative;
            z-index: 1000;
        }

        #DivPassword {
            position: absolute;
            top: 100%;
            right: 0;
            z-index: 10000 !important;
            background: white;
            border: 1px solid #e0e0e0;
            border-radius: 4px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            min-width: 140px;
            margin-bottom: 50px;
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

        .app-content {
            padding: 14px 18px 20px
        }

        #divRequestHeaders {
            margin-bottom: 10px;
            padding: 8px;
            border-radius: 14px;
            background: #fff;
            border: 1px solid var(--line);
            box-shadow: 0 1px 3px rgba(16,42,54,.06);
            overflow-x: auto;
            overflow-y: hidden
        }

        #mainRightPanel .req-grid {
            display: grid;
            grid-template-columns: repeat(8,minmax(110px,1fr));
            gap: 8px;
            min-width: 0
        }

        #mainRightPanel #divRequestHeaders .req-modern-card {
            display: grid;
            grid-template-columns: auto auto;
            grid-template-areas: "icon value" "title title";
            justify-content: center;
            align-items: center;
            column-gap: 7px;
            row-gap: 3px;
            width: auto !important;
            min-width: 0 !important;
            height: 62px !important;
            margin: 0;
            padding: 8px 10px !important;
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 12px;
            cursor: pointer;
            text-align: center;
            line-height: 1.1;
            box-shadow: 0 1px 3px rgba(16,42,54,.06);
            transition: transform .15s ease,box-shadow .15s ease,border-color .15s ease
        }

            #mainRightPanel #divRequestHeaders .req-modern-card:not(.active):hover {
                transform: translateY(-2px);
                border-color: var(--teal);
                background: #F3FAFC;
                box-shadow: 0 8px 16px rgba(4,71,91,.12)
            }

            #mainRightPanel #divRequestHeaders .req-modern-card.active {
                background: var(--navy);
                border-color: var(--navy);
                box-shadow: 0 8px 18px rgba(4,71,91,.28);
                transform: translateY(-1px)
            }

        #mainRightPanel #divRequestHeaders .req-icon {
            grid-area: icon;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 24px;
            height: 24px;
            border-radius: 8px;
            background: #E3F1F5;
            margin: 0;
            color: var(--navy)
        }

            #mainRightPanel #divRequestHeaders .req-icon svg {
                width: 15px;
                height: 15px;
                fill: none;
                stroke: currentColor;
                stroke-width: 1.9;
                stroke-linecap: round;
                stroke-linejoin: round
            }

        #mainRightPanel #divRequestHeaders .req-value {
            grid-area: value;
            margin: 0;
            color: var(--navy);
            font-size: 17px;
            font-weight: 800;
            line-height: 18px
        }

        #mainRightPanel #divRequestHeaders .req-title {
            grid-area: title;
            margin: 0;
            color: var(--muted);
            font-size: 11px;
            font-weight: 700;
            line-height: 13px;
            letter-spacing: 0;
            text-transform: none;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            max-width: 100%
        }

        #mainRightPanel #divRequestHeaders .req-modern-card.active .req-icon {
            background: rgba(255,255,255,.18)
        }

        #mainRightPanel #divRequestHeaders .req-modern-card.active .req-icon, #mainRightPanel #divRequestHeaders .req-modern-card.active .req-title, #mainRightPanel #divRequestHeaders .req-modern-card.active .req-value {
            color: #fff
        }

        #mainRightPanel #divRequestHeaders .req-sub {
            display: none
        }

        .violation-alert-card {
            display: none !important;
        }

        #mainRightPanel #ddlViolationAlertFilter {
            display: block;
            width: 154px !important;
            min-width: 154px !important;
            max-width: 154px !important;
            height: 34px !important;
            margin: 0;
            padding: 0 8px !important;
            border: 1px solid #C9D6DE !important;
            border-radius: 8px !important;
            background-color: #fff !important;
            color: var(--ink) !important;
            font-size: 12px !important;
            font-weight: 600;
            appearance: auto;
            -webkit-appearance: menulist;
            opacity: 1 !important;
            position: static !important
        }

        @media(max-width:1350px) {
            #mainRightPanel .req-grid {
                grid-template-columns: repeat(4,minmax(120px,1fr))
            }
        }

        @media(max-width:1500px) {
            #mainRightPanel .app-content {
                padding: 12px
            }
        }

        @media(max-width:700px) {
            #mainRightPanel .req-grid {
                grid-template-columns: repeat(2,minmax(110px,1fr))
            }
        }

        #mainRightPanel #ddlPriorityFilter {
            display: block;
            width: 130px !important;
            min-width: 130px !important;
            height: 34px !important;
            margin: 0;
            padding: 0 8px !important;
            border: 1px solid #C9D6DE !important;
            border-radius: 8px !important;
            background-color: #fff !important;
            color: var(--ink) !important;
            font-size: 12px !important;
            font-weight: 600;
            appearance: auto;
            -webkit-appearance: menulist;
            opacity: 1 !important;
            position: static !important
        }

        #mainRightPanel .page-container select#pageSize {
            display: block !important;
            width: 78px !important;
            min-width: 78px;
            height: 32px !important;
            margin: 0;
            padding: 0 6px !important;
            border: 1px solid #C9D6DE !important;
            border-radius: 8px !important;
            background-color: #fff !important;
            background-image: none !important;
            color: var(--ink) !important;
            font-size: 12.5px !important;
            font-weight: 600;
            opacity: 1 !important;
            appearance: auto;
            -webkit-appearance: menulist;
            text-overflow: clip
        }

        #mainRightPanel .user-dept {
            display: none !important
        }

        .ntf-wrapper {
            position: relative
        }

        .ntf-bell {
            position: relative;
            width: 36px;
            height: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid var(--line);
            border-radius: 10px;
            background: #fff;
            color: var(--navy);
            cursor: pointer
        }

            .ntf-bell:hover {
                background: #EEF6F9
            }

            .ntf-bell svg {
                width: 19px;
                height: 19px;
                fill: none;
                stroke: currentColor;
                stroke-width: 1.9;
                stroke-linecap: round;
                stroke-linejoin: round
            }

/*        .ntf-badge {
            position: absolute;
            top: -6px;
            right: -6px;
            min-width: 18px;
            height: 18px;
            padding: 0 5px;
            border-radius: 9px;
            background: #F59E0B;
            color: #102A36;
            font-size: 10px;
            font-weight: 800;
            line-height: 14px;
            text-align: center;
            border: 2px solid #fff;
            display: none;
            box-shadow: 0 2px 4px rgba(245,158,11,.35)
        }*/

.ntf-badge {
    position: absolute;
    top: -6px;
    right: -6px;
    min-width: 18px;
    height: 18px;
    padding: 0 5px;
    border-radius: 9px;
    background: #DC2626;
    color: #FFFFFF;
    font-size: 10px;
    font-weight: 800;
    line-height: 14px;
    text-align: center;
    border: 2px solid #fff;
    display: none;
    box-shadow: 0 2px 4px rgba(220,38,38,.35)
}

            .ntf-badge.show {
                display: block
            }

        .ntf-dropdown {
            position: absolute;
            right: 0;
            top: 46px;
            width: 400px;
            max-height: 500px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0,0,0,.14);
            border: 1px solid rgba(0,0,0,.06);
            display: none;
            z-index: 3000;
            overflow: hidden;
            text-align: left
        }

            .ntf-dropdown.show {
                display: block
            }

            .ntf-dropdown, .ntf-dropdown * {
                font-family: var(--font) !important;
                -webkit-font-smoothing: antialiased
            }

        .ntf-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 14px 18px;
            border-bottom: 1px solid #f3f4f6
        }

            .ntf-header h6 {
                margin: 0;
                font-size: 15px;
                font-weight: 700;
                color: var(--navy)
            }

        .ntf-markall {
            display: flex;
            align-items: center;
            gap: 5px;
            padding: 4px 8px;
            border: 0;
            border-radius: 6px;
            background: none;
            color: #16a34a;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer
        }

            .ntf-markall:hover {
                background: #f0fdf4;
                color: #15803d
            }

            .ntf-markall svg {
                width: 15px;
                height: 15px;
                fill: none;
                stroke: currentColor;
                stroke-width: 2;
                stroke-linecap: round;
                stroke-linejoin: round
            }

        .ntf-list {
            max-height: 400px;
            overflow-y: auto;
            padding: 4px 0
        }

        .ntf-item {
            display: flex;
            gap: 14px;
            align-items: flex-start;
            padding: 14px 18px;
            border-bottom: 1px solid #f9fafb;
            border-left: 3px solid transparent;
            cursor: pointer;
            transition: background .2s,opacity .5s ease,transform .3s ease
        }

            .ntf-item:hover {
                background: #f8fafc
            }

            .ntf-item.unread {
                background: #ECF8F2;
                border-left-color: #16a34a
            }

                .ntf-item.unread .ntf-content h4 {
                    font-weight: 800
                }

                .ntf-item.unread:hover {
                    background: #dcfce7
                }

            .ntf-item.read {
                background: #fff;
                opacity: .65
            }

            .ntf-item.ntf-empty {
                justify-content: center;
                color: #888;
                cursor: default;
                text-align: center
            }

        .ntf-icon {
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0
        }

            .ntf-icon img {
                width: 20px;
                height: 20px;
                object-fit: contain
            }

            .ntf-icon.info img {
                filter: brightness(0) saturate(100%) invert(29%) sepia(94%) saturate(1715%) hue-rotate(205deg)
            }

            .ntf-icon.success img {
                filter: brightness(0) saturate(100%) invert(46%) sepia(89%) saturate(671%) hue-rotate(86deg)
            }

            .ntf-icon.error img {
                filter: brightness(0) saturate(100%) invert(22%) sepia(95%) saturate(2300%) hue-rotate(345deg)
            }

        .ntf-content {
            flex: 1;
            min-width: 0
        }

            .ntf-content h4 {
                margin: 0 0 3px;
                font-size: 13px;
                font-weight: 700;
                color: var(--ink)
            }

            .ntf-content p {
                margin: 0 0 4px;
                font-size: 12px;
                font-weight: 500;
                line-height: 1.45;
                color: var(--muted)
            }

        .ntf-time {
            font-size: 11px;
            font-weight: 600;
            color: #8aa0ad
        }

        .ntf-dot {
            width: 10px;
            height: 10px;
            margin-top: 8px;
            border-radius: 50%;
            background: #16a34a;
            flex-shrink: 0;
            box-shadow: 0 0 8px rgba(22,163,74,.4);
            animation: ntfPulse 2s infinite
        }

        @keyframes ntfPulse {
            0%,100% {
                box-shadow: 0 0 8px rgba(22,163,74,.4)
            }

            50% {
                box-shadow: 0 0 16px rgba(22,163,74,.8)
            }
        }

        .ntf-toast {
            position: fixed;
            top: 10px;
            right: 10px;
            min-width: 420px;
            max-width: 480px;
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 18px;
            border-radius: 14px;
            background: #012d16;
            color: #59f0a5;
            box-shadow: 0 10px 25px rgba(0,0,0,.35);
            transform: translateX(120%);
            opacity: 0;
            transition: transform .35s ease,opacity .35s ease;
            z-index: 99999
        }

            .ntf-toast.show {
                transform: translateX(0);
                opacity: 1
            }

            .ntf-toast i {
                font-size: 22px;
                color: #59f0a5;
                flex-shrink: 0
            }

            .ntf-toast span {
                flex: 1;
                font-size: 14px;
                font-weight: 600;
                line-height: 1.4;
                color: #59f0a5
            }

        @media(max-width:600px) {
            .ntf-dropdown {
                width: 300px;
                right: -60px
            }

            .ntf-toast {
                min-width: 0;
                left: 10px
            }
        }

        #divUserHeaders {
            grid-template-columns: repeat(7,minmax(0,1fr));
            gap: 8px;
            margin: 0 0 14px
        }

            #divUserHeaders .InnerIndexIcon {
                width: auto;
                min-width: 0;
                max-width: none;
                margin: 0;
                padding: 10px;
                background: #fff;
                border: 1px solid var(--line);
                border-radius: 11px;
                cursor: pointer;
                text-align: left
            }

            #divUserHeaders .InnerReqCount {
                font-size: 24px;
                font-weight: 800;
                color: var(--navy)
            }

            #divUserHeaders .InnerReqText {
                margin: 0;
                font-size: 11.5px;
                font-weight: 700;
                color: var(--muted)
            }

        .tabs {
            margin: 0
        }

        .table-wrap {
            padding: 0 !important;
            background: transparent
        }

        .page-container {
            display: flex !important;
            align-items: center;
            justify-content: flex-start;
            gap: 4px;
            margin: 0 0 10px;
            padding: 7px 10px;
            background: #fff;
            border: 1px solid var(--line) !important;
            border-radius: 14px;
            box-shadow: 0 3px 10px rgba(16,42,54,.05);
            flex-wrap: wrap
        }

            .page-container button {
                color: var(--navy)
            }

            .page-container .pgSize, .page-container label {
                font-size: 12.5px;
                font-weight: 600;
                color: var(--muted)
            }

            .page-container select.pgSize {
                height: 32px;
                color: var(--ink)
            }

        .tab-content-wrapper {
            min-height: 320px
        }

        .executive-dashboard, .command-center-dashboard, .workforce-dashboard, .ai-dashboard, .patient-dashboard, .predictive-dashboard, .sla-dashboard {
            padding: 0;
            background: transparent;
            min-height: 0;
            text-align: left
        }

        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(5,minmax(0,1fr));
            gap: 16px;
            margin-bottom: 16px
        }

        .kpi-card {
            position: relative;
            display: flex;
            flex-direction: column;
            gap: 8px;
            min-height: 146px;
            padding: 20px;
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 14px
        }

        .kpi-icon {
            position: absolute;
            top: 18px;
            right: 18px;
            width: 36px;
            height: 36px;
            border-radius: 9px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #E3F1F5;
            color: var(--teal)
        }

            .kpi-icon svg {
                width: 18px;
                height: 18px;
                fill: none;
                stroke: currentColor;
                stroke-width: 1.9;
                stroke-linecap: round;
                stroke-linejoin: round
            }

        .kpi-label {
            font-size: 13px;
            font-weight: 600;
            color: var(--muted);
            padding-right: 44px;
            min-height: 30px
        }

        .kpi-value {
            font-size: 30px;
            font-weight: 800;
            color: var(--navy);
            line-height: 36px
        }

        .kpi-sub {
            font-size: 12px;
            font-weight: 600;
            color: var(--teal)
        }

        .row-top-charts, .row-middle, .row-bottom, .dashboard-grid, .workforce-grid, .ai-grid, .patient-grid, .predictive-grid, .sla-grid {
            display: grid;
            grid-template-columns: repeat(2,minmax(0,1fr));
            gap: 16px;
            margin-bottom: 16px
        }

        .row-middle {
            grid-template-columns: minmax(0,1fr)
        }

        .dashboard-card, .workforce-card, .ai-card, .patient-card, .predictive-card, .sla-card {
            display: flex;
            flex-direction: column;
            min-width: 0;
            padding: 20px 22px;
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 14px
        }

        .dashboard-card {
            height: 390px
        }

        .row-middle .dashboard-card {
            height: 420px
        }

        .row-bottom .dashboard-card {
            height: 494px
        }

        .workforce-card {
            height: 500px
        }

        .engagement-card, .activity-card {
            height: 550px
        }

        .staffing-card {
            height: 480px
        }

        .overtime-card {
            height: auto;
            min-height: 480px
        }

        .ai-card, .patient-card {
            height: 480px
        }

        .predictive-card, .sla-card {
            height: 420px
        }

        .card-header {
            background: transparent;
            border: 0;
            padding: 0;
            margin: 0 0 12px
        }

        .card-title {
            margin: 0;
            font-size: 15px;
            font-weight: 700;
            color: var(--ink);
            line-height: 20px
        }

        .card-subtitle {
            margin: 2px 0 0;
            font-size: 12px;
            color: var(--muted);
            line-height: 17px
        }

        .card-content {
            flex: 1;
            min-height: 0;
            width: 100%;
            position: relative
        }

            .card-content > div[id$="Chart"], .card-content > div[id$="ChartSLA"] {
                width: 100%;
                height: 100%
            }

        .heatmap-container {
            width: 100%;
            height: calc(100% - 40px);
            overflow: auto
        }

        .heatmap-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 4px
        }

            .heatmap-table th, .heatmap-table .day-label {
                font-size: 11px;
                font-weight: 600;
                color: var(--muted);
                text-align: center;
                white-space: nowrap
            }

        .heatmap-cell {
            width: 100%;
            min-width: 22px;
            height: 28px;
            border-radius: 5px
        }

        .heatmap-legend {
            display: flex;
            flex-wrap: wrap;
            gap: 16px;
            min-height: 28px;
            align-items: center
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 7px;
            font-size: 12px;
            color: var(--ink)
        }

        .legend-color {
            display: inline-block;
            width: 13px;
            height: 13px;
            border-radius: 3px;
            flex: 0 0 13px
        }

        .staffing-legend {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 4px;
            width: 100%
        }

        .legend-text {
            flex: 1;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap
        }

        .legend-value {
            font-weight: 700;
            color: var(--navy)
        }

        .dashboard-header {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 10px
        }

        .month-filter select, #deptFilter {
            height: 36px;
            padding: 0 12px;
            border: 1px solid var(--line);
            border-radius: 9px;
            background: #fff;
            color: var(--ink);
            font-size: 13px
        }

        .no-data-message {
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100%;
            color: var(--muted);
            font-size: 13px
        }

        .dash-state {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 14px;
            height: 360px;
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 14px;
            color: var(--muted);
            font-size: 13.5px;
            font-weight: 600;
            text-align: center
        }

        .dash-spinner {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            border: 3px solid #DCE8ED;
            border-top-color: var(--teal);
            animation: spinOnce 1s linear infinite
        }

        @media(max-width:1300px) {
            .kpi-grid {
                grid-template-columns: repeat(3,minmax(0,1fr))
            }
        }

        @media(max-width:1100px) {
            .row-top-charts, .row-bottom, .dashboard-grid, .workforce-grid, .ai-grid, .patient-grid, .predictive-grid, .sla-grid {
                grid-template-columns: minmax(0,1fr)
            }
        }

        .app-content, .tabs, .tab-content, .tab-pane, .table-wrap, #tblRequests, #divRequestHeaders {
            min-width: 0;
            max-width: 100%
        }

        @media(max-width:600px) {
            .top-right, #searchFiltersSection, #taskfileters {
                width: 100%;
                margin-left: 0
            }

            #taskfileters {
                flex-wrap: wrap
            }

                #search_TaskFields, #taskfileters .top-filter-form, #txtSearchTask {
                    width: 100%
                }

            .kpi-grid {
                grid-template-columns: minmax(0,1fr)
            }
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

        #mainRightPanel .traczo-tabs-shell {
            position: relative;
            width: auto;
            margin: 0
        }

        #mainRightPanel .last-updated-pill {
            flex: 0 0 178px;
            width: 178px;
            justify-content: center;
            padding: 0 8px;
            overflow: hidden;
            font-variant-numeric: tabular-nums
        }

        #mainRightPanel #searchFiltersSection {
            display: block !important;
            position: relative;
            width: auto;
            height: auto;
            margin: 0 !important;
            padding: 0;
            opacity: 1;
            visibility: visible
        }

        #mainRightPanel .top-filter-box {
            margin: 0;
            padding: 0;
            border: 0;
            background: transparent;
            width: auto
        }

        #mainRightPanel #taskfileters {
            display: flex !important;
            flex-wrap: wrap;
            align-items: center;
            gap: 6px;
            margin: 0
        }

        #mainRightPanel #search_TaskFields {
            display: block;
            width: 120px !important;
            min-width: 120px !important;
            max-width: 120px !important;
            height: 34px !important;
            margin: 0;
            padding: 0 8px !important;
            border: 1px solid #C9D6DE !important;
            border-radius: 8px !important;
            background-color: #fff !important;
            color: var(--ink) !important;
            font-size: 12px !important;
            font-weight: 600;
            appearance: auto;
            -webkit-appearance: menulist;
            opacity: 1 !important;
            position: static !important
        }

            #mainRightPanel #search_TaskFields option {
                font-size: 13px;
                color: var(--ink);
                background: #fff
            }

        #mainRightPanel #taskfileters .top-filter-search-wrap {
            display: flex;
            width: 185px !important;
            min-width: 185px !important;
            height: 34px;
            margin: 0;
            padding: 0;
            overflow: hidden;
            border: 1px solid #C9D6DE;
            border-radius: 8px;
            background: #fff
        }

            #mainRightPanel #taskfileters .top-filter-search-wrap:focus-within {
                border-color: var(--teal);
                box-shadow: 0 0 0 2px rgba(0,122,154,.15)
            }

        #mainRightPanel .top-filter-form {
            display: flex;
            width: 100%;
            height: 100%;
            margin: 0
        }

        #mainRightPanel #txtSearchTask {
            flex: 1;
            min-width: 0;
            width: auto !important;
            height: 100% !important;
            margin: 0;
            padding: 0 8px !important;
            border: 0 !important;
            border-radius: 0 !important;
            box-shadow: none !important;
            background: #fff !important;
            color: var(--ink) !important;
            font-size: 12px !important
        }

        #mainRightPanel .top-filter-submit {
            position: static !important;
            transform: none !important;
            flex: 0 0 36px;
            width: 36px !important;
            height: 100% !important;
            display: flex !important;
            align-items: center;
            justify-content: center;
            margin: 0;
            padding: 0;
            border: 0;
            border-radius: 0;
            background: var(--navy) !important;
            color: #fff !important;
            opacity: 1 !important;
            visibility: visible !important;
            cursor: pointer
        }

            #mainRightPanel .top-filter-submit svg {
                display: block !important;
                width: 15px !important;
                height: 15px !important;
                stroke: #fff !important;
                fill: none !important
            }

        #mainRightPanel #taskfileters .SumoSelect {
            width: 150px
        }

            #mainRightPanel #taskfileters .SumoSelect > .CaptionCont {
                height: 34px;
                border: 1px solid #C9D6DE;
                border-radius: 8px;
                background: #fff
            }

            #mainRightPanel #taskfileters .SumoSelect > .optWrapper {
                width: 220px;
                text-align: left
            }

                #mainRightPanel #taskfileters .SumoSelect > .optWrapper > .options li label {
                    font-size: 13px !important;
                    white-space: nowrap;
                    overflow: visible
                }

        @media(max-width:900px) {
            #mainRightPanel .app-content {
                padding: 10px
            }

            #mainRightPanel .kpi-grid {
                grid-template-columns: repeat(2,minmax(0,1fr))
            }

            #mainRightPanel #divUserHeaders {
                grid-template-columns: repeat(3,minmax(0,1fr))
            }
        }

        #mainRightPanel .last-updated-pill {
            display: flex;
            align-items: center;
            gap: 6px;
            height: 36px;
            border-radius: 20px;
            background: #E8F5EE;
            color: #17663F;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap
        }

            #mainRightPanel .last-updated-pill i {
                width: 7px;
                height: 7px;
                border-radius: 50%;
                background: #1E8E5A
            }

        #ModalAddTask .reassign-header {
            background: linear-gradient(135deg,#04475B 0%,#007A9A 100%);
            padding: 16px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            border-radius: 14px 14px 0 0
        }

        #ModalAddTask .reassign-header-icon {
            width: 40px;
            height: 40px;
            flex: 0 0 40px;
            border-radius: 11px;
            background: rgba(255,255,255,.18);
            display: flex;
            align-items: center;
            justify-content: center
        }

            #ModalAddTask .reassign-header-icon svg {
                width: 21px;
                height: 21px;
                fill: none;
                stroke: #fff;
                stroke-width: 1.9;
                stroke-linecap: round;
                stroke-linejoin: round
            }

        #ModalAddTask .reassign-close {
            width: 38px;
            height: 38px;
            flex: 0 0 38px;
            padding: 0;
            border: 0;
            border-radius: 50%;
            background: rgba(255,255,255,.2);
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            opacity: 1;
            transition: background .15s ease
        }

            #ModalAddTask .reassign-close:hover {
                background: rgba(255,255,255,.36)
            }

            #ModalAddTask .reassign-close svg {
                width: 18px;
                height: 18px;
                fill: none;
                stroke: #fff;
                stroke-width: 2.5;
                stroke-linecap: round
            }

        #ModalAddTask .reassign-card {
            background: #fff;
            border-radius: 12px;
            padding: 14px;
            border: 1px solid #DCE7EC;
            margin-bottom: 14px
        }

        #ModalAddTask .reassign-card-title {
            font-size: 12px;
            font-weight: 800;
            color: #04475B;
            text-transform: uppercase;
            letter-spacing: .5px
        }

        #ModalAddTask .reassign-pill {
            background: #E3F3F7;
            color: #04475B;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700
        }

        #ModalAddTask #gridPenTask {
            max-height: 360px;
            overflow-y: auto;
            border-radius: 10px;
            border: 1px solid #DCE7EC;
            background: #fff;
            padding: 0
        }

            #ModalAddTask #gridPenTask table {
                width: 100%;
                border-collapse: separate !important;
                border-spacing: 0 !important;
                border: 0 !important;
                background: #fff;
                font-family: var(--font) !important;
                font-size: 13px !important
            }

            #ModalAddTask #gridPenTask th {
                position: sticky;
                top: 0;
                z-index: 2;
                background: #04475B !important;
                color: #fff !important;
                padding: 11px 12px !important;
                border: 0 !important;
                font-family: var(--font) !important;
                font-size: 11.5px !important;
                font-weight: 700 !important;
                text-transform: uppercase;
                letter-spacing: .4px;
                text-align: left
            }

            #ModalAddTask #gridPenTask td {
                padding: 10px 12px !important;
                border: 0 !important;
                border-bottom: 1px solid #E6EEF2 !important;
                background: #fff;
                color: #102A36;
                font-family: var(--font) !important;
                font-size: 13px !important;
                vertical-align: middle
            }

            #ModalAddTask #gridPenTask tr:nth-child(even) td {
                background: #F6FAFB
            }

            #ModalAddTask #gridPenTask tr:hover td {
                background: #E6F4F8
            }

            #ModalAddTask #gridPenTask input[type=checkbox] {
                width: 18px;
                height: 18px;
                accent-color: #007A9A;
                cursor: pointer
            }

            #ModalAddTask #gridPenTask::-webkit-scrollbar {
                width: 8px
            }

            #ModalAddTask #gridPenTask::-webkit-scrollbar-thumb {
                background: #B5CBD4;
                border-radius: 8px
            }

        #ModalAddTask .reassign-select {
            width: 100%;
            height: 42px;
            border-radius: 9px;
            border: 1.5px solid #C9D6DE;
            font-size: 14px;
            font-weight: 600;
            color: #102A36
        }

        #ModalAddTask .reassign-assign-btn {
            height: 42px;
            padding: 0 26px;
            border-radius: 10px;
            background: linear-gradient(135deg,#007A9A 0%,#00A3C4 100%);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            color: #fff;
            font-size: 13px;
            font-weight: 800;
            letter-spacing: .5px;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(0,122,154,.3);
            transition: filter .15s ease,transform .08s ease
        }

            #ModalAddTask .reassign-assign-btn:hover {
                filter: brightness(.94)
            }

            #ModalAddTask .reassign-assign-btn:active {
                transform: translateY(1px)
            }

        #mainRightPanel #tblRequests {
            background: #fff;
            border: 1px solid var(--line) !important;
            border-radius: 14px;
            overflow-x: auto;
            box-shadow: 0 10px 26px rgba(4,71,91,.09)
        }

            #mainRightPanel #tblRequests table {
                display: table !important;
                width: 100% !important;
                min-width: 1320px !important;
                max-width: none !important;
                table-layout: auto !important;
                margin: 0 !important;
                border: 0 !important;
                border-collapse: separate !important;
                border-spacing: 0 !important
            }

            #mainRightPanel #tblRequests thead {
                display: table-header-group !important
            }

            #mainRightPanel #tblRequests tbody {
                display: table-row-group !important
            }

            #mainRightPanel #tblRequests th, #mainRightPanel #tblRequests td {
                padding: 12px 10px !important;
                text-align: left !important
            }

            #mainRightPanel #tblRequests th {
                background: var(--navy) !important;
                color: #fff !important;
                border: 0 !important;
                font-size: 12px !important;
                font-weight: 700 !important;
                white-space: nowrap;
                vertical-align: middle
            }

            #mainRightPanel #tblRequests td, #mainRightPanel #tblRequests tr {
                border-left: 0 !important;
                border-right: 0 !important;
                vertical-align: top;
                border-bottom: 1px solid var(--line) !important
            }

                #mainRightPanel #tblRequests tr:nth-child(even) td {
                    background: #F8FAFB
                }

                #mainRightPanel #tblRequests tr:hover td {
                    background: #EEF6F9
                }

            #mainRightPanel #tblRequests .d50-hide {
                display: none !important
            }

            #mainRightPanel #tblRequests th.d50-c-request, #mainRightPanel #tblRequests td.d50-c-request, #mainRightPanel #tblRequests th.d50-c-kpi, #mainRightPanel #tblRequests td.d50-c-kpi {
                text-align: left !important
            }

            #mainRightPanel #tblRequests th.d50-c-request {
                width: 8%
            }

            #mainRightPanel #tblRequests th.d50-c-status {
                width: 9%
            }

            #mainRightPanel #tblRequests th.d50-c-patient,
            #mainRightPanel #tblRequests th.d50-c-patient-name,
            #mainRightPanel #tblRequests th.d50-c-requested-by {
                width: 10%
            }

            #mainRightPanel #tblRequests th.d50-c-category {
                width: 13%
            }

            #mainRightPanel #tblRequests th.d50-c-from-to {
                width: 11%
            }

            #mainRightPanel #tblRequests th.d50-c-booking {
                width: 9%
            }

            #mainRightPanel #tblRequests th.d50-c-kpi {
                width: 12%
            }

            #mainRightPanel #tblRequests th.d50-c-porter,
            #mainRightPanel #tblRequests th.d50-c-additional-porter {
                width: 10%
            }

            #mainRightPanel #tblRequests th.d50-c-request-remarks {
                width: 15%
            }

            #mainRightPanel #tblRequests th.d50-c-actions {
                width: 5%
            }

            #mainRightPanel #tblRequests td.d50-c-request-remarks {
                min-width: 170px;
                max-width: 220px;
                white-space: normal;
                overflow-wrap: anywhere
            }

            #mainRightPanel #tblRequests .d50-clamp {
                display: -webkit-box;
                -webkit-line-clamp: 3;
                -webkit-box-orient: vertical;
                overflow: hidden
            }

                #mainRightPanel #tblRequests .d50-clamp.is-open {
                    display: block
                }

            #mainRightPanel #tblRequests .d50-more {
                margin-top: 8px;
                padding: 4px 12px;
                border: 0;
                border-radius: 20px;
                background: #E3F1F5;
                color: var(--navy);
                font-size: 12px;
                font-weight: 700;
                cursor: pointer
            }

            #mainRightPanel #tblRequests .d50-act {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                width: 38px;
                height: 38px;
                padding: 0;
                border: 1px solid var(--line);
                border-radius: 10px;
                background: #fff;
                color: var(--navy);
                cursor: pointer
            }

                #mainRightPanel #tblRequests .d50-act:hover, #mainRightPanel #tblRequests .d50-act[aria-expanded="true"] {
                    background: #E3F1F5;
                    border-color: var(--teal);
                    color: var(--teal)
                }

        .d50-act svg, .d50-menu svg {
            width: 19px;
            height: 19px;
            fill: none;
            stroke: currentColor;
            stroke-width: 1.9;
            stroke-linecap: round;
            stroke-linejoin: round
        }

        .d50-menu {
            display: none;
            position: fixed;
            z-index: 100000;
            width: 212px;
            max-height: 80vh;
            overflow-y: auto;
            padding: 8px;
            background: #fff;
            border: 1px solid #E1E8ED;
            border-radius: 16px;
            box-shadow: 0 20px 48px rgba(4,40,55,.2);
            font-family: var(--font);
            text-align: left
        }

            .d50-menu.is-open {
                display: block
            }

        .d50-menu-title {
            padding: 5px 10px 9px;
            margin-bottom: 5px;
            border-bottom: 1px solid #E1E8ED;
            color: #5F7484;
            font-size: 10.5px;
            font-weight: 800;
            letter-spacing: .8px;
            text-transform: uppercase
        }

        .d50-item {
            display: flex;
            align-items: center;
            gap: 11px;
            width: 100%;
            padding: 7px 8px;
            border: 0;
            border-radius: 10px;
            background: transparent;
            color: #102A36;
            font-family: var(--font);
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            text-align: left
        }

            .d50-item:hover {
                background: #EEF6F9
            }

            .d50-item:disabled {
                opacity: .45;
                cursor: default
            }

            .d50-item i {
                display: flex;
                align-items: center;
                justify-content: center;
                width: 32px;
                height: 32px;
                border-radius: 9px;
                background: #E3F1F5;
                color: #04475B;
                font-style: normal
            }

            .d50-item[data-tone="warn"] i {
                background: #FFF3E0;
                color: #C66A00
            }

            .d50-item[data-tone="danger"] i {
                background: #FDECEC;
                color: #C62828
            }

            .d50-item[data-tone="danger"] {
                color: #B42323
            }

            .d50-item[data-tone="ok"] i {
                background: #E7F6EC;
                color: #1B7F45
            }

        #mainRightPanel .tabs, #mainRightPanel .tab-content, #mainRightPanel .tab-pane, #mainRightPanel .table-wrap {
            border: 0 !important;
            box-shadow: none !important
        }

        #mainRightPanel #tblRequests td.d50-c-status {
            min-width: 132px
        }

            #mainRightPanel #tblRequests td.d50-c-status * {
                white-space: nowrap !important;
                word-break: normal !important;
                overflow-wrap: normal !important
            }

            #mainRightPanel #tblRequests td.d50-c-status .d50-pill {
                display: inline-flex !important;
                align-items: center;
                justify-content: center;
                gap: 6px;
                width: auto !important;
                min-width: 104px;
                max-width: none !important;
                height: auto !important;
                padding: 6px 12px !important;
                border-radius: 20px !important;
                line-height: 16px !important;
                overflow: visible !important
            }

                #mainRightPanel #tblRequests td.d50-c-status .d50-pill:before {
                    content: "";
                    width: 6px;
                    height: 6px;
                    flex: 0 0 6px;
                    border-radius: 50%;
                    background: currentColor
                }

        #mainRightPanel #tblRequests tbody td {
            transition: background .15s ease
        }

        #mainRightPanel #tblRequests td.d50-c-porter {
            white-space: nowrap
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

        .tz-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            min-width: 104px;
            height: 42px;
            padding: 0 22px;
            border: 0;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            letter-spacing: .3px;
            color: #fff;
            cursor: pointer;
            text-decoration: none;
            white-space: nowrap;
            line-height: 1;
            transition: filter .15s ease,transform .08s ease
        }

            .tz-btn:hover {
                filter: brightness(.93)
            }

            .tz-btn:active {
                transform: translateY(1px)
            }

            .tz-btn.tz-btn-start {
                background: #007A9A
            }

            .tz-btn.tz-btn-complete {
                background: #16A34A
            }

            .tz-btn.tz-btn-hold {
                background: #D97706
            }

            .tz-btn.tz-btn-release {
                background: #0EA5E9
            }

            .tz-btn.tz-btn-cancel {
                background: #DC2626
            }

            .tz-btn.tz-btn-assign {
                background: linear-gradient(135deg,#007A9A 0%,#00A3C4 100%)
            }

        #btnReqSubmit {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            width: 100%;
            height: 42px;
            padding: 0 16px;
            border: 0;
            border-radius: 10px;
            background: var(--amber);
            color: #102A36;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: background .15s ease
        }

            #btnReqSubmit:hover {
                background: #FFC93C
            }

            #btnReqSubmit img {
                width: 16px;
                height: 16px;
                object-fit: contain
            }

        .tz-hide {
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
    </style>
</head>

<body>
    <form runat="server">
        <asp:HiddenField ID="HFCancelReqID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFCancelReqNB" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFCancelCatID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFCancelMUIndex" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFOnHoldReqID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFOnHoldReqNB" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFOnHoldPorterID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFOnHoldMUIndex" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFSCReqID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFSCReqNB" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFSCMUIndex" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFCatID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFERID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFERNO" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFStatusID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFCryptoKey" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFCryptoIv" runat="server" ClientIDMode="Static" />
        <input type="hidden" id="HFCancelPorterID" />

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
                        <source src="/videos/AdminTutorial-A.mp4" type="video/mp4">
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
                            setTimeout(function () { video.play().catch(function () { }); }, 50);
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
                    popup.addEventListener("click", function (e) { if (e.target === popup) closeTutorial(); });
                    document.addEventListener("keydown", function (e) {
                        if (e.key === "Escape" && popup.style.display === "flex") closeTutorial();
                    });
                }
                if (document.readyState === "loading") {
                    document.addEventListener("DOMContentLoaded", initTutorialPopup);
                } else {
                    initTutorialPopup();
                }
            })();
        </script>

        <telerik:RadScriptManager ID="RadScriptManager" runat="server"></telerik:RadScriptManager>

        <div class="lang-menu" style="visibility: hidden">
            <a class="select-language" href="index-thai.html">Thai</a>
        </div>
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
                                        <li class="left-nav-item is-active is-open" id="homeNavItem">
                                            <div class="left-nav-row" onclick="handleHomeMenuClick(event);">
                                                <span class="left-nav-icon">
                                                    <img src="../images/home.png" alt="Home"></span>
                                                <span class="left-nav-text">Home</span>
                                                <span class="left-nav-chevron is-rotated" id="homeExpandArrow">
                                                    <img src="../images/right-arrow.png" alt=""></span>
                                            </div>
                                            <ul id="homeChildDashboardsList" class="left-nav-children is-open">
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divExecutiveDashboard" onclick="setActiveTab(document.getElementById('divExecutiveDashboard'));">Executive / Operations</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divCommandCenter" onclick="setActiveTab(document.getElementById('divCommandCenter'));">Department Command</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divWorkforce" onclick="setActiveTab(document.getElementById('divWorkforce'));">Workforce Optimization</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divAIModules" onclick="setActiveTab(document.getElementById('divAIModules'));">AI Modules</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divPatientExp" onclick="setActiveTab(document.getElementById('divPatientExp'));">Patient Experience</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divPredictive" onclick="setActiveTab(document.getElementById('divPredictive'));">Predictive Demand</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link" data-target-tab="divSLA" onclick="setActiveTab(document.getElementById('divSLA'));">SLA &amp; Compliance</button>
                                                </li>
                                                <li>
                                                    <button type="button" class="home-child-link is-active" data-target-tab="divTraczo" onclick="setActiveTab(document.getElementById('divTraczo'));">Dial 50 Tasks</button>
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
                                <div id="traczoTabsShell" class="traczo-tabs-shell">
                                    <div id="allDashboardTabsRow" style="display: none;">
                                        <div class="dashboard-tab" id="divExecutiveDashboard" onclick="setActiveTab(this)"></div>
                                        <div class="dashboard-tab" id="divCommandCenter" onclick="setActiveTab(this)"></div>
                                        <div class="dashboard-tab" id="divWorkforce" onclick="setActiveTab(this)"></div>
                                        <div class="dashboard-tab" id="divAIModules" onclick="setActiveTab(this)"></div>
                                        <div class="dashboard-tab" id="divPatientExp" onclick="setActiveTab(this)"></div>
                                        <div class="dashboard-tab" id="divSLA" onclick="setActiveTab(this)"></div>
                                        <div class="dashboard-tab" id="divTraczo" onclick="setActiveTab(this)"></div>
                                    </div>
                                </div>
                                <div>
                                    <div class="crumb">Dashboards / <b id="crumbTitle">Dial 50 Tasks</b></div>
                                    <h1 id="dashboardMainTitle">
                                        <span id="dashboardTitleText">Dial 50 Tasks</span>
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
                                <div class="last-updated-pill"><i></i><span>Updated</span><span id="lastUpdatedSpan">just now</span></div>
                                <div class="ntf-wrapper">
                                    <div class="ntf-bell" id="ntfBell" title="Notifications">
                                        <svg viewBox="0 0 24 24">
                                            <path d="M18 16v-5a6 6 0 0 0-12 0v5l-2 2h16zM10 21h4" />
                                        </svg>
                                        <span class="ntf-badge" id="ntfCount">0</span>
                                    </div>
                                    <div class="ntf-dropdown" id="ntfDropdown">
                                        <div class="ntf-header">
                                            <h6>Notifications</h6>
                                            <button type="button" class="ntf-markall" id="ntfMarkAll">
                                                <svg viewBox="0 0 24 24">
                                                    <path d="M2 12l5 5L18 6M12 17l1 1L22 7" />
                                                </svg>
                                                Mark all as read
                                            </button>
                                        </div>
                                        <div class="ntf-list" id="ntfList">
                                            <div class="ntf-item ntf-empty">Loading...</div>
                                        </div>
                                    </div>
                                </div>
                                <div class="refresh-button" onclick="this.classList.remove('refresh-spinning'); void this.offsetWidth; this.classList.add('refresh-spinning'); RefreshTasks();" title="Refresh Dashboard"><span>&#8635;</span></div>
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
                            <div id="divRequestHeaders">
                                <div class="req-grid">
                                    <div class="req-modern-card" id="divTotalPercentage" onclick="Select(&quot;divTotalPercentage&quot;,&quot;TOTAL&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <path d="M4 6h16M4 12h16M4 18h16" />
                                            </svg>
                                        </div>
                                        <div class="req-title">Total</div>
                                        <div class="req-value" id="countTotalCount">00</div>
                                        <div class="req-sub">All requests</div>
                                    </div>
                                    <div class="req-modern-card active SelectIndexIcon" id="divPendingPercentage" onclick="Select(&quot;divPendingPercentage&quot;,&quot;PENDING&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <circle cx="12" cy="12" r="9" />
                                                <path d="M12 7v5l3 2" />
                                            </svg>
                                        </div>
                                        <div class="req-title">Pending</div>
                                        <div class="req-value" id="countPendingCount">00</div>
                                        <div class="req-sub">Needs attention</div>
                                    </div>
                                    <div class="req-modern-card" id="divAssignedPercentage" onclick="Select(&quot;divAssignedPercentage&quot;,&quot;ASSIGNED&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <circle cx="9" cy="8" r="3.5" />
                                                <path d="M3 20c0-3.500 2.700-6 6-6s6 2.500 6 6M16 11l2 2 4-4" />
                                            </svg>
                                        </div>
                                        <div class="req-title">Assigned</div>
                                        <div class="req-value" id="countAssignedCount">00</div>
                                        <div class="req-sub">In progress</div>
                                    </div>
                                    <div class="req-modern-card" id="divInprogressPercentage" onclick="Select(&quot;divInprogressPercentage&quot;,&quot;INPROGRESS&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <path d="M21 12a9 9 0 1 1-3-6.700M21 4v5h-5" />
                                            </svg>
                                        </div>
                                        <div class="req-title">In Progress</div>
                                        <div class="req-value" id="countInprogressCount">00</div>
                                        <div class="req-sub">Ongoing</div>
                                    </div>
                                    <div class="req-modern-card" id="divCompletedPercentage" onclick="Select(&quot;divCompletedPercentage&quot;,&quot;COMPLETED&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <circle cx="12" cy="12" r="9" />
                                                <path d="M8 12l3 3 5-6" />
                                            </svg>
                                        </div>
                                        <div class="req-title">Completed</div>
                                        <div class="req-value" id="countCompletedCount">00</div>
                                        <div class="req-sub">Finished</div>
                                    </div>
                                    <div class="req-modern-card" id="divPendingOnHoldPercentage" onclick="Select(&quot;divPendingOnHoldPercentage&quot;,&quot;ONHOLD&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <circle cx="12" cy="12" r="9" />
                                                <path d="M10 9v6M14 9v6" />
                                            </svg>
                                        </div>
                                        <div class="req-title">On Hold</div>
                                        <div class="req-value" id="countPendingOnHoldCount">00</div>
                                        <div class="req-sub">Paused</div>
                                    </div>
                                    <div class="req-modern-card" id="divPrebookeddPercentage" onclick="Select(&quot;divPrebookeddPercentage&quot;,&quot;PREBOOKED&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <rect x="4" y="5" width="16" height="16" rx="2" />
                                                <path d="M8 3v4M16 3v4M4 11h16" />
                                            </svg>
                                        </div>
                                        <div class="req-title">Pre-Booked</div>
                                        <div class="req-value" id="countPreBookedCount">00</div>
                                        <div class="req-sub">Scheduled</div>
                                    </div>
                                    <div class="req-modern-card" id="divCancelledPercentage" onclick="Select(&quot;divCancelledPercentage&quot;,&quot;CANCELLED&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <circle cx="12" cy="12" r="9" />
                                                <path d="M9 9l6 6M15 9l-6 6" />
                                            </svg>
                                        </div>
                                        <div class="req-title">Cancelled</div>
                                        <div class="req-value" id="countCancelledCount">00</div>
                                        <div class="req-sub">Stopped</div>
                                    </div>
                                    <div class="req-modern-card violation-alert-card" id="divSlaViolationsPercentage" onclick="Select(&quot;divSlaViolationsPercentage&quot;,&quot;SLA_VIOLATIONS&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <path d="M12 3l8 3v5c0 5-3.500 8.500-8 10-4.500-1.500-8-5-8-10V6z" />
                                                <path d="M12 8v4M12 15h.01" />
                                            </svg>
                                        </div>
                                        <div class="req-title">SLA Violations</div>
                                        <div class="req-value" id="countSlaViolationsCount">00</div>
                                        <div class="req-sub">Breached</div>
                                    </div>
                                    <div class="req-modern-card violation-alert-card" id="divActiveAlertsPercentage" onclick="Select(&quot;divActiveAlertsPercentage&quot;,&quot;ACTIVE_ALERTS&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <path d="M18 16v-5a6 6 0 0 0-12 0v5l-2 2h16zM10 21h4" />
                                            </svg>
                                        </div>
                                        <div class="req-title">Active Alerts</div>
                                        <div class="req-value" id="countActiveAlertsCount">00</div>
                                        <div class="req-sub">Critical</div>
                                    </div>
                                    <div class="req-modern-card violation-alert-card" id="divSlaViolations2Percentage" onclick="Select(&quot;divSlaViolations2Percentage&quot;,&quot;COMPLAINTS&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <path d="M21 12a8 8 0 0 1-11.500 7.200L3 21l1.800-5.500A8 8 0 1 1 21 12z" />
                                            </svg>
                                        </div>
                                        <div class="req-title">Complaints</div>
                                        <div class="req-value" id="countComplaintsCount">00</div>
                                        <div class="req-sub">By Priority</div>
                                    </div>
                                    <div class="req-modern-card violation-alert-card" id="divViolationsByDeptPercentage" onclick="Select(&quot;divViolationsByDeptPercentage&quot;,&quot;VIOLATIONS_BY_DEPT&quot;);">
                                        <div class="req-icon">
                                            <svg viewBox="0 0 24 24">
                                                <path d="M4 21V5l8-2 8 2v16M9 9h2M13 9h2M9 13h2M13 13h2M10 21v-4h4v4" />
                                            </svg>
                                        </div>
                                        <div class="req-title">Dept Violations</div>
                                        <div class="req-value" id="countSlaViolationsByDeptCount">00</div>
                                        <div class="req-sub">Intelligence</div>
                                    </div>
                                </div>
                            </div>

                            <div class="row" id="divUserHeaders" style="display: none;">
                                <div class="InnerIndexIcon col-md-1" id="divOnDuty" onclick="getPorterStatus('0','divOnDuty');">
                                    <div class="InnerReqCountContainer"><span class="InnerReqCount" id="countOnDutyCount">00</span></div>
                                    <p class="InnerReqText">ON-DUTY</p>
                                </div>
                                <div class="InnerIndexIcon col-md-1" id="divBusy" onclick="getPorterStatus('1','divBusy');">
                                    <div class="InnerReqCountContainer"><span class="InnerReqCount" id="countBusyCount">00</span></div>
                                    <p class="InnerReqText">BUSY</p>
                                </div>
                                <div class="InnerIndexIcon col-md-1" id="divIdle" onclick="getPorterStatus('2','divIdle');">
                                    <div class="InnerReqCountContainer"><span class="InnerReqCount" id="countIdleCount">00</span></div>
                                    <p class="InnerReqText">IDLE</p>
                                </div>
                                <div class="InnerIndexIcon col-md-1" id="divOnBreak" onclick="getPorterStatus('3','divOnBreak');">
                                    <div class="InnerReqCountContainer"><span class="InnerReqCount" id="countOnBreakCount">00</span></div>
                                    <p class="InnerReqText">ON BREAK</p>
                                </div>
                                <div class="InnerIndexIcon col-md-1" id="divMaxTask" onclick="getPorterStatus('4','divMaxTask');">
                                    <div class="InnerReqCountContainer"><span class="InnerReqCount" id="MaxTasks">00</span></div>
                                    <p class="InnerReqText">MAX TASKS</p>
                                </div>
                                <div class="InnerIndexIcon col-md-1" id="divMinTask" onclick="getPorterStatus('5','divMinTask');">
                                    <div class="InnerReqCountContainer"><span class="InnerReqCount" id="MinTasks">00</span></div>
                                    <p class="InnerReqText">MIN TASKS</p>
                                </div>
                                <div class="InnerIndexIcon col-md-1" id="divAvgCount" onclick="getPorterStatus('6','divAvgCount');" style="display: none;">
                                    <div class="InnerReqCountContainer"><span class="InnerReqCount" id="AvgTasks">00</span></div>
                                    <p class="InnerReqText">AVERAGE</p>
                                </div>
                            </div>

                            <div class="tab-content-wrapper">
                                <div id="EscalationChart" style="width: 100%; min-height: 320px;"></div>
                            </div>

                            <div class="tabs mt-1">
                                <ul class="nav nav-tabs" id="myTab" role="tablist" style="display: none;">
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link active" id="tasks-tab" data-bs-toggle="tab" data-bs-target="#tasks" type="button" role="tab">Tasks</button>
                                    </li>
                                    <li class="nav-item" role="presentation">
                                        <button class="nav-link" id="users-tab" data-bs-toggle="tab" data-bs-target="#users" type="button" role="tab" onclick="getPorterStatus('0');">Users</button>
                                    </li>
                                </ul>

                                <div class="tab-content" id="myTabContent" align="center">
                                    <div class="tab-pane fade show active" id="tasks" role="tabpanel" aria-labelledby="tasks-tab">
                                        <div class="table-wrap" style="max-width: 100%;">
                                            <div class="row">
                                                <div class="col-sm-12">
                                                    <div class="page-container" style="display: flex;">
                                                        <button class="first-page" style="padding: 0px;" onclick="handleButton(this); return false;" disabled><i class="fas fa-angle-double-left"></i></button>
                                                        <button class="prev-page" style="padding: 0px;" onclick="handleButton(this); return false;" disabled><i class="fas fa-angle-left"></i></button>
                                                        <div id="pagination"></div>
                                                        <button class="next-page" style="padding: 0px;" onclick="handleButton(this); return false;" disabled><i class="fas fa-angle-right"></i></button>
                                                        <button class="last-page" style="padding: 0px;" onclick="handleButton(this); return false;" disabled><i class="fas fa-angle-double-right"></i></button>
                                                        <div class="form-group d-flex align-items-center">
                                                            <label for="pageSize" class="pgSize" style="margin: 4px 10px 4px 18px;">Rows per page</label>
                                                            <select id="pageSize" name="pageSize" class="form-control pgSize" style="width: 78px;" onchange="changeGridSize(this);">
                                                                <option value="10">10</option>
                                                                <option value="11">11</option>
                                                                <option value="12">12</option>
                                                                <option value="13">13</option>
                                                                <option value="14">14</option>
                                                                <option value="15">15</option>
                                                                <option value="16">16</option>
                                                                <option value="17">17</option>
                                                                <option value="18">18</option>
                                                                <option value="19">19</option>
                                                                <option value="20">20</option>
                                                            </select>
                                                        </div>
                                                        <div class="ms-auto d-flex align-items-center gap-2 flex-wrap" id="pagerRightControls">
                                                            <div class="top-inline-filter" id="searchFiltersSection">
                                                                <div class="top-filter-box">
                                                                    <div id="taskfileters" class="top-filter-row">
                                                                        <select id="ddlViolationAlertFilter" class="form-control top-filter-select" onchange="handleViolationAlertFilterChange(this);">
                                                                            <option value="ALL_TASKS">All Tasks</option>
                                                                            <option value="SLA_VIOLATIONS">SLA Violations</option>
                                                                            <option value="ACTIVE_ALERTS">Active Alerts</option>
                                                                            <option value="COMPLAINTS">Complaints</option>
                                                                            <option value="VIOLATIONS_BY_DEPT">Dept Violations</option>
                                                                        </select>
                                                                        <select id="ddlPriorityFilter" tabindex="2" class="form-control top-filter-select">
                                                                            <option value="">All Priorities</option>
                                                                            <option value="Low">Low</option>
                                                                            <option value="Medium">Medium</option>
                                                                            <option value="High">High</option>
                                                                            <option value="Critical">Critical</option>
                                                                        </select>
                                                                        <select name="selectFloor" id="search_TaskFields" tabindex="1" class="form-control top-filter-select">
                                                                            <option value="R.REQUESTID" selected>REQ #</option>
                                                                            <option value="REQUESTORNAME">Requested By</option>
                                                                            <option value="PATIENTNAME">Patient Name</option>
                                                                            <option value="CM.CATEGORYNAME">Task Type</option>
                                                                            <option value="L.ZONENAME">From Location</option>
                                                                            <option value="D.ZONENAME">To Location</option>
                                                                            <option value="CONTACTNO">Contact No</option>
                                                                            <option value="PM.USERNAME">Porter Name</option>
                                                                        </select>
                                                                        <div class="top-filter-search-wrap">
                                                                            <div class="top-filter-form">
                                                                                <input type="search" maxlength="30" autocomplete="off webauthn" id="txtSearchTask" class="form-control top-filter-input" placeholder="Search tasks...">
                                                                                <button type="button" onclick="executeTaskFilterSearch();" class="top-filter-submit" title="Search" aria-label="Search">
                                                                                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                                                                                        <circle cx="11" cy="11" r="8"></circle>
                                                                                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                                                                                    </svg>
                                                                                </button>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <button type="button" id="btnAddTaskTop" onclick="setNewTask();" class="btn-add-task-top" title="Add Task">
                                                                <span>+ Add Task</span>
                                                            </button>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="table-responsive" id="tblRequests" style="max-width: 100%; display: none;"></div>
                                        </div>
                                    </div>

                                    <div class="tab-pane fade" id="users" role="tabpanel" aria-labelledby="users-tab">
                                        <div class="table-wrap">
                                            <div class="table-responsive" id="tblUsers" style="max-width: 100%;"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <div class="loaderElement" style="display: none">
            <div class="loader-spinner"></div>
        </div>

        <div class="modal fade" id="ModalChangepwd" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down">
                <div class="modal-content">
                    <div class="modal-header">
                        <h6 class="modal-title"><span id="canReqIDpwd"></span>&nbsp;&nbsp;CHANGE PASSWORD</h6>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg">
                        </button>
                    </div>
                    <div id="Div2pwd" align="center" style="overflow-y: auto;">
                        <div id="CancelReasonContentpwd" class="Content" style="min-height: 320px">
                            <div id="DivCPContent" class="ContentCP" align="center" style="margin-top: 25px;">
                                <table class="Custfont" style="min-width: 350px; min-height: 160px; font-size: 14px; font-weight: 500;" cellpadding="5" cellspacing="5">
                                    <tr>
                                        <td>Current Password</td>
                                        <td align="center">
                                            <asp:TextBox ID="TxtCurPassword" runat="server" Width="180px" class="txtpwd" ClientIDMode="Static" Style="border: 1px solid #ded6d6 !important; margin-bottom: 0px !important; padding-left: 5px" TextMode="Password"></asp:TextBox>
                                            <asp:Label ID="ErCurrent" runat="server" Text="*" ForeColor="Red" Font-Size="Medium" ClientIDMode="Static" CssClass="Custfont" Style="visibility: hidden"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>New Password</td>
                                        <td align="center">
                                            <asp:TextBox ID="TxtPassword" runat="server" Width="180px" class="txtpwd" ClientIDMode="Static" Style="border: 1px solid #ded6d6 !important; margin-bottom: 0px !important; padding-left: 5px" TextMode="Password"></asp:TextBox>
                                            <asp:Label ID="ErPassword" runat="server" Text="*" ForeColor="Red" Font-Size="Medium" ClientIDMode="Static" CssClass="Custfont" Style="visibility: hidden"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>Confirm Password</td>
                                        <td align="center">
                                            <asp:TextBox ID="TxtConfirmPassword" runat="server" Width="180px" class="txtpwd" ClientIDMode="Static" Style="border: 1px solid #ded6d6 !important; margin-bottom: 0px !important; padding-left: 5px" TextMode="Password"></asp:TextBox>
                                            <asp:Label ID="ErCPassword" runat="server" Text="*" ForeColor="Red" Font-Size="Medium" ClientIDMode="Static" CssClass="Custfont" Style="visibility: hidden"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" align="right">
                                            <div class="export-link" onclick="ValidatePassword()">
                                                <a href="#" class="btn btn-secondary">
                                                    <img src="../images/memo.png" alt="Change">
                                                    Change</a>
                                            </div>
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
                                    <p id="splChar" class="invalid">A special character [!@#$%^&amp;*()\-+.] letter</p>
                                    <p id="number" class="invalid">A number</p>
                                    <p id="length" class="invalid">Minimum 6 characters</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="reportsModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="reportsModalLabel">Generate New Report</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body">
                        <form>
                            <div class="row">
                                <div class="col-md-12 mb-3">
                                    <label for="select-format">Choose Format</label>
                                    <select name="select-format" id="select-format" class="form-control selectFormat sumoSelect">
                                        <option selected>Select Format</option>
                                        <option value="PDF">PDF</option>
                                        <option value="Excel">Excel</option>
                                    </select>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="since-date">Since</label>
                                    <input type="date" id="since-date" class="form-control">
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="to-date">To</label>
                                    <input type="date" id="to-date" class="form-control">
                                </div>
                                <div class="col-md-12 d-flex justify-content-end">
                                    <button type="button" class="btn btn-outline me-3" data-bs-dismiss="modal">
                                        <img src="../images/multiply.svg">
                                        Cancel</button>
                                    <input type="submit" value="Generate" class="btn btn-secondary">
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalImage" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md" style="min-width: 600px;">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <img id="imgAckHead" src="../images/Photo.png" alt="Logs" style="width: 35px;" />&nbsp;
                            <span style="font-size: 16px;"><span id="spanReqID"></span><span id="spanAckHead"></span></span>
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body" style="height: 450px;" align="center">
                        <div class="polaroid">
                            <img id="ImgACK" alt="ACK" style="width: 100%; height: 380px" />
                            <div class="container">
                                <p id="ACK_ON"></p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade addTask" id="addTask" data-backdrop="static" tabindex="-1" aria-hidden="true">
            <button type="button" class="floating btn-close" data-bs-dismiss="modal" aria-label="Close">
                <img src="../images/close-white.svg">
            </button>
            <div class="modal-dialog modal-xxl">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="d-flex justify-content-between">
                            <div class="form-wrap me-4">
                                <div class="align-items-center justify-content-between mb-4">
                                    <div class="addtask-header row">
                                        <div class="col-md-6">
                                            <h5><span id="TaskHeader"></span></h5>
                                        </div>
                                        <div class="col-md-6 text-with-btn">
                                            <h5><span id="ReqUserLogin"></span></h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">
                                                <img src="../images/close-white.svg"></button>
                                        </div>
                                    </div>
                                </div>

                                <div class="navigation-tabs-wrapper-modal mb-0 p-0" style="display: none">
                                    <div class="services-button-modal">
                                        <label>Services</label>
                                    </div>
                                    <div class="services-tabs-wrapper-modal">
                                        <div class="services-btn-icon-modal" data-color="rgb(255, 116, 0)" id="divRService1">
                                            <img src="../images/porter-icon.svg" /><span>Porter</span>
                                        </div>
                                        <div class="services-btn-icon-modal" data-color="rgb(12, 188, 139)" id="divRService2">
                                            <img src="../images/cater-icon.svg" /><span>Cater</span>
                                        </div>
                                        <div class="services-btn-icon-modal" data-color="rgb(110, 48, 243)" id="divRService3">
                                            <img src="../images/clean-icon.svg" /><span>Clean</span>
                                        </div>
                                        <div class="services-btn-icon-modal" data-color="rgb(255, 87, 51)" id="divRService4">
                                            <img src="../images/pest-icon.svg" /><span>Feedback</span>
                                        </div>
                                        <div class="services-btn-icon-modal" data-color="rgb(255, 87, 51)" id="divRService5">
                                            <img src="../images/security-icon.svg" /><span>Security</span>
                                        </div>
                                    </div>
                                </div>

                                <form id="formRequest">
                                    <div class="row">
                                        <div class="col-md-12" id="divReqDate">
                                            <div class="mb-3">
                                                <h5 style="width: 700px; font-size: 20px;"><span id="spanRequestDate"></span></h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-12 d-flex justify-content-end align-items-center gap-2" id="DivPrebookSlider">
                                            <label class="mb-0" style="padding-left: 10px; font-size: 18px; font-weight: bold;">PRE-BOOK</label>
                                            <label class="switch">
                                                <input type="checkbox" id="chkPreBook"><span class="slider round"></span></label>
                                        </div>
                                        <div class="col-md-6" id="containerDate" style="display: none">
                                            <div class="mb-3">
                                                <label for="txtReqdate">Date</label><input type="date" id="txtReqdate" class="form-control">
                                            </div>
                                        </div>
                                        <div class="col-md-6" id="containerTime" style="display: none">
                                            <div class="mb-3">
                                                <label for="txtReqTime">Time</label><input type="time" id="txtReqTime" class="form-control">
                                            </div>
                                        </div>
                                        <div class="col-md-6" id="containerFrom">
                                            <div class="mb-3">
                                                <label id="lblFrom">From</label>
                                                <textarea maxlength="50" name="txtFromLoc" rows="1" class="form-control" placeholder="-- Select --" id="txtFromLoc" style="padding: 15px; height: 50px; resize: none; overflow: hidden;"></textarea>
                                                <div id="suggesstionFrom" class="col-md-6"></div>
                                            </div>
                                        </div>
                                        <div class="col-md-6" id="containerTo">
                                            <div class="mb-3">
                                                <label id="lblTo">To</label>
                                                <textarea maxlength="50" name="txtToLoc" rows="1" class="form-control" placeholder="-- Select --" id="txtToLoc" style="padding: 15px; height: 50px; resize: none; overflow: hidden;"></textarea>
                                                <div id="suggesstionTo" class="col-md-6"></div>
                                            </div>
                                        </div>
                                        <div class="col-md-12" id="containerCat" style="background-color: #EEF5F8; padding: 20px 20px 10px 20px; margin-top: 15px; min-height: 260px; border: 1px solid #D5E4EA; border-radius: 14px;">
                                            <div class="row mb-2 align-items-center search-bar-modal justify-content-between" style="padding: 10px;">
                                                <div class="col-md-2">
                                                    <label>Task Type</label>
                                                </div>
                                                <div class="col-md-6">
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="21" viewBox="0 0 20 21" fill="none">
                                                        <path d="M9.58342 18.625C4.87508 18.625 1.04175 14.7917 1.04175 10.0833C1.04175 5.37501 4.87508 1.54167 9.58342 1.54167C14.2917 1.54167 18.1251 5.37501 18.1251 10.0833C18.1251 14.7917 14.2917 18.625 9.58342 18.625ZM9.58342 2.79167C5.55841 2.79167 2.29175 6.06667 2.29175 10.0833C2.29175 14.1 5.55841 17.375 9.58342 17.375C13.6084 17.375 16.8751 14.1 16.8751 10.0833C16.8751 6.06667 13.6084 2.79167 9.58342 2.79167Z" fill="var(--active-color-modal)" />
                                                        <path d="M18.3333 19.4583C18.175 19.4583 18.0166 19.4 17.8916 19.275L16.225 17.6083C15.9833 17.3667 15.9833 16.9667 16.225 16.725C16.4666 16.4833 16.8666 16.4833 17.1083 16.725L18.775 18.3917C19.0166 18.6333 19.0166 19.0333 18.775 19.275C18.65 19.4 18.4916 19.4583 18.3333 19.4583Z" fill="var(--active-color-modal)" />
                                                    </svg>
                                                    <textarea maxlength="50" name="task-description" rows="2" class="form-control search-bar" placeholder="Search..." id="txtSearchCat" onkeyup="searchCategory(this);" style="box-shadow: none; padding-left: 5rem; background-color: white !important; height: 50px; resize: none; overflow: hidden;"></textarea>
                                                </div>
                                                <div class="col-md-3">
                                                    <div class="d-flex gap-2 align-items-center" id="divQuantity">
                                                        <label class="mb-0">Quantity <span style="font-size: 11px">(optional)</span></label>
                                                        <input type="number" max="5" min="0" name="txtQty" class="form-control" id="txtQty" value="1" />
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="icon-section" id="ReqCategories"></div>
                                        </div>

                                        <div class="col-md-8" id="containerKPI" style="background-color: #EEF5F8; padding: 10px; border-radius: 12px 0 0 12px;">
                                            <table style="height: 64px; background: white; width: 100%; margin-bottom: 0; border-radius: 10px; overflow: hidden;" cellpadding="8px">
                                                <tr style="border: 2px solid #E1E8ED;">
                                                    <td style="text-align: center; width: 130px; background-color: #04475B; color: #FFFFFF;" id="tdKPIResponse">
                                                        <label style="font-size: 12.5px; font-weight: 700; color: #FFFFFF; margin: 0;">
                                                            KPI
                                                            <br />
                                                            Response</label></td>
                                                    <td style="text-align: center; width: 105px;">
                                                        <label id="lblKPITS" style="font-size: 13px; font-weight: 700; color: #102A36;">- </label>
                                                    </td>
                                                    <td style="text-align: center; width: 130px; background-color: #04475B; color: #FFFFFF;" id="tdKPICompletion">
                                                        <label style="font-size: 12.5px; font-weight: 700; color: #FFFFFF; margin: 0;">
                                                            KPI
                                                            <br />
                                                            Completion</label></td>
                                                    <td style="text-align: center; width: 105px;">
                                                        <label id="lblKPITE" style="font-size: 13px; font-weight: 700; color: #102A36;">- </label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>

                                        <div class="col-md-4" style="background-color: #EEF5F8; padding: 10px; border-radius: 0 12px 12px 0;" id="parentcontainerMP">
                                            <table style="width: 100%; margin-top: 30px;" id="containerMP">
                                                <tr>
                                                    <td onclick="setMultiPorter();">
                                                        <div align="right">
                                                            <table style="background-color: white; margin-bottom: -1px; border-radius: 5px 5px 0px 0px;">
                                                                <tr>
                                                                    <td style="padding-left: 10px; padding-top: 10px;">
                                                                        <label>Two Porters</label></td>
                                                                    <td style="padding-left: 20px; padding-right: 10px;">
                                                                        <label class="switch">
                                                                            <input type="checkbox" id="chkMultiPorter"><span class="slider round"></span></label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </table>
                                        </div>

                                        <div class="col-md-12 mt-3" id="containerPatient">
                                            <div class="row mb-3">
                                                <label id="lblPatientDetails">Patient Name</label>
                                                <div class="col-md-8">
                                                    <textarea maxlength="75" name="txtPatientName" rows="3" class="form-control" placeholder="Name" id="txtPatientName" style="height: 50px; resize: none; overflow: hidden;"></textarea>
                                                </div>
                                                <div class="col-md-4" id="divEndDate" style="display: inline-block; padding-top: 10px;">
                                                    <fieldset style="height: 50px;">
                                                        <label>End Date :- &nbsp;<span style="font-size: 12px" id="lblEndDate"></span></label>
                                                    </fieldset>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </form>
                            </div>

                            <div class="custom-calendar-wrap">
                                <div class="RequestIcons" style="padding: 15px">
                                    <div class="col-md-12" id="containerRequestor" style="padding: 10px;">
                                        <div class="mb-3">
                                            <label>Requestor Name <span style="color: red;">*</span></label>
                                            <textarea maxlength="50" name="txtRequestorName" rows="2" class="form-control" placeholder="Requestor Name" id="txtRequestorName" style="height: 50px; resize: none; overflow: hidden;"></textarea>
                                        </div>
                                    </div>
                                    <div class="col-md-12" id="containerContact">
                                        <div class="mb-3">
                                            <label>Contact No. <span style="font-size: 11px">(optional)</span></label>
                                            <textarea maxlength="50" name="txtContactNumber" rows="2" class="form-control" placeholder="Contact No." id="txtContactNumber" style="height: 50px; resize: none; overflow: hidden;"></textarea>
                                        </div>
                                    </div>
                                    <div class="col-md-12">
                                        <div class="mb-3">
                                            <label>Remarks</label>
                                            <div id="divSelRemarks">
                                                <select name="selectFloor" id="search_Remarks" tabindex="10" multiple="multiple" class="form-control search_test" onchange="OnChangeRemarks(this,'txtRemarks');return false;" style="margin-bottom: 10px; background-color: white !important;"></select>
                                            </div>
                                            <textarea maxlength="100" name="task-description" rows="4" class="form-control" placeholder="Remarks" id="txtRemarks" style="display: inline-block; height: 70px; resize: none;"></textarea>
                                        </div>
                                    </div>
                                    <div id="divEditRemarks" class="col-md-12">
                                        <div class="col-md-12" id="divPorterRemarks">
                                            <div class="mb-3">
                                                <label>Porter Remarks</label>
                                                <textarea maxlength="100" name="task-description" rows="4" class="form-control" placeholder="Porter Remarks" id="txtPorterRemarks" style="display: inline-block;"></textarea>
                                            </div>
                                        </div>
                                        <div class="col-md-12" id="divCancelRemarks">
                                            <label>Cancel Remarks</label>
                                            <div id="divSelCRemarks">
                                                <select name="selectFloor" id="search_CancelRemarks" tabindex="12" multiple="multiple" class="form-control search_test" onchange="OnChangeRemarks(this,'txtCanceRemarks');return false;" style="margin-bottom: 10px; background-color: white !important;"></select>
                                            </div>
                                            <textarea maxlength="300" name="task-description" rows="10" class="form-control" placeholder="Cancel Remarks" id="txtCanceRemarks" style="display: inline-block; height: 130px;"></textarea>
                                        </div>
                                    </div>
                                </div>
                                <div class="RequestIcons" style="padding: 10px;">
                                    <div class="mb-2 row">
                                        <div class="col-sm-6">
                                            <button type="button" class="btn btn-outline w-100" data-bs-dismiss="modal">
                                                <img src="../images/multiply.svg">
                                                Close</button>
                                        </div>
                                        <div class="col-sm-6">
                                            <button type="button" class="btn tz-btn-submit w-100" onclick="submitRequest();" id="btnReqSubmit">
                                                <img src="../images/envelope.png">
                                                Submit</button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="modalReqAlert" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="NRSuccess">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <div class="mb-3">
                            <img src="../images/icon-success.gif" alt="Icon Success">
                        </div>
                        <div class="mb-3"><span id="LBLRequestResult"></span></div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalStart" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down">
                <div class="modal-content">
                    <div class="modal-header">
                        <h6 class="modal-title">#<span id="StartReqID"></span>&nbsp;&nbsp;-&nbsp;REASON <span style="font-size: 11px">(optional)</span></h6>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div id="DivStart" align="center" style="padding: 15px;">
                        <table width="95%">
                            <tr>
                                <td align="center">
                                    <textarea maxlength="100" name="txtStartReason" id="txtStartReason" cols="25" rows="10" class="txtRemarksInfo" style="height: 100px; width: 300px; font-size: 14px; font-weight: bold; resize: none; padding: 5px; border-radius: 5px; color: #142d52;"></textarea></td>
                                <td width="25%" style="vertical-align: middle;"><span id="ImgStartReq" class="tz-btn tz-btn-start" onclick="StartRequest();return false;">START</span></td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalComplete" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down">
                <div class="modal-content">
                    <div class="modal-header">
                        <h6 class="modal-title">#<span id="CompleteReqID"></span>&nbsp;&nbsp;-&nbsp;REASON <span style="font-size: 11px">(optional)</span></h6>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div id="DivComplete" align="center" style="padding: 15px;">
                        <table width="95%">
                            <tr>
                                <td align="center">
                                    <textarea maxlength="100" name="txtCompleteReason" id="txtCompleteReason" cols="25" rows="10" class="txtRemarksInfo" style="height: 100px; width: 300px; font-size: 14px; font-weight: bold; resize: none; padding: 5px; border-radius: 5px; color: #142d52;"></textarea></td>
                                <td width="25%" style="vertical-align: middle;"><span id="ImgCompleteReq" class="tz-btn tz-btn-complete" onclick="CompleteRequest();return false;">Finish</span></td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalOnHold" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down">
                <div class="modal-content">
                    <div class="modal-header">
                        <h6 class="modal-title">#<span id="OnHoldReqID"></span>&nbsp;&nbsp;REASON FOR ONHOLD</h6>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div id="DivOhHold" align="center" style="padding: 15px;">
                        <table width="95%">
                            <tr>
                                <td align="center">
                                    <textarea maxlength="100" name="txtOnHoldReason" id="txtOnHoldReason" cols="25" rows="10" class="txtRemarksInfo" style="height: 100px; width: 300px; font-size: 14px; font-weight: bold; resize: none; padding: 5px; border-radius: 5px; color: #142d52;"></textarea></td>
                                <td width="25%" style="vertical-align: middle;"><span id="ImgOnHoldReq" class="tz-btn tz-btn-hold" onclick="OnHoldRequest();return false;">HOLD</span></td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalOnHoldRelease" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down">
                <div class="modal-content">
                    <div class="modal-header">
                        <h6 class="modal-title">Click 'Confirm' To Release Task No. &nbsp;&nbsp;#<span id="OnHoldReleaseReqID"></span></h6>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div align="center" style="padding: 20px;">
                        <span id="ImgOnHoldRelease" class="tz-btn tz-btn-release" onclick="ReleaseOnHoldRequest();return false;">Confirm</span>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalCancel" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down">
                <div class="modal-content">
                    <div class="modal-header">
                        <h6 class="modal-title">#<span id="canReqID"></span>&nbsp;&nbsp;REASON FOR CANCEL</h6>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div id="Div2" align="center" style="overflow-y: auto; padding: 15px;">
                        <table width="95%">
                            <tr>
                                <td colspan="2" align="center">
                                    <div class="col-md-11">
                                        <select name="selectFloor" id="searchCR_CancelRemarks" multiple="multiple" class="form-control search_test" onchange="OnChangeRemarks(this,'txtCanceRemarks');return false;" style="margin-bottom: 10px; text-align: left;"></select>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <textarea maxlength="300" name="txtCancelReason" id="txtCancelReason" cols="25" rows="10" class="txtRemarksInfo" style="height: 140px; width: 300px; font-size: 14px; font-weight: bold; resize: none; padding: 5px; border-radius: 5px; color: #142d52;"></textarea>
                                </td>
                                <td width="25%" style="vertical-align: middle;">
                                    <div class="col-md-11" id="divOccurrence">
                                        <div class="switch-button_Occurrence">
                                            <label style="color: white">Occurrence</label>
                                            <label class="switchOccurrence">
                                                <input type="checkbox" id="chkCancelOccurrence"><span class="slideroccurrence round"></span></label>
                                        </div>
                                    </div>
                                    <div class="col-md-11" align="center">
                                        <span id="ImgDeleteReq" class="tz-btn tz-btn-cancel" onclick="CancelRequest();return false;">Cancel</span>
                                    </div>
                                </td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <div id="ModalDone" class="modal fade" role="dialog">
            <div class="modal-dialog modal-dialog-centered modal-fullscreen-md-down" align="center">
                <img id="ImgDone" src="../images/Tick.png" style="margin-top: 100px;" />
            </div>
        </div>

        <div class="modal fade" id="modalAlert" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Alert</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <div class="mb-3">
                            <img src="../images/priority.png" alt="Alert">
                        </div>
                        <div class="mb-3"><span id="spanErrorMessage"></span></div>
                    </div>
                </div>
            </div>
        </div>

        <div id="ModalAddTask" class="modal fade" role="dialog">
            <div class="modal-dialog modal-dialog-centered modal-fullscreen-xxl-down" style="max-width: 1100px; width: 95%;">
                <div class="modal-content" style="border: none; border-radius: 14px; overflow: visible; background: #F1F6F8; box-shadow: 0 24px 60px rgba(4,40,55,.35);">
                    <div class="reassign-header">
                        <div style="display: flex; align-items: center; gap: 12px;">
                            <div class="reassign-header-icon">
                                <svg viewBox="0 0 24 24">
                                    <circle cx="9" cy="8" r="3.5" />
                                    <path d="M3 20c0-3.500 2.700-6 6-6s6 2.500 6 6M17 8h5M19.500 5.500L22 8l-2.500 2.500" />
                                </svg>
                            </div>
                            <div>
                                <div style="color: #FFFFFF; font-size: 17px; font-weight: 800;">Reassign Task</div>
                                <div style="color: rgba(255,255,255,.82); font-size: 12px;">Select a pending task and assign it to an available porter.</div>
                            </div>
                        </div>
                        <button type="button" id="ImgAddTask" class="reassign-close" data-bs-dismiss="modal" aria-label="Close">
                            <svg viewBox="0 0 24 24">
                                <path d="M6 6l12 12M18 6L6 18" />
                            </svg>
                        </button>
                    </div>

                    <div style="padding: 16px 20px; background: #F1F6F8; border-radius: 0 0 14px 14px;">
                        <div class="reassign-card">
                            <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 10px;">
                                <span class="reassign-card-title">Select Task</span>
                                <span class="reassign-pill">Pending Tasks</span>
                            </div>
                            <div id="gridPenTask"></div>
                        </div>

                        <div class="reassign-card" style="margin-bottom: 0;">
                            <div class="reassign-card-title" style="margin-bottom: 10px;">Assign Porter</div>
                            <div style="display: flex; align-items: center; gap: 12px;">
                                <div style="flex: 0 0 50%; max-width: 50%;">
                                    <select id="search_PorterMT" name="selectFloor" tabindex="3" class="form-control search_test reassign-select" onchange="OnChangeMTPorters(this);">
                                        <option value="0">Select Porter</option>
                                    </select>
                                </div>
                                <div id="btnAddTasks" class="reassign-assign-btn" onclick="AbortAllActiveRuquests();AssignTasks();return false;">
                                    ASSIGN
                                </div>
                            </div>
                        </div>

                        <div style="display: flex; justify-content: flex-end; margin-top: 12px;">
                            <div style="background: #FEF2F2; border: 1px solid #FECACA; border-radius: 20px; padding: 6px 14px; display: inline-flex; align-items: center; gap: 8px;">
                                <span style="font-size: 11.5px; font-weight: 600; color: #7F1D1D;">Manual assign closes in</span>
                                <span id="MTCount" style="font-size: 15px; font-weight: 700; color: #DC2626;">60</span>
                                <span style="font-size: 11.5px; font-weight: 700; color: #DC2626;">sec</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalMTDone" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="MTNSuccess">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <div class="mb-3">
                            <img src="../images/icon-success.gif" alt="Success">
                        </div>
                        <div class="mb-3"><span id="spanMT" style="font-size: 11pt;">Task(s) <span id="spanMTTasks"></span>been assigned to <span id="spanMTPorter"></span>Successfully</span></div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalDoneAddRemarks" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <div class="mb-3">
                            <img src="../images/icon-success.gif" alt="Success">
                        </div>
                        <div class="mb-3"><span style="font-size: 11pt;">Notes submitted Successfully</span></div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalCompleteNotes" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Notes
                            <img src="../images/memo.png" alt="Notes" /></h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body" style="height: 600px;">
                        <div class="row">
                            <div id="divCompleteselect" class="col-md-12" style="display: none;">
                                <select name="selectFloor" id="search_CompleteRemarks" tabindex="11" multiple="multiple" class="form-control search_test" onchange="OnChangeRemarks(this,'txtCompleteRemarks');return false;" style="margin-bottom: 10px;"></select>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-8">
                                <textarea maxlength="100" name="txtComRemarks" rows="4" class="form-control" placeholder="Notes" id="txtComRemarks" style="width: 100%; height: 100px; resize: none;"></textarea>
                            </div>
                            <div class="col-md-4">
                                <div id="divMitigationSection" style="display: none;">
                                    <img src="../images/NoMCheck.jpg" id="chkMitigationCom" style="height: 20px; width: 20px; cursor: pointer;" onclick="setCheck(this);">
                                    <label style="font-weight: 600; color: white; background-color: #2563EB; padding: 4px 8px; cursor: pointer;" onclick="setCheckbyID('chkMitigationCom');">Mitigation</label>
                                </div>
                                <button type="button" class="btn btn-secondary mt-2" onclick="submitNotes();">
                                    <img src="../images/envelope.png">
                                    Submit</button>
                            </div>
                            <div class="col-md-12 mt-2">
                                <div id="divComNotes" class="completeRemarks" style="display: none; max-height: 380px; overflow-y: auto; padding: 5px;"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalReqLogs" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md" style="min-width: 800px;">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <img src="../images/Logr.png" alt="Logs" style="width: 32px;" />&nbsp;<span id="spanLogReq" style="font-size: 17px;"></span></h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" style="width: 20px; height: 20px;">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body" style="height: 600px;">
                        <div id="divReqLogs" class="completeRemarks" style="display: none; max-height: 560px; overflow-y: auto; padding: 5px;"></div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalSuccessCancel" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <img src="../images/icon-success.gif" alt="Success" class="mb-3"><p>Task #<span id="spanTaskCnl"></span> cancelled Successfully</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalSuccessOnHold" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <img src="../images/icon-success.gif" alt="Success" class="mb-3"><p>Task #<span id="spanTaskOnHold"></span> has been put on HOLD Successfully.</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalSuccessStart" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <img src="../images/icon-success.gif" alt="Success" class="mb-3"><p>Task #<span id="spanTaskStart"></span> has been Started Successfully.</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalSuccessComplete" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <img src="../images/icon-success.gif" alt="Success" class="mb-3"><p>Task #<span id="spanTaskComplete"></span> has been Completed Successfully.</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="ModalReleaseSuccessOnHold" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <img src="../images/icon-success.gif" alt="Success" class="mb-3"><p>Task #<span id="spanReleaseTaskOnHold"></span> has been moved to pending list successfully.</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="successMTNoTask" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <img src="../images/icon-success.gif" alt="Success" class="mb-3"><p><span id="spanMTPorterNTasks"></span>task(s) have been moved to pending list successfully.</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="successMTNoporter" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-md">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="MTSuccess">Success</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <img src="../images/icon-success.gif" alt="Success" class="mb-3"><p>Tasks <span id="spanMTNTasks"></span>been merged for multi-tasking Successfully</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="floor-map-popup" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-xl">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Tracking</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal">
                            <img src="../images/close-white.svg"></button>
                    </div>
                    <div class="modal-body text-center">
                        <table width="90%" align="center" class="mb-3">
                            <tr>
                                <td>
                                    <img src="../images/avtar.png" alt="Porter" id="ImgMapPorter"><h5 id="MapPorterNmae"></h5>
                                </td>
                                <td align="center">
                                    <img src="../images/Locate.png" alt="Locate"><h5 id="MapCurLocation">Main Corridor</h5>
                                </td>
                            </tr>
                        </table>
                        <img src="../images/hospital-map.png" id="PorterMap" alt="Map">
                    </div>
                </div>
            </div>
        </div>

        <script src="../js/bootstrap.bundle.min.js"></script>
        <script src="../js/jquery.sumoselect.min.js"></script>
        <script src="../js/style.js"></script>
        <script src="../js/Pager.js"></script>
        <script>
            (function () {
                function keepNativeSelects() {
                    ['search_TaskFields', 'ddlPriorityFilter', 'ddlViolationAlertFilter'].forEach(function (id) {
                        var $el = $('#' + id);
                        if ($el.length && $el[0].sumo) {
                            $el[0].sumo.unload();
                        }
                        $el.removeClass('SumoUnder').css({
                            display: 'block',
                            visibility: 'visible',
                            opacity: '1'
                        });
                    });
                }
                $(keepNativeSelects);
                $(window).on('load', function () {
                    keepNativeSelects();
                    setTimeout(keepNativeSelects, 500);
                    setTimeout(keepNativeSelects, 1500);
                });
            })();
        </script>

        <div class="ntf-toast" id="ntfToast">
            <i class="fas fa-check-circle"></i>
            <span id="ntfToastMsg"></span>
        </div>

        <script type="text/javascript">
            (function () {
                var ntfTimer = null;

                function NtfEncrypt(value) {
                    try {
                        var key = CryptoJS.enc.Utf8.parse(CryptoKey);
                        var iv = CryptoJS.enc.Utf8.parse(CryptoPwd);
                        return CryptoJS.AES.encrypt(CryptoJS.enc.Utf8.parse(String(value)), key, {
                            keySize: 128 / 8,
                            iv: iv,
                            mode: CryptoJS.mode.CBC,
                            padding: CryptoJS.pad.Pkcs7
                        }).toString();
                    } catch (e) {
                        return String(value);
                    }
                }

                function NtfEscape(value) {
                    if (!value) return '';
                    return String(value).replace(/[&<>"']/g, function (ch) {
                        return ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#039;' })[ch];
                    });
                }

                function NtfRoleId() {
                    return (sessionStorage.getItem('ROLE') || sessionStorage.getItem('ROLEID') || '0').toString();
                }

                function NtfServiceUrl(process, params) {
                    var url = ntfUrl + 'Service/Service.aspx?Process=' + encodeURIComponent(NtfEncrypt(process));
                    for (var k in params) {
                        if (params.hasOwnProperty(k)) url += '&' + k + '=' + encodeURIComponent(NtfEncrypt(params[k]));
                    }
                    return url;
                }

                function NtfShowToast(message, type) {
                    type = type || 'success';
                    var toast = $('#ntfToast');
                    var icon = type === 'success' ? 'fa-check-circle' : type === 'error' ? 'fa-exclamation-circle' : type === 'warning' ? 'fa-exclamation-triangle' : 'fa-info-circle';
                    toast.find('i').attr('class', 'fas ' + icon);
                    patchTextInPlace(document.getElementById('ntfToastMsg'), message);
                    toast.addClass('show');
                    clearTimeout(ntfTimer);
                    ntfTimer = setTimeout(function () { toast.removeClass('show'); }, 2500);
                }

                function NtfIcon(type) {
                    type = (type || '').toLowerCase();
                    switch (type) {
                        case 'error': return '../images/notification/warning.png';
                        case 'info': return '../images/notification/shield.png';
                        case 'success': return '../images/notification/thumbs-up.png';
                        default: return '../images/notification/bell-icon.png';
                    }
                }

                function NtfSetCount(count) {
                    count = parseInt(count) || 0;
                    var badgeEl = document.getElementById('ntfCount');
                    patchTextInPlace(badgeEl, String(count));
                    if (badgeEl) {
                        badgeEl.classList.toggle('show', count > 0);
                    }
                }

                function NtfGetId(item, fallback) {
                    var keys = ['NOTIFICATION_ID', 'NOTIFICATIONID', 'NotificationId', 'NotificationID', 'ID', 'Id', 'id'];
                    for (var i = 0; i < keys.length; i++) {
                        var v = item[keys[i]];
                        if (v !== undefined && v !== null && v !== '') return v;
                    }
                    return fallback;
                }

                function NtfRender(list) {
                    var html = '';
                    var unread = 0;
                    if (list && list.length > 0) {
                        for (var i = 0; i < list.length; i++) {
                            var item = list[i];
                            var isRead = item.IS_READ === true || item.IS_READ === 1;
                            if (!isRead) unread++;
                            var type = (item.NOTIFICATION_TYPE || 'info').toLowerCase();
                            var id = NtfGetId(item, i);
                            html +=
                                '<div class="ntf-item ' + (isRead ? 'read' : 'unread') + '" data-id="' + id + '">' +
                                '<div class="ntf-icon ' + type + '"><img src="' + NtfIcon(type) + '" alt="' + type + '"></div>' +
                                '<div class="ntf-content">' +
                                '<h4>' + NtfEscape(item.NOTIFICATION_HEADER || '') + '</h4>' +
                                '<p>' + NtfEscape(item.NOTIFICATION_MESSAGE || '') + '</p>' +
                                '<div class="ntf-time">' + NtfEscape(item.TIME_AGO || '') + '</div>' +
                                '</div>' +
                                (!isRead ? '<span class="ntf-dot"></span>' : '') +
                                '</div>';
                        }
                    } else {
                        html = '<div class="ntf-item ntf-empty">No new notifications</div>';
                    }
                    patchHtmlInPlace(document.getElementById('ntfList'), html);
                    NtfSetCount(unread);
                }

                function NtfLoad() {
                    $.ajax({
                        url: NtfServiceUrl('GETNOTIFICATIONSLIST', { MAXCOUNT: '20', ROLEID: NtfRoleId() }),
                        type: 'GET',
                        dataType: 'json',
                        success: function (res) {
                            NtfRender(res || []);
                            NtfUnreadCount();
                        },
                        error: function (xhr, status, error) {
                            console.log('Error loading notifications:', error);
                        }
                    });
                }

                function NtfUnreadCount() {
                    $.ajax({
                        url: NtfServiceUrl('GETUNREADNOTIFICATIONCOUNTS', { ROLEID: NtfRoleId() }),
                        type: 'GET',
                        dataType: 'json',
                        success: function (res) {
                            if (res && res.length > 0) NtfSetCount(res[0].UNREAD_COUNT || 0);
                            else NtfSetCount(0);
                        },
                        error: function (xhr, status, error) {
                            console.log(error);
                        }
                    });
                }

                function NtfDotHtml() {
                    return '<span class="ntf-dot"></span>';
                }

                function NtfMarkRead($item) {
                    var id = $item.attr('data-id');
                    $item.removeClass('unread').addClass('read').find('.ntf-dot').remove();
                    NtfSetCount(Math.max(0, (parseInt($('#ntfCount').text()) || 0) - 1));
                    $.ajax({
                        url: NtfServiceUrl('MARKNOTIFICATIONASREAD', { NOTIFICATIONID: id, ROLEID: NtfRoleId() }),
                        type: 'GET',
                        dataType: 'text',
                        success: function () { NtfUnreadCount(); },
                        error: function (xhr, status, error) {
                            console.log('Error marking notification as read:', error);
                            $item.removeClass('read').addClass('unread');
                            if (!$item.find('.ntf-dot').length) $item.append(NtfDotHtml());
                            NtfUnreadCount();
                            NtfShowToast('Failed to mark notification as read', 'error');
                        }
                    });
                }

                function NtfMarkAllRead() {
                    $.ajax({
                        url: NtfServiceUrl('MARKALLNOTIFICATIONSASREAD', { ROLEID: NtfRoleId() }),
                        type: 'GET',
                        dataType: 'text',
                        success: function () {
                            $('.ntf-item.unread').removeClass('unread').addClass('read').find('.ntf-dot').remove();
                            NtfSetCount(0);
                            NtfUnreadCount();
                            NtfShowToast('All notifications marked as read');
                        },
                        error: function (xhr, status, error) {
                            console.log(error);
                            NtfShowToast('Failed to mark all as read', 'error');
                        }
                    });
                }

                function NtfCellText($c) {
                    return String($c.text()).trim().toLowerCase();
                }

                var tableObserver = null, menu = null, menuTrigger = null;

                var icons = {
                    controls: '<svg viewBox="0 0 24 24"><path d="M4 7h10M18 7h2M4 17h4M12 17h8"/><circle cx="16" cy="7" r="2"/><circle cx="10" cy="17" r="2"/></svg>',
                    reassign: '<svg viewBox="0 0 24 24"><path d="M4 8h14l-4-4M20 16H6l4 4"/></svg>',
                    assign: '<svg viewBox="0 0 24 24"><circle cx="9" cy="8" r="3.5"/><path d="M3 20c0-3.5 2.7-6 6-6s6 2.500 6 6M19 8v6M16 11h6"/></svg>',
                    hold: '<svg viewBox="0 0 24 24"><path d="M9 6v12M15 6v12"/></svg>',
                    start: '<svg viewBox="0 0 24 24"><path d="M8 5l11 7-11 7z"/></svg>',
                    complete: '<svg viewBox="0 0 24 24"><path d="M5 13l4 4L19 7"/></svg>',
                    cancel: '<svg viewBox="0 0 24 24"><path d="M7 7l10 10M17 7L7 17"/></svg>',
                    notes: '<svg viewBox="0 0 24 24"><path d="M5 4h14v16H5zM9 9h6M9 13h6M9 17h3"/></svg>',
                    history: '<svg viewBox="0 0 24 24"><path d="M4 12a8 8 0 1 0 2.500-5.800L4 8M4 4v4h4M12 8v4l3 2"/></svg>',
                    other: '<svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="8"/><path d="M12 9v6M9 12h6"/></svg>'
                };

                var actionTypes = [
                    [/re-?assign/i, 'reassign', ''],
                    [/assign/i, 'assign', ''],
                    [/hold/i, 'hold', 'warn'],
                    [/cancel|delete|reject/i, 'cancel', 'danger'],
                    [/complete|finish|close/i, 'complete', 'ok'],
                    [/start|resume|accept/i, 'start', 'ok'],
                    [/note|remark/i, 'notes', ''],
                    [/history|log/i, 'history', '']
                ];

                function cellsOf(row) {
                    return $(row).children('th, td');
                }

                function headerIndex($head, names) {
                    var found = -1;
                    $head.each(function (i) {
                        if (names.indexOf(NtfCellText($(this))) > -1) { found = i; return false; }
                    });
                    return found;
                }

                function actionControls(cell) {
                    var selector = 'button, a, input[type="button"], input[type="submit"], input[type="image"], [onclick]';
                    return $(cell).find(selector).not('.d50-act').filter(function () {
                        var outer = $(this).parentsUntil(cell).filter(selector).length;
                        return !outer && !this.hidden && this.style.display !== 'none';
                    });
                }

                function actionLabel(el) {
                    var $el = $(el);
                    return $.trim($el.text()) || $.trim($el.val()) || $el.attr('title') || $el.attr('aria-label') ||
                        $el.find('img').attr('alt') || $el.attr('alt') || 'Action';
                }

                function buildActionCell(cell) {
                    var $cell = $(cell).addClass('d50-actions');
                    var $controls = actionControls(cell);
                    if (!$controls.length) {
                        $cell.children('.d50-act').remove();
                        return;
                    }
                    $cell.children().not('.d50-act').addClass('d50-hide');
                    if (!$cell.children('.d50-act').length) {
                        $('<button type="button" class="d50-act" title="Control actions" aria-label="Control actions" aria-expanded="false"></button>')
                            .html(icons.controls).appendTo($cell);
                    }
                }

                function closeMenu() {
                    if (menu) {
                        menu.removeClass('is-open');
                        patchHtmlInPlace(menu[0], '');
                    }
                    if (menuTrigger) $(menuTrigger).attr('aria-expanded', 'false');
                    menuTrigger = null;
                }

                function openMenu(trigger) {
                    closeMenu();
                    if (!menu) menu = $('<div class="d50-menu" role="menu"></div>').appendTo('body');
                    menu.append('<div class="d50-menu-title">Control actions</div>');
                    actionControls(trigger.parentNode).each(function () {
                        var source = this;
                        var label = actionLabel(source);
                        var type = ['', 'other', ''];
                        for (var i = 0; i < actionTypes.length; i++) {
                            if (actionTypes[i][0].test(label)) { type = actionTypes[i]; break; }
                        }
                        var $item = $('<button type="button" class="d50-item" role="menuitem"><i></i><span></span></button>');
                        $item.attr('data-tone', type[2]).prop('disabled', !!source.disabled);
                        patchHtmlInPlace($item.find('i')[0], icons[type[1]]);
                        patchTextInPlace($item.find('span')[0], label);
                        $item.on('click', function (e) {
                            e.preventDefault();
                            e.stopPropagation();
                            closeMenu();
                            source.click();
                        });
                        menu.append($item);
                    });
                    menuTrigger = trigger;
                    $(trigger).attr('aria-expanded', 'true');
                    menu.addClass('is-open');
                    var box = trigger.getBoundingClientRect();
                    var top = box.bottom + 6;
                    if (top + menu.outerHeight() > window.innerHeight - 8) top = Math.max(8, box.top - menu.outerHeight() - 6);
                    menu.css({ top: top, left: Math.max(8, box.right - menu.outerWidth()) });
                }

                function addViewMore(cell) {
                    var $cell = $(cell);
                    if ($cell.find('.d50-clamp').length || /view\s*(more|less)/i.test($cell.text()) || $.trim($cell.text()).length <= 50) return;
                    $cell.wrapInner('<div class="d50-clamp"></div>');
                    $('<button type="button" class="d50-more">View More</button>').appendTo($cell);
                }

                function tagStatus(cell) {
                    $(cell).find('*').each(function () {
                        var text = $.trim($(this).text()).replace(/\s+/g, '').toUpperCase();
                        if (/^(PENDING|ASSIGNED|INPROGRESS|COMPLETED|ONHOLD|PRE-?BOOKED|CANCELLED)$/.test(text)) {
                            $(this).addClass('d50-pill');
                            return false;
                        }
                    });
                }

                function tagColumns($rows, $headRow) {
                    var names = cellsOf($headRow).map(function () {
                        return 'd50-c-' + NtfCellText($(this)).replace(/[^a-z]+/g, '-');
                    }).get();
                    $rows.each(function () {
                        var $cells = cellsOf(this);
                        if ($cells.length !== names.length) return;
                        var isHead = this === $headRow[0];
                        $cells.each(function (i) {
                            var nextCls = $.trim(this.className.replace(/\bd50-c-\S+/g, '') + ' ' + names[i]);
                            if (this.className !== nextCls) this.className = nextCls;
                            $(this).css('text-align', names[i] === 'd50-c-actions' ? 'center' : 'left');
                            if (!isHead && names[i] === 'd50-c-request-remarks') addViewMore(this);
                            if (!isHead && names[i] === 'd50-c-status') tagStatus(this);
                        });
                    });
                }

                window.applyViolationRowFilter = function () {
                    var $table = $('#tblRequests table').first();
                    if (!$table.length) return;
                    var $rows = $table.children('thead, tbody').children('tr');
                    if (!$rows.length) $rows = $table.children('tr');
                    var priority = ($('#ddlPriorityFilter').val() || '').toLowerCase();
                    var viol = activeViolationFilter;

                    $rows.each(function () {
                        var $r = $(this);
                        if ($r.children('th').length) return;
                        var rowText = $r.text();
                        var priorityMatch = rowText.match(/Priority\s*[:\-]?\s*(Low|Medium|High|Critical)/i);
                        var matchesPriority = !priority || !priorityMatch || priorityMatch[1].toLowerCase() === priority;

                        var matchesViolation = true;
                        if (viol === 'SLA_VIOLATIONS') {
                            matchesViolation = /breached|sla\s*violation|-\d+\s*h/i.test(rowText);
                        } else if (viol === 'ACTIVE_ALERTS') {
                            matchesViolation = /critical|alert|breached|urgent/i.test(rowText);
                        } else if (viol === 'COMPLAINTS') {
                            matchesViolation = /complaint|feedback|issue|not\s*working/i.test(rowText);
                        } else if (viol === 'VIOLATIONS_BY_DEPT') {
                            matchesViolation = /dept|department|breached|violation/i.test(rowText);
                        }

                        $r.css('display', (matchesPriority && matchesViolation) ? '' : 'none');
                    });
                };

                function enhanceTable($table) {
                    $table.children('colgroup, col').remove();
                    $table.removeAttr('width').find('th, td').removeAttr('width');

                    var $rows = $table.children('thead, tbody').children('tr');
                    if (!$rows.length) $rows = $table.children('tr');
                    var $headRow = null;
                    $rows.each(function () {
                        if ($(this).children('th').length) { $headRow = $(this); return false; }
                    });
                    if (!$headRow) $headRow = $rows.first();
                    var $head = cellsOf($headRow);

                    var headCount = $head.length;
                    var statusIdx = headerIndex($head, ['status']);
                    var remarksIdx = headerIndex($head, ['porter remarks']);
                    var actionIdx = headerIndex($head, ['actions', 'action']);
                    var isTotal = $('#divTotalPercentage').hasClass('active');
                    var isPending = $('#divPendingPercentage').hasClass('active');
                    var hideRemarks = isPending || $('#divAssignedPercentage').hasClass('active');

                    $rows.each(function () {
                        var $cells = cellsOf(this);
                        var isHead = this === $headRow[0];
                        if ($cells.length === headCount) {
                            if (statusIdx > -1) $cells.eq(statusIdx).toggleClass('d50-hide', !isTotal).css('display', '');
                            if (remarksIdx > -1) $cells.eq(remarksIdx).toggleClass('d50-hide', hideRemarks).css('display', '');
                            if (actionIdx > -1) {
                                if (isHead) $cells.eq(actionIdx).addClass('d50-actions');
                                else buildActionCell($cells[actionIdx]);
                            }
                        }
                    });
                    tagColumns($rows, $headRow);
                    window.applyViolationRowFilter();
                }

                function applyTableEnhancements() {
                    closeMenu();
                    var $table = $('#tblRequests table').first();
                    if (!$table.length) return;
                    enhanceTable($table);
                    if (tableObserver) tableObserver.takeRecords();
                }

                function syncPageSize() {
                    var $sel = $('#pageSize');
                    if (!$sel.length) return;
                    var ps = parseInt(window.pageSize, 10);
                    if (isNaN(ps) || ps < 10 || ps > 20) {
                        ps = 10;
                        window.pageSize = 10;
                    }
                    $sel.val(String(ps));
                }

                function scheduleEnhance() {
                    clearTimeout(scheduleEnhance.t);
                    scheduleEnhance.t = setTimeout(applyTableEnhancements, 30);
                }

                $(function () {
                    NtfLoad();
                    setInterval(NtfLoad, 20000);

                    $('#ntfBell').on('click', function (e) {
                        e.preventDefault();
                        e.stopPropagation();
                        closeUserProfileDropdown();
                        $('#ntfDropdown').toggleClass('show');
                        if ($('#ntfDropdown').hasClass('show')) NtfLoad();
                    });

                    $(document).on('click', function (e) {
                        if (!$(e.target).closest('.ntf-wrapper').length) $('#ntfDropdown').removeClass('show');
                    });

                    $('#ntfMarkAll').on('click', function (e) {
                        e.preventDefault();
                        e.stopPropagation();
                        NtfMarkAllRead();
                    });

                    $('#ntfList').on('click', '.ntf-item[data-id]', function (e) {
                        e.stopPropagation();
                        var $item = $(this);
                        if (!$item.hasClass('unread')) return;
                        NtfMarkRead($item);
                    });

                    $(document).on('click', '#tblRequests .d50-more', function (e) {
                        e.preventDefault();
                        e.stopPropagation();
                        var open = $(this).prev('.d50-clamp').toggleClass('is-open').hasClass('is-open');
                        patchTextInPlace(this, open ? 'View Less' : 'View More');
                    });
                    $(document).on('click', '#tblRequests .d50-act', function (e) {
                        e.preventDefault();
                        e.stopPropagation();
                        if (menuTrigger === this) closeMenu();
                        else openMenu(this);
                    });
                    $(document).on('click', function (e) {
                        if (!$(e.target).closest('.d50-menu').length) closeMenu();
                    });
                    $(document).on('keydown', function (e) {
                        if (e.key === 'Escape') closeMenu();
                    });
                    $(window).on('resize', closeMenu);
                    document.addEventListener('scroll', function (e) {
                        if (!menu || e.target !== menu[0]) closeMenu();
                    }, true);

                    $(document).on('change', '#ddlPriorityFilter', applyTableEnhancements);
                    $(document).on('click', '.req-modern-card', function () {
                        setTimeout(applyTableEnhancements, 150);
                        setTimeout(applyTableEnhancements, 700);
                    });

                    var tbl = document.getElementById('tblRequests');
                    if (tbl && window.MutationObserver) {
                        tableObserver = new MutationObserver(scheduleEnhance);
                        tableObserver.observe(tbl, { childList: true, subtree: true });
                    }
                    var heads = document.getElementById('divRequestHeaders');
                    if (heads && window.MutationObserver) {
                        new MutationObserver(scheduleEnhance).observe(heads, { attributes: true, attributeFilter: ['class'], subtree: true });
                    }

                    syncPageSize();
                    setTimeout(syncPageSize, 800);
                    $(window).on('load', function () {
                        syncPageSize();
                        setTimeout(syncPageSize, 800);
                        applyTableEnhancements();
                    });
                });
            })();
        </script>
    </form>
</body>

</html>
