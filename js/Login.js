var HospitalList = [];
var selectedHospital = null;
var errorTimer = null;
var SEARCH_THRESHOLD = 6;

function escapeHtml(value) {
    return String(value === null || value === undefined ? '' : value).replace(/[&<>"']/g, function (ch) {
        return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#039;' }[ch];
    });
}

function RaiseInvalid(message) {
    clearTimeout(errorTimer);
    $('#LblLoginError').text(message || 'The credentials you entered are incorrect.');
    $('#errorBar').addClass('show');
    $('#password').val('');
    $('#authBtn').prop('disabled', true);
    $('#userid').addClass('input-error').focus();

    errorTimer = setTimeout(function () {
        $('#errorBar').removeClass('show');
        $('#userid').removeClass('input-error');
        $('#password').removeClass('input-error');
        var blocked = ISMULTITENANT && HospitalList.length === 0;
        $('#authBtn').prop('disabled', blocked);
    }, 2500);
}

function smoothRedirect(url) {
    window.location = url;
}

function LoadMultiTenantFlag(done) {
    $.ajax({
        type: 'POST',
        url: 'Login.aspx/GetIsMultiTenant',
        data: '{}',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (res) {
            ISMULTITENANT = res && res.d ? 1 : 0;
        },
        error: function () {
            ISMULTITENANT = 0;
        },
        complete: function () {
            if (done) done();
        }
    });
}

function LoadHospitals(done) {
    if (!ISMULTITENANT) {
        HospitalList = [];
        if (done) done();
        return;
    }

    $.ajax({
        type: 'POST',
        url: 'Login.aspx/GetHospitals',
        data: '{}',
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (res) {
            HospitalList = (res && res.d) || [];
        },
        error: function (xhr, status, err) {
            console.error('GetHospitals failed:', status, err, xhr.responseText);
            HospitalList = [];
        },
        complete: function () {
            if (done) done();
        }
    });
}

function getLockedHospital() {
    if (!ISMULTITENANT || !HospitalList.length) return null;

    var q = new URLSearchParams(window.location.search).get('hospital');
    if (!q) return null;

    var match = HospitalList.filter(function (h) {
        return h.HospitalCode && h.HospitalCode.toLowerCase() === q.toLowerCase();
    });
    return match.length ? match[0] : null;
}

function applyHospitalFilter() {
    var term = $.trim($('#hospitalSearch').val()).toLowerCase();
    var visible = 0;
    $('#hospitalList .hospital-option').each(function () {
        var match = !term || String($(this).attr('data-search')).indexOf(term) > -1;
        $(this).toggleClass('is-hidden', !match);
        if (match) visible++;
    });
    $('#hospitalEmpty').toggle(visible === 0);
}

function renderHospitals() {
    var $list = $('#hospitalList');
    var $wrap = $('#hospitalWrap');
    var $search = $('#hospitalSearchWrap');

    if (!ISMULTITENANT) {
        $wrap.hide();
        selectedHospital = null;
        return;
    }

    $wrap.show();

    if (!HospitalList || HospitalList.length === 0) {
        $list.html('<div class="hospital-none">No hospitals configured.</div>');
        $search.hide();
        $('#authBtn').prop('disabled', true);
        return;
    }

    var locked = getLockedHospital();
    var items = locked ? [locked] : HospitalList.slice().sort(function (a, b) {
        return (a.SortOrder || 0) - (b.SortOrder || 0);
    });

    var html = '';
    items.forEach(function (h, i) {
        var code = escapeHtml(h.HospitalCode || '');
        var name = escapeHtml(h.DisplayName || 'Unknown Hospital');
        var sub = escapeHtml(h.Subtitle || 'Hospital');
        var logo = escapeHtml(h.LogoPath || '');
        var key = escapeHtml((name + ' ' + sub + ' ' + code).toLowerCase());

        html +=
            '<label class="hospital-option" for="hosp' + i + '" data-search="' + key + '">' +
            '<input type="radio" id="hosp' + i + '" name="hospital" value="' + code + '"' + (i === 0 ? ' checked' : '') + '>' +
            '<div class="hospital-card">' +
            '<img src="' + logo + '" alt="' + name + '">' +
            '<span class="hospital-name">' + name + '</span>' +
            '<span class="hospital-sub">' + sub + '</span>' +
            '</div>' +
            '</label>';
    });

    $list.html(html);
    $list.toggleClass('is-single', items.length === 1);
    $wrap.toggleClass('is-many', items.length > SEARCH_THRESHOLD);
    $search.toggle(items.length > SEARCH_THRESHOLD);
    $('#hospitalEmpty').hide();
    $('#hospitalSearch').val('');
    $('#authBtn').prop('disabled', false);

    var checked = $list.find('input[name="hospital"]:checked').val();
    if (checked) selectedHospital = checked;

    $list.off('change.hospital').on('change.hospital', 'input[name="hospital"]', function () {
        selectedHospital = $(this).val();
    });

    $('#hospitalSearch').off('input.hospital').on('input.hospital', applyHospitalFilter);
}

function callCheckUser(userPlain, pwdPlain, hospitalCode) {
    ShowModalPopUp('ModalLoading');

    var UsID = encodeURIComponent(Encrypt(userPlain)),
        pwd = encodeURIComponent(Encrypt(pwdPlain));

    var url = ServiceURL + 'Service.aspx?Process=CHECKUSER&USERNAME=' + UsID + '&PWD=' + pwd;

    if (ISMULTITENANT) {
        url += '&HOSPITAL=' + encodeURIComponent(Encrypt(hospitalCode));
    }

    $.ajax({
        async: true,
        url: url,
        type: 'POST',
        data: 'pData',
        dataType: 'json',
        success: function (data) {
            if (!data || !data.length || !data[0].RESULT || data[0].RESULT === 'FALSE') {
                HideModalPopUp('ModalLoading');
                RaiseInvalid();
                return;
            }

            var parts = String(data[0].RESULT).split('_');
            var redirectUrl = parts[parts.length - 1];

            ['HOSPITAL', 'HOSPITAL_NAME', 'HOSPITAL_ADDRESS', 'HOSPITAL_LOGO', 'ROLE_PAGES_RESULT', 'MENU_RESULT'].forEach(function (k) {
                sessionStorage.removeItem(k);
            });
            if (hospitalCode) sessionStorage.setItem('HOSPITAL', hospitalCode);
            sessionStorage.setItem('ID', parts[0]);
            sessionStorage.setItem('NAME', parts[1]);
            sessionStorage.setItem('ROLE', parts[3]);
            sessionStorage.setItem('ROLENAME', parts[5]);
            sessionStorage.setItem('LURL', redirectUrl);

            if (redirectUrl && redirectUrl.indexOf('.aspx') > -1) {
                smoothRedirect(redirectUrl);
            } else {
                HideModalPopUp('ModalLoading');
                RaiseInvalid('Login successful, but no landing page was provided.');
            }
        },
        error: function (xhr, status, err) {
            console.error('CHECKUSER failed:', status, err, xhr.responseText);
            HideModalPopUp('ModalLoading');
            RaiseInvalid('Connection error. Please try again.');
        }
    });
}

function ValidateLogin() {
    var userid = $('#userid'), Password = $('#password');

    if (userid.val().length === 0) {
        userid.addClass('input-error').focus();
        return false;
    }
    userid.removeClass('input-error');

    if (Password.val().length === 0) {
        Password.addClass('input-error').focus();
        return false;
    }
    Password.removeClass('input-error');

    if (ISMULTITENANT) {
        selectedHospital = $('input[name="hospital"]:checked').val() || selectedHospital;
        if (!selectedHospital) {
            RaiseInvalid('Please select a hospital.');
            return false;
        }
        callCheckUser(userid.val(), Password.val(), selectedHospital);
    } else {
        callCheckUser(userid.val(), Password.val(), null);
    }
    return false;
}

function autoLoginFromQuery() {
    if (!ISMULTITENANT) return;

    var p = new URLSearchParams(window.location.search);
    if (!p.has('lp') || !p.has('lu')) return;

    var locked = getLockedHospital();
    var h = (locked && locked.HospitalCode) || $('input[name="hospital"]:checked').val();
    if (!h) return;

    callCheckUser(Base64.decode(p.get('lu')), Base64.decode(p.get('lp')), h);
}

function Encrypt(Value) {
    var key = CryptoJS.enc.Utf8.parse(CryptoKey);
    var iv = CryptoJS.enc.Utf8.parse(CryptoPwd);

    return CryptoJS.AES.encrypt(CryptoJS.enc.Utf8.parse(Value), key, {
        keySize: 128 / 8,
        iv: iv,
        mode: CryptoJS.mode.CBC,
        padding: CryptoJS.pad.Pkcs7
    });
}

function ShowModalPopUp(ModalId) {
    $('#' + ModalId).stop(true, true).css('display', 'flex');
}

function HideModalPopUp(ModalId) {
    $('#' + ModalId).fadeOut(300);
}

$(document).ready(function () {
    if (typeof ISMULTITENANT === 'undefined') {
        ISMULTITENANT = 0;
    }

    $('#formLogin').on('submit', function (e) {
        e.preventDefault();
        ValidateLogin();
    });

    $('#userid, #password').on('input', function () {
        $(this).removeClass('input-error');
    });

    LoadMultiTenantFlag(function () {
        LoadHospitals(function () {
            renderHospitals();
            autoLoginFromQuery();
        });
    });
});