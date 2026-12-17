var ETPorterID = '', ETTSec = '';

var TrackState = {
    data: [],
    lastKey: '',
    optKey: '',
    busy: false,
    again: false,
    timer: null,
    pressing: false,
    pressTimer: null,
    busyTimer: null,
    confirmCb: null,
    inFlight: {},
    initialized: false,
    status: 'ALL',
    text: '',
    floor: '',
    zone: '',
    kitchen: '',
    msg: { name: '', tagId: '', porterId: '' }
};

function tzIcon(paths) {
    return '<svg viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">' + paths + '</svg>';
}

var TrackIcons = {
    message: tzIcon('<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>'),
    buzzer: tzIcon('<path d="M18 8a6 6 0 0 0-12 0c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.73 21a2 2 0 0 1-3.46 0"/>'),
    locate: tzIcon('<path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/>'),
    release: tzIcon('<path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/>'),
    power: tzIcon('<path d="M18.36 6.64a9 9 0 1 1-12.73 0"/><line x1="12" y1="2" x2="12" y2="12"/>'),
    edit: tzIcon('<path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z"/>')
};

function esc(v) {
    return String(v == null ? '' : v).replace(/[&<>"']/g, function (c) {
        return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
}

function enc(v) {
    return encodeURIComponent(v == null ? '' : v);
}

function truthy(v) {
    if (v === true || v === 1) return true;
    if (v === false || v === 0 || v == null) return false;
    var s = String(v).trim().toLowerCase();
    return s === '1' || s === 'true' || s === 'yes' || s === 'y';
}

function toArray(d) {
    if ($.isArray(d)) return d;
    if (d && typeof d === 'string') {
        try {
            var parsed = JSON.parse(d);
            if ($.isArray(parsed)) return parsed;
            if (parsed && typeof parsed === 'object') return [parsed];
        } catch (e) { }
    }
    if (d && typeof d === 'object') return [d];
    return [];
}

function isOk(d) {
    var arr = toArray(d);
    if (!arr.length || !arr[0]) return false;
    var r = String(arr[0].RESULT == null ? '' : arr[0].RESULT).trim().toUpperCase();
    return r === 'TRUE' || r === '1' || r === 'SUCCESS' || r === 'OK';
}

function porterKind(r) {
    var st = String(r.STATUS == null ? '' : r.STATUS).toUpperCase();
    if (truthy(r.ISUNAVAILABLE)) return 'unavailable';
    if (truthy(r.ISBREAK) || st.indexOf('BREAK') > -1) return 'break';
    if (st === 'ACTIVE' || Number(r.REQUESTID) > 0) return 'active';
    return 'idle';
}

function getGrid() {
    if (typeof TrackGridId === 'undefined' || typeof $find !== 'function') return null;
    var g = $find(TrackGridId);
    return (g && g.get_masterTableView) ? g : null;
}

function getSumo() {
    var el = $('#search_TrackMsg')[0];
    return (el && el.sumo) ? el.sumo : null;
}

function ensureHost(id, cls) {
    var el = document.getElementById(id);
    if (!el) {
        el = document.createElement('div');
        el.id = id;
        if (cls) el.className = cls;
        document.body.appendChild(el);
    }
    return el;
}

function toast(msg, type) {
    var host = ensureHost('tzToasts', 'tz-toasts');
    var t = $('<div class="tz-toast tz-toast-' + (type || 'info') + '"></div>').text(msg);
    $(host).append(t);
    setTimeout(function () { t.addClass('is-out'); }, 3000);
    setTimeout(function () { t.remove(); }, 3400);
}

function setBusy(on) {
    var el = ensureHost('tzBusy', 'tz-busy');
    clearTimeout(TrackState.busyTimer);
    if (on) {
        TrackState.busyTimer = setTimeout(function () { $(el).addClass('is-on'); }, 250);
    } else {
        $(el).removeClass('is-on');
    }
}

function setLive(ok) {
    $('#tzLive').toggleClass('is-on', ok).toggleClass('is-off', !ok);
    $('#tzLiveText').text(ok ? 'Live' : 'Offline - retrying');
    if (ok) $('#tzUpdated').text('Updated ' + new Date().toLocaleTimeString());
}

function modalApi(id) {
    var el = document.getElementById(id);
    if (!el) return null;
    if (window.bootstrap && window.bootstrap.Modal) return window.bootstrap.Modal.getOrCreateInstance(el);
    return null;
}

function ShowModalPopUp(ModalId) {
    var m = modalApi(ModalId);
    if (m) m.show();
    else if ($.fn.modal) $('#' + ModalId).modal('show');
}

function HideModalPopUp(ModalId) {
    var m = modalApi(ModalId);
    if (m) m.hide();
    else if ($.fn.modal) $('#' + ModalId).modal('hide');
}

function AskConfirm(title, text, cb) {
    $('#cfmTitle').text(title);
    $('#cfmText').text(text);
    TrackState.confirmCb = cb;
    ShowModalPopUp('ModalConfirm');
}

function extractApiReason(arr, fallback) {
    if ($.isArray(arr) && arr.length && arr[0] && typeof arr[0] === 'object') {
        var row = arr[0];
        var raw = row.MESSAGE || row.MSG || row.REASON || row.ERROR || row.ErrorMessage || row.Detail || '';
        if ($.trim(String(raw))) return $.trim(String(raw));
        var res = $.trim(String(row.RESULT == null ? '' : row.RESULT));
        if (res && !/^(FALSE|0|FAIL|FAILED|ERROR)$/i.test(res)) return res;
    }
    return fallback;
}

function callApi(query, onDone) {
    setBusy(true);
    $.ajax({
        async: true,
        url: TrackUrl + query,
        type: 'POST',
        data: 'pData',
        timeout: 20000
    }).done(function (d) {
        onDone(isOk(d), toArray(d));
    }).fail(function (xhr) {
        var txt = (xhr && xhr.responseText) ? $.trim(String(xhr.responseText)) : '';
        var msg = (txt && txt.indexOf('<') === -1) ? txt.slice(0, 160) : 'Request failed. Please try again.';
        toast(msg, 'error');
    }).always(function () {
        setBusy(false);
    });
}


function refresh() {
    if (TrackState.busy) { TrackState.again = true; return; }
    if (document.hidden) { schedule(2000); return; }
    var g = getGrid();
    if (!g) { schedule(300); return; }
    TrackState.busy = true;
    var svc = String(ServiceCode);
    $.ajax({
        async: true,
        url: TrackUrl + 'Process=PORTERWITHLOCAITON&NAME=&SERVICEID=' + enc(Encrypt(svc)),
        type: 'POST',
        data: 'pData',
        timeout: 15000
    }).done(function (data) {
        if (svc === String(ServiceCode)) {
            TrackState.data = toArray(data);
            setLive(true);
            render(false);
        }
    }).fail(function () {
        setLive(false);
    }).always(function () {
        TrackState.busy = false;
        if (TrackState.again) {
            TrackState.again = false;
            refresh();
        } else {
            schedule(2000);
        }
    });
}

function schedule(ms) {
    clearTimeout(TrackState.timer);
    TrackState.timer = setTimeout(refresh, ms);
}

function refreshNow() {
    clearTimeout(TrackState.timer);
    TrackState.lastKey = '';
    TrackState.pressing = false;
    refresh();
}

function ShowPorter() {
    refreshNow();
}

function LoadGrid() {
    refreshNow();
}

function applyFilters(rows) {
    var t = TrackState.text.toLowerCase();
    return $.grep(rows, function (r) {
        if (TrackState.status !== 'ALL' && porterKind(r).toUpperCase() !== TrackState.status) return false;
        if (TrackState.floor && String(r.FLOOR) !== TrackState.floor) return false;
        if (TrackState.zone && String(r.ZONE) !== TrackState.zone) return false;
        if (TrackState.kitchen && String(r.KITCHEN) !== TrackState.kitchen) return false;
        if (t) {
            var hay = [r.NAME, r.FLOOR, r.ZONE, r.KITCHEN, r.STATUS].join(' ').toLowerCase();
            if (hay.indexOf(t) === -1) return false;
        }
        return true;
    });
}

function updateCounts() {
    var c = { ALL: 0, ACTIVE: 0, IDLE: 0, BREAK: 0, UNAVAILABLE: 0 };
    $.each(TrackState.data, function (_, r) {
        c.ALL++;
        c[porterKind(r).toUpperCase()]++;
    });
    var $sel = $('#fltStatus');
    if ($sel.length) {
        $sel.find('option[value="ALL"]').text('All Status (' + c.ALL + ')');
        $sel.find('option[value="ACTIVE"]').text('Active (' + c.ACTIVE + ')');
        $sel.find('option[value="IDLE"]').text('Idle (' + c.IDLE + ')');
        $sel.find('option[value="BREAK"]').text('Break (' + c.BREAK + ')');
        $sel.find('option[value="UNAVAILABLE"]').text('Unavailable (' + c.UNAVAILABLE + ')');
        $sel.val(TrackState.status || 'ALL');
    }
}

function uniqueValues(field) {
    var seen = {}, out = [];
    $.each(TrackState.data, function (_, r) {
        var v = $.trim(String(r[field] == null ? '' : r[field]));
        if (v !== '' && v !== '-' && !seen[v]) { seen[v] = 1; out.push(v); }
    });
    return out.sort(function (a, b) { return a.localeCompare(b, undefined, { numeric: true }); });
}

function fillSelect(id, label, values, current) {
    var h = '<option value="">' + esc(label) + '</option>';
    $.each(values, function (_, v) { h += '<option value="' + esc(v) + '">' + esc(v) + '</option>'; });
    $('#' + id).html(h).val($.inArray(current, values) > -1 ? current : '');
}

function syncOptions() {
    var f = uniqueValues('FLOOR'), z = uniqueValues('ZONE'), k = uniqueValues('KITCHEN');
    var key = ServiceCode + '|' + f.join('~') + '|' + z.join('~') + '|' + k.join('~');
    if (key === TrackState.optKey) return;
    TrackState.optKey = key;
    fillSelect('fltFloor', 'All floors', f, TrackState.floor);
    fillSelect('fltZone', 'All zones', z, TrackState.zone);
    fillSelect('fltKitchen', String(ServiceCode) === '3' ? 'All cleaning zones' : 'All kitchens', k, TrackState.kitchen);
    TrackState.floor = $('#fltFloor').val() || '';
    TrackState.zone = $('#fltZone').val() || '';
    TrackState.kitchen = $('#fltKitchen').val() || '';
}

function syncServiceLabels(ServiceID) {
    ServiceID = String(ServiceID);
    $('#fltKitchen').toggle(ServiceID === '2' || ServiceID === '3');
}

function render(force) {
    var g = getGrid();
    if (!g) return;
    syncOptions();
    updateCounts();
    var rows = applyFilters(TrackState.data);
    $('#tzShown').text(rows.length);
    $('#tzTotal').text(TrackState.data.length);
    var key = String(ServiceCode) + '|' + JSON.stringify(rows);
    if (!force && key === TrackState.lastKey) return;
    if (TrackState.pressing && !force) return;
    TrackState.lastKey = key;
    var mt = g.get_masterTableView();
    mt.set_dataSource(rows);
    mt.dataBind();
    ModifyService(g, ServiceCode);
}

function resetFilters() {
    TrackState.status = 'ALL';
    TrackState.text = '';
    TrackState.floor = '';
    TrackState.zone = '';
    TrackState.kitchen = '';
    TrackState.optKey = '';
    TrackState.lastKey = '';
    $('#TrackSearch').val('');
    $('#tzClear').hide();
    $('#fltStatus').val('ALL');
    $('#fltFloor,#fltZone,#fltKitchen').val('');
}

function ModifyService(gridTrack, ServiceID) {
    ServiceID = String(ServiceID);
    try {
        var mt = gridTrack.get_masterTableView();
        var col = mt.getColumnByUniqueName('KITCHEN');
        var idx = col.get_element().cellIndex;
        if (ServiceID === '2' || ServiceID === '3') {
            col.get_element().innerHTML = (ServiceID === '2') ? 'KITCHEN' : 'CLEANING<br/>ZONE';
            mt.showColumn(idx);
        } else {
            mt.hideColumn(idx);
        }
    } catch (e) { }
    syncServiceLabels(ServiceID);
}

function rowAttrs(r) {
    return ' data-pid="' + esc(r.pid) + '" data-rid="' + esc(r.rid) + '" data-tag="' + esc(r.tag) + '" data-mac="' + esc(r.mac) + '" data-name="' + esc(r.name) + '" data-etime="' + esc(r.etime) + '"';
}

function actBtn(act, icon, title, r, disabled, cls) {
    return '<button type="button" class="tz-act' + (cls ? ' ' + cls : '') + '" data-act="' + act + '" title="' + esc(title) + '" aria-label="' + esc(title) + '"' + rowAttrs(r) + (disabled ? ' disabled' : '') + '>' + TrackIcons[icon] + '</button>';
}

function switchBtn(act, on, disabled, title, r) {
    return '<button type="button" class="tz-switch' + (on ? ' is-on' : '') + '" data-act="' + act + '" title="' + esc(title) + '" aria-label="' + esc(title) + '" aria-pressed="' + (on ? 'true' : 'false') + '"' + rowAttrs(r) + (disabled ? ' disabled' : '') + '><span></span></button>';
}

function setCell(item, name, html) {
    var c = item.get_cell(name);
    if (c) c.innerHTML = html;
}

function DataBound(sender, args) {
    try {
        var item = args.get_item();
        var k = function (n) { return item.getDataKeyValue(n); };
        var row = {
            pid: k('PORTERID'),
            rid: k('REQUESTID'),
            tag: k('TAGID'),
            mac: k('MACID'),
            name: k('NAME'),
            etime: k('ENDTIME') == null ? '-' : String(k('ENDTIME'))
        };
        var isBreak = truthy(k('ISBREAK'));
        var isUnavail = truthy(k('ISUNAVAILABLE'));
        var hold = truthy(k('ENDHOLD'));
        var kind = porterKind({
            STATUS: k('STATUS'),
            ISBREAK: k('ISBREAK'),
            ISUNAVAILABLE: k('ISUNAVAILABLE'),
            REQUESTID: k('REQUESTID')
        });

        setCell(item, 'NAME', '<span class="tz-name' + (Number(k('SAMEZONE')) > 15 ? ' is-warn' : '') + '">' + esc(row.name) + '</span>');

        $.each(['FLOOR', 'ZONE', 'KITCHEN'], function (_, n) {
            var c = item.get_cell(n);
            if (!c) return;
            var t = $.trim($(c).text());
            c.innerHTML = (t === '' || t === '-') ? '<span class="tz-muted">&ndash;</span>' : '<span class="tz-tag">' + esc(t) + '</span>';
        });

        var cs = item.get_cell('STATUS');
        var st = cs ? $.trim($(cs).text()) : '';
        setCell(item, 'STATUS', '<span class="tz-st tz-st-' + kind + '">' + esc(st || kind) + '</span>');

        var cb = item.get_cell('BATTERYLEVEL');
        var bt = cb ? parseInt($.trim($(cb).text()), 10) : NaN;
        if (isNaN(bt)) {
            setCell(item, 'BATTERYLEVEL', '<span class="tz-muted">&ndash;</span>');
        } else {
            bt = Math.max(0, Math.min(100, bt));
            var lvl = bt <= 20 ? 'low' : (bt <= 50 ? 'mid' : 'high');
            setCell(item, 'BATTERYLEVEL', '<div class="tz-batt"><span class="tz-batt-bar"><i class="' + lvl + '" style="width:' + bt + '%"></i></span><em>' + bt + '%</em></div>');
        }

        var inTask = (kind === 'active' || Number(row.rid) > 0);
        var breakDisabled = inTask && !isBreak;
        var unavailDisabled = inTask && !isUnavail;
        var breakTitle = breakDisabled ? 'Porter is currently in a task' : (isBreak ? 'End break' : 'Start break');
        var unavailTitle = unavailDisabled ? 'Porter is currently in a task' : (isUnavail ? 'Mark available' : 'Mark not available');
        setCell(item, 'BREAK', switchBtn('break', isBreak, breakDisabled, breakTitle, row));
        setCell(item, 'ISUNAVAILABLE', switchBtn('unavailable', isUnavail, unavailDisabled, unavailTitle, row));

        if (row.etime === 'ON-HOLD') {
            setCell(item, 'ENDTIME', '<span class="tz-pill">ON-HOLD</span>');
        } else if (row.etime === '-' || row.etime === '') {
            setCell(item, 'ENDTIME', '<span class="tz-muted">&ndash;</span>');
        } else {
            setCell(item, 'ENDTIME', '<span class="tz-time">' + esc(row.etime) + '</span>' + actBtn('edittime', 'edit', 'Edit break end time', row, false, 'tz-act-sm'));
        }

        setCell(item, 'MESSAGE', actBtn('message', 'message', 'Send message', row, false));
        setCell(item, 'BUZZER', actBtn('buzzer', 'buzzer', 'Send buzzer', row, false));
        setCell(item, 'LOCATE', actBtn('locate', 'locate', 'Locate porter', row, !(!isBreak || row.etime === 'ON-HOLD')));
        setCell(item, 'RELEASE', actBtn('release', 'release', 'Release porter', row, !(Number(row.rid) > 0)));
        setCell(item, 'ENDSHIFT', hold ? '<span class="tz-pill">ON-HOLD</span>' : actBtn('endshift', 'power', 'End shift', row, false, 'tz-act-danger'));
    } catch (e) { }
}

function RowCreated(sender, args) { }

function readRow($b) {
    return {
        pid: $b.attr('data-pid'),
        rid: $b.attr('data-rid'),
        tag: $b.attr('data-tag'),
        mac: $b.attr('data-mac'),
        name: $b.attr('data-name'),
        etime: $b.attr('data-etime')
    };
}

function optimisticToggle(act, pid) {
    if (!pid) return;
    $.each(TrackState.data, function (_, r) {
        if (String(r.PORTERID) === String(pid)) {
            if (act === 'break') {
                r.ISBREAK = !truthy(r.ISBREAK);
            } else if (act === 'unavailable') {
                r.ISUNAVAILABLE = !truthy(r.ISUNAVAILABLE);
            }
        }
    });
    render(true);
}

function handleAction(act, r, $el) {
    var lockKey = (act === 'break' || act === 'unavailable') ? (act + '_' + String(r.pid || '')) : '';
    if (lockKey && TrackState.inFlight[lockKey]) return;

    switch (act) {
        case 'message':
            TrackState.msg = { name: r.name, tagId: r.tag, porterId: r.pid };
            $('#TextMessage').val('');
            $('#tzMsgCount').text('0');
            var s = getSumo();
            if (s) s.selectItem(0); else $('#search_TrackMsg').val('0');
            $('#MessageTo').text(r.name);
            ShowModalPopUp('ModalMessage');
            setTimeout(function () { setFocus('TextMessage'); }, 500);
            break;
        case 'buzzer':
            AskConfirm('Send buzzer', 'Send a buzzer alert to ' + r.name + '?', function () {
                callApi('Process=BUZZER&TAGID=' + enc(r.mac), function (ok) {
                    toast(ok ? 'Buzzer sent to ' + r.name : 'Buzzer could not be sent', ok ? 'success' : 'error');
                });
            });
            break;
        case 'locate':
            window.open('Popup.aspx?TagId=' + enc(r.tag) + '&Name=' + enc(r.name), 'TRACK_' + String(r.pid || r.tag).replace(/\W/g, '_'), 'directories=no,titlebar=yes,toolbar=no,location=no,status=no,menubar=no,scrollbars=no,resizable=no,width=1000,height=650');
            break;
        case 'release':
            if (!(Number(r.rid) > 0)) return;
            AskConfirm('Release porter', 'Release ' + r.name + ' from the current request?', function () {
                callApi('Process=RELEASEPORTER&PORTERID=' + enc(r.pid) + '&REQID=' + enc(r.rid), function (ok) {
                    toast(ok ? 'Porter released' : 'Porter could not be released', ok ? 'success' : 'error');
                    refreshNow();
                });
            });
            break;
        case 'break':
            if (!r.pid) return;
            if (Number(r.rid) > 0 && !truthy($el && $el.attr('aria-pressed'))) {
                toast('Porter is currently in a task (Request #' + r.rid + '). Cannot set break.', 'error');
                return;
            }
            TrackState.inFlight[lockKey] = true;
            if ($el && $el.length) $el.prop('disabled', true);
            callApi('Process=BREAK&PORTERID=' + enc(r.pid), function (ok, arr) {
                delete TrackState.inFlight[lockKey];
                if (!ok) {
                    var fallback = Number(r.rid) > 0
                        ? 'Porter is currently in a task (Request #' + r.rid + '). Cannot set break.'
                        : 'NO MORE BREAKS FOR THIS PORTER.';
                    toast(extractApiReason(arr, fallback), 'error');
                } else {
                    optimisticToggle('break', r.pid);
                }
                refreshNow();
            });
            break;
        case 'unavailable':
            if (!r.pid) return;
            if (Number(r.rid) > 0 && !truthy($el && $el.attr('aria-pressed'))) {
                toast('Porter is currently in a task (Request #' + r.rid + '). Cannot mark unavailable.', 'error');
                return;
            }
            TrackState.inFlight[lockKey] = true;
            if ($el && $el.length) $el.prop('disabled', true);
            callApi('Process=UNAVAILABLE&PORTERID=' + enc(r.pid), function (ok, arr) {
                delete TrackState.inFlight[lockKey];
                if (!ok) {
                    var fallback = Number(r.rid) > 0
                        ? 'Porter is currently in a task (Request #' + r.rid + '). Cannot mark unavailable.'
                        : 'Status could not be changed';
                    toast(extractApiReason(arr, fallback), 'error');
                } else {
                    optimisticToggle('unavailable', r.pid);
                }
                refreshNow();
            });
            break;
        case 'endshift':
            AskConfirm('End shift', 'Are you sure you want to end the shift for ' + r.name + '?', function () {
                callApi('Process=SHIFTEND&PORTERID=' + enc(r.pid), function (ok) {
                    toast(ok ? 'Shift ended' : 'Shift could not be ended', ok ? 'success' : 'error');
                    refreshNow();
                });
            });
            break;
        case 'edittime':
            var parts = String(r.etime).split(':');
            ETPorterID = r.pid;
            $('#PorName').text(r.name);
            $('#txtReqTime').val(parts.length > 1 ? parts[0] + ':' + parts[1] : '');
            ShowModalPopUp('ModalCancel');
            break;
    }
}

function SaveEndTime() {
    var v = $.trim($('#txtReqTime').val());
    if (v.length === 0) { $('#txtReqTime').focus(); return; }
    callApi('Process=SETENDTIME&PID=' + enc(ETPorterID) + '&ENDTIME=' + enc(v), function (ok) {
        HideModalPopUp('ModalCancel');
        if (ok) toast('Break end time updated', 'success');
        refreshNow();
    });
}

function SetEndTime() {
    SaveEndTime();
}

function selectedText(drpSumo) {
    var valSel = '';
    $('#' + drpSumo + ' option:selected').each(function () {
        valSel += $(this).text() + ',';
    });
    return valSel.replace('-- Select --,', '').replace(/.$/, '');
}

function OnChangeRemarks(ele, txtRemark) {
    var s = ele && ele.sumo;
    if (!s) return;
    var val = $(ele).val() || '';
    if (val.length > 1) s.unSelectItem(0);
    else if (val == '') s.selectItem(0);
}

function SendMessage() {
    var t = TrackState.msg;
    var name = String(sessionStorage.getItem('NAME') || '').toUpperCase();
    var preset = selectedText('search_TrackMsg');
    var reason = preset + '_' + $.trim($('#TextMessage').val());
    if (reason === '_') { $('#TextMessage').focus(); return; }
    var message = name + '  : ' + reason.replace(/\?/g, '^').replace(/&/g, '~');
    callApi('Process=SENDMESSAGE&MODE=INSERT&DeviceId=' + enc(t.tagId) + '&MESSAGE=' + enc(' ' + message) + '&UserId=' + enc(sessionStorage.getItem('ID') || '') + '&PorterId=' + enc(t.porterId) + '&SERVICEID=' + enc(Encrypt(ServiceCode)), function (ok) {
        if (ok) {
            HideModalPopUp('ModalMessage');
            toast('Message sent to ' + t.name, 'success');
        } else {
            toast('Message could not be sent', 'error');
        }
    });
}

function fillPreset(data) {
    var el = $('#search_TrackMsg')[0];
    if (!el) return;
    data = toArray(data);
    if (el.sumo) {
        $(el).html('');
        el.sumo.add('0', '-- Select --');
        el.sumo.reload();
        $.each(data, function (_, v) { el.sumo.add(v.ID, v.MESSAGE); });
        el.sumo.selectItem(0);
    } else {
        var h = '<option value="0">-- Select --</option>';
        $.each(data, function (_, v) { h += '<option value="' + esc(v.ID) + '">' + esc(v.MESSAGE) + '</option>'; });
        $(el).html(h).val('0');
    }
}

function LoadPresetValues() {
    var svc = String(ServiceCode);
    $.ajax({
        url: ServerBase + '/Master/Service/Service.aspx?Process=PRESET&ACTION=' + enc(Encrypt('PRESETMSGS')) + '&MSG=&GROUP=' + enc(Encrypt('MSG')) + '&ID=&SERVICEID=' + enc(Encrypt(svc)),
        type: 'POST',
        data: 'pData',
        timeout: 15000,
        success: function (data) {
            if (svc === String(ServiceCode)) fillPreset(data);
        },
        error: function () { }
    });
}

function setRootServices(ele) {
    $('.services-btn-icon').removeClass('active');
    $(ele).addClass('active');
    var rgb = $(ele).data('color');
    sessionStorage.setItem('ServiceCode', ServiceCode);
    var rgba = String(rgb).replace('rgb', 'rgba').replace(')', ', 0.1)');
    $(':root').css('--active-color', rgb);
    $(':root').css('--active-bg-color', rgba);
}

function bindToolbar() {
    var t = null;
    $('#TrackSearch').off('input').on('input', function () {
        var v = this.value;
        clearTimeout(t);
        t = setTimeout(function () {
            TrackState.text = $.trim(v);
            $('#tzClear').toggle(v.length > 0);
            render(true);
        }, 120);
    });
    $('#tzClear').off('click').on('click', function () {
        $('#TrackSearch').val('').focus();
        TrackState.text = '';
        $(this).hide();
        render(true);
    });
    $('#fltStatus').off('change').on('change', function () {
        TrackState.status = $(this).val() || 'ALL';
        render(true);
    });
    $('#fltFloor,#fltZone,#fltKitchen').off('change').on('change', function () {
        TrackState.floor = $('#fltFloor').val() || '';
        TrackState.zone = $('#fltZone').val() || '';
        TrackState.kitchen = $('#fltKitchen').val() || '';
        render(true);
    });
    $('#tzReset').off('click').on('click', function () {
        resetFilters();
        render(true);
    });
    $('#TextMessage').off('input').on('input', function () {
        $('#tzMsgCount').text(this.value.length);
    });
    $('#cfmOk').off('click').on('click', function () {
        var cb = TrackState.confirmCb;
        TrackState.confirmCb = null;
        HideModalPopUp('ModalConfirm');
        if (cb) cb();
    });
    $(document).off('keydown.tzEnter').on('keydown.tzEnter', '#form1 input:not([type=submit]):not([type=button])', function (e) {
        if (e.which === 13) e.preventDefault();
    });
}

function bindGridActions() {
    $(document).off('click.tzAct').on('click.tzAct', '.tz-grid [data-act]', function (e) {
        e.preventDefault();
        e.stopPropagation();
        var $b = $(this);
        if ($b.prop('disabled')) return;
        handleAction($b.attr('data-act'), readRow($b), $b);
    });
    $(document).off('mousedown.tzPress touchstart.tzPress').on('mousedown.tzPress touchstart.tzPress', '.tz-grid', function () {
        TrackState.pressing = true;
        clearTimeout(TrackState.pressTimer);
        TrackState.pressTimer = setTimeout(function () { TrackState.pressing = false; }, 1500);
    });
    $(document).off('mouseup.tzPress touchend.tzPress touchcancel.tzPress').on('mouseup.tzPress touchend.tzPress touchcancel.tzPress', function () {
        if (!TrackState.pressing) return;
        clearTimeout(TrackState.pressTimer);
        setTimeout(function () {
            TrackState.pressing = false;
            render(false);
        }, 250);
    });
    if (!TrackState.visBound) {
        TrackState.visBound = true;
        document.addEventListener('visibilitychange', function () {
            if (!document.hidden) refreshNow();
        });
    }
}

function InitTrackPage() {
    if (TrackState.initialized) return;
    TrackState.initialized = true;
    bindToolbar();
    bindGridActions();
    if (typeof InitChangePassword === 'function') InitChangePassword();

    $('.services-btn-icon').off('click.tzSvc').on('click.tzSvc', function () {
        ServiceCode = $(this).attr('id').replace('divService', '');
        callFrom = 'Parent';
        setRootServices(this);
        resetFilters();
        LoadPresetValues();
        refreshNow();
    });

    var saved = sessionStorage.getItem('ServiceCode');
    if (saved == null) {
        $('.services-btn-icon').first().trigger('click');
    } else {
        ServiceCode = (saved === '0') ? '1' : saved;
        sessionStorage.setItem('ServiceCode', ServiceCode);
        if ($('#divService' + ServiceCode).length) $('#divService' + ServiceCode).trigger('click');
        else $('.services-btn-icon').first().trigger('click');
    }
}

function redirectFloorwiseTrac() {
    window.open('FloorWiseTrack.aspx', '_blank', 'directories=no,titlebar=yes,toolbar=no,location=no,status=no,menubar=no,scrollbars=no,resizable=no,width=1500,height=750');
}

function LoadGridFloor() {
    var n = new Date(), daten = n.getDate() + '' + (n.getMonth() + 1) + '' + n.getFullYear() + '' + n.getTime() + '' + (n.getTime() + '' + n.getHours() + '' + n.getMinutes() + '' + n.getSeconds() + '' + n.getMilliseconds());
    var ka = Turl + 'Process=FLOORWISE&FLOORID=' + $('#drpFloor').val() + '&CurrentTime=' + daten;
    $.ajax({
        async: true,
        url: ka,
        type: 'POST',
        data: 'pData',
        dataType: 'json',
        success: function (data) {
            if (typeof (grid) != 'undefined' && grid != null) {
                var tableView = grid.get_masterTableView();
                tableView.set_dataSource(data);
                tableView.dataBind();
                if (data.length > 0) {
                    var Img = data[0].FLOORIMAGE;
                    if (Img.length > 0) $('#imgPorter').attr('src', '' + Img + '');
                    else $('#imgPorter').attr('src', '');
                } else {
                    $('#imgPorter').attr('src', '/track/images/map/' + $('#drpFloor option:selected').text() + '.jpg');
                }
            }
        },
        error: function () { }
    });
}

function setFocus(Id) {
    $('#' + Id).focus();
}

function OnchangeMessage(ele) {
    var selectedValue = $(ele).val();
    $('#TextMessage').css('display', (selectedValue == '0') ? 'inline-block' : 'none');
}

function MsgAll() {
    $('#TextMessage').val('');
    $('#MessageTo').text('ALL');
    ShowModalPopUp('ModalMessage');
    setTimeout(function () { setFocus('TextMessage'); }, 500);
}

function BuzzerAll() {
    setBusy(true);
    $.ajax({
        async: true,
        url: Turl + 'Process=BUZZERALL',
        type: 'POST',
        data: 'pData',
        dataType: 'json'
    }).done(function (d) {
        if (isOk(d)) toast('Buzzer sent to all porters', 'success');
    }).always(function () {
        setBusy(false);
    });
}

function OnchangeFloor(ele) {
    return $(ele).val();
}

function LoadFloor() {
    $.ajax({
        async: true,
        url: hurl + 'Service/Service.aspx?Process=GETFLOOR',
        type: 'POST',
        data: 'pData',
        dataType: 'json',
        success: function (data) {
            $('#drpFloor').find('option').remove().end();
            $.each(data, function (i, item) {
                $('#drpFloor').append($('<option/>').val(data[i].FloorId).text(data[i].FloorName));
            });
        },
        error: function () { }
    });
}

function Redirect(RedirectTo) {
    window.location = RedirectTo;
}

$(function () {
    if (typeof TrackGridId !== 'undefined') InitTrackPage();
});