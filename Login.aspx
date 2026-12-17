<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>DIAL 50 | AI Healthcare System</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="icon" href="favicon.png" />
    <link rel="stylesheet" href="fontawesome/css/all.min.css">

<style>
    *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
    html { background: #04222F; -webkit-text-size-adjust: 100%; text-size-adjust: 100%; }
    body.login-screen { min-height: 100vh; font-family: 'Plus Jakarta Sans', 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif; color: #102A36; -webkit-font-smoothing: antialiased; }
    /* only the hospital photo, on its own fixed layer so it never flickers */
    body.login-screen::before {
        content: ''; position: fixed; top: 0; right: 0; bottom: 0; left: 0; z-index: -1;
        background-color: #04222F;
        background-image: linear-gradient(90deg, rgba(3,30,42,.94) 0%, rgba(3,38,52,.80) 45%, rgba(3,38,52,.45) 100%), url('images/login-img_old.png');
        background-size: cover; background-position: center; background-repeat: no-repeat;
    }
    input, button, label { font-family: inherit; }

    .shell { display: flex; flex-direction: column; min-height: 100vh; padding: 28px 5vw 18px; }
    .stage { flex: 1 0 auto; display: flex; align-items: center; justify-content: space-between; gap: 48px; width: 100%; max-width: 1280px; margin: 0 auto; }

    /* ===== Left: text only, straight on the photo ===== */
    .intro { flex: 1 1 0; min-width: 0; max-width: 620px; color: #fff; }
    .wordmark { display: flex; align-items: center; flex-wrap: wrap; gap: 14px; margin-bottom: 40px; }
    .wordmark b { font-size: 30px; font-weight: 800; letter-spacing: 5px; white-space: nowrap; }
    .wordmark b em { font-style: normal; color: #FDB913; }
    .wordmark span { padding-left: 14px; border-left: 2px solid rgba(255,255,255,.35); font-size: 11px; font-weight: 700; letter-spacing: 2px; line-height: 1.7; text-transform: uppercase; color: #CFE3EA; }
    .intro h1 { font-size: 46px; font-weight: 800; line-height: 1.15; letter-spacing: -1px; }
    .intro h1 em { display: block; font-style: normal; color: #FDB913; }
    .intro p { max-width: 500px; margin-top: 16px; font-size: 15px; line-height: 1.7; color: #D3E5EC; }
    .feat-list { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); grid-gap: 22px 28px; gap: 22px 28px; margin-top: 38px; list-style: none; }
    .feat-list li { padding-top: 14px; border-top: 1px solid rgba(255,255,255,.22); font-size: 13.5px; font-weight: 700; }
    .feat-list span { display: block; margin-top: 3px; font-size: 12px; font-weight: 500; color: #AFC9D3; }

    /* ===== Right: sign-in card ===== */
    .login-card { flex: 0 0 440px; max-width: 100%; background: #fff; border-top: 5px solid #FDB913; border-radius: 16px; box-shadow: 0 30px 70px rgba(0,0,0,.45); }
    .signin-pane { padding: 34px 38px 28px; }
    .footer { max-width: 1280px; width: 100%; margin: 14px auto 0; font-size: 11.5px; color: #AFC9D3; }

    .hospital-select-wrap { margin-bottom: 18px; }
    .chosen { display: flex; align-items: center; gap: 12px; width: 100%; padding: 9px 12px 9px 9px; border: 1px solid #BFE0E9; border-radius: 12px; background: #EAF6F9; color: #5F7484; font-size: 12px; text-align: left; cursor: pointer; }
    .chosen:hover { border-color: #007A9A; }
    .chosen:focus-visible { outline: 3px solid #007A9A; outline-offset: 2px; }
    .chosen:disabled { cursor: default; border-color: #BFE0E9; }
    .chosen img { flex-shrink: 0; width: 64px; height: 44px; object-fit: cover; border-radius: 8px; background: #CFE3EA; }
    .chosen > span { flex: 1; min-width: 0; }
    .chosen strong { display: block; font-size: 14px; color: #04475B; overflow-wrap: anywhere; word-break: break-word; }
    .chosen .change { flex: 0 0 auto; font-size: 12px; font-weight: 800; color: #007A9A; }
    .chosen:disabled .change { display: none; }
    .no-hospital { padding: 14px; text-align: center; font-size: 13px; color: #A5281B; border: 1px dashed #E3B5AF; border-radius: 12px; }

    /* ===== Hospital picker window ===== */
    .picker { display: none; position: fixed; top: 0; right: 0; bottom: 0; left: 0; z-index: 9000; align-items: center; justify-content: center; padding: 16px; background: rgba(2,28,38,.78); }
    .picker.open { display: flex; }
    .picker-box { display: flex; flex-direction: column; width: 100%; max-width: 900px; max-height: 100%; padding: 22px; border-radius: 18px; background: #fff; box-shadow: 0 30px 70px rgba(0,0,0,.45); }
    .picker-head { display: flex; align-items: center; justify-content: space-between; gap: 12px; margin-bottom: 14px; }
    .picker-head h2 { font-size: 19px; font-weight: 800; color: #04475B; }
    .picker-close { flex-shrink: 0; width: 38px; height: 38px; border: 0; border-radius: 50%; background: #EEF3F6; color: #102A36; font-size: 20px; cursor: pointer; }
    .hospital-search { display: none; position: relative; margin-bottom: 12px; }
    .hospital-search i { position: absolute; left: 14px; top: 50%; margin-top: -7px; font-size: 14px; color: #5F7484; pointer-events: none; }
    .hospital-search input { display: block; width: 100%; height: 42px; padding: 0 12px 0 40px; border: 1px solid #C9D6DE; border-radius: 10px; background: #fff; font-size: 14px; color: #102A36; outline: none; }
    .hospital-search input:focus { border-color: #007A9A; box-shadow: 0 0 0 3px rgba(0,122,154,.18); }

    .hospital-options { display: grid; grid-template-columns: repeat(auto-fill, minmax(180px, 1fr)); grid-auto-rows: max-content; align-content: start; grid-gap: 12px; gap: 12px; flex: 1 1 auto; min-height: 0; overflow-y: auto; padding: 4px; scrollbar-width: thin; scrollbar-color: #9DB6C2 transparent; }
    .hospital-options::-webkit-scrollbar { width: 8px; }
    .hospital-options::-webkit-scrollbar-thumb { background: #9DB6C2; border-radius: 8px; }
    .hospital-options.is-single { grid-template-columns: minmax(0, 220px); justify-content: center; align-content: center; }
    .hospital-option { display: block; position: relative; min-width: 0; cursor: pointer; }
    .hospital-option.is-hidden { display: none; }
    .hospital-option input { position: absolute; opacity: 0; pointer-events: none; }
    .hospital-card { position: relative; display: flex; flex-direction: column; align-items: center; height: 100%; padding: 8px 8px 10px; background: #fff; border: 2px solid #E1E8ED; border-radius: 14px; text-align: center; }
    .hospital-card img { display: block; width: 100%; height: 104px; object-fit: cover; border-radius: 9px; background: #E9F0F3; }
    .hospital-name { max-width: 100%; margin-top: 8px; font-size: 12.5px; font-weight: 800; line-height: 1.3; overflow-wrap: anywhere; word-break: break-word; }
    .hospital-sub { margin-top: 2px; font-size: 10px; font-weight: 700; letter-spacing: .6px; text-transform: uppercase; color: #5F7484; }
    .hospital-option:hover .hospital-card { border-color: #7FB3C4; }
    .hospital-option input:focus-visible + .hospital-card { box-shadow: 0 0 0 3px rgba(0,122,154,.45); }
    .hospital-option input:checked + .hospital-card { border-color: #007A9A; background: #EAF6F9; }
    .hospital-option input:checked + .hospital-card::after { content: '\2713'; position: absolute; top: 4px; right: 4px; width: 24px; height: 24px; display: flex; align-items: center; justify-content: center; border: 2px solid #fff; border-radius: 50%; background: #FDB913; font-size: 13px; font-weight: 800; }
    .hospital-none, .hospital-empty { grid-column: 1 / -1; padding: 20px 12px; text-align: center; font-size: 13px; color: #A5281B; border: 1px dashed #E3B5AF; border-radius: 12px; }
    .hospital-empty { display: none; margin-top: 8px; color: #5F7484; border-color: #C9D6DE; }

    .form-title { font-size: 26px; font-weight: 800; color: #04475B; letter-spacing: -.3px; }
    .form-subtitle { margin: 4px 0 18px; font-size: 13px; line-height: 1.55; color: #5F7484; }
    .error-bar { display: none; align-items: center; gap: 10px; margin-bottom: 14px; padding: 11px 14px; border: 1px solid #F3C6C1; border-left: 4px solid #C0392B; border-radius: 10px; background: #FDF0EF; font-size: 12.5px; }
    .error-bar.show { display: flex; }
    .error-bar i { color: #C0392B; }
    #LblLoginError { font-weight: 700; color: #A5281B; }
    .field { margin-bottom: 16px; }
    .field-label { display: block; margin-bottom: 7px; font-size: 13px; font-weight: 700; }
    .control { position: relative; }
    .control > i { position: absolute; left: 15px; top: 50%; margin-top: -7px; font-size: 14px; color: #007A9A; pointer-events: none; }
    body.login-screen input.dial-input { display: block; width: 100%; height: 48px; padding: 0 46px 0 42px; border: 1px solid #C9D6DE; border-radius: 10px; background: #fff; font-size: 16px; color: #102A36; outline: none; -webkit-appearance: none; appearance: none; }
    body.login-screen input.dial-input:focus { border-color: #007A9A; box-shadow: 0 0 0 3px rgba(0,122,154,.18); }
    body.login-screen input.dial-input.input-error { border-color: #C0392B; box-shadow: 0 0 0 3px rgba(192,57,43,.14); }
    body.login-screen input.dial-input::placeholder { color: #8296A3; font-size: 14px; }
    input::-ms-reveal { display: none; }
    .eye { position: absolute; right: 4px; top: 4px; width: 40px; height: 40px; border: 0; border-radius: 8px; background: transparent; color: #5F7484; cursor: pointer; }
    .eye:hover, .eye:focus-visible { background: #EEF3F6; }
    body.login-screen input.dial-btn { display: block; width: 100%; height: 50px; margin-top: 4px; border: 0; border-radius: 10px; background: #04475B; color: #fff; font-family: inherit; font-size: 15px; font-weight: 800; letter-spacing: .5px; cursor: pointer; -webkit-appearance: none; appearance: none; }
    body.login-screen input.dial-btn:hover { background: #007A9A; }
    body.login-screen input.dial-btn:focus-visible { outline: 3px solid #FDB913; outline-offset: 2px; }
    body.login-screen input.dial-btn:disabled { background: #C9D6DE; color: #5F7484; cursor: not-allowed; }
    .sec-row { display: flex; justify-content: center; align-items: center; flex-wrap: wrap; gap: 6px; margin-top: 18px; font-size: 11.5px; font-weight: 600; color: #5F7484; text-align: center; }
    .sec-row i { color: #1E9E62; }

    /* ===== Loaders ===== */
    .page-loader { position: fixed; top: 0; right: 0; bottom: 0; left: 0; z-index: 9999; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 24px; background: #fff; }
    .loader-name { font-size: 30px; font-weight: 800; letter-spacing: 5px; color: #04475B; }
    .loader-track { width: 180px; height: 4px; border-radius: 4px; background: #E1E8ED; overflow: hidden; }
    .loader-fill { width: 40%; height: 100%; background: #04475B; animation: loaderSlide 1.1s ease-in-out infinite; }
    @keyframes loaderSlide { 0% { transform: translateX(-100%); } 100% { transform: translateX(250%); } }
    .auth-modal { display: none; position: fixed; top: 0; right: 0; bottom: 0; left: 0; z-index: 10000; align-items: center; justify-content: center; padding: 16px; background: rgba(2,28,38,.72); }
    .auth-modal-box { padding: 34px 54px; border-radius: 18px; background: #fff; text-align: center; box-shadow: 0 24px 60px rgba(0,0,0,.35); }
    .spinner { width: 54px; height: 54px; margin: 0 auto 16px; border: 4px solid #E1E8ED; border-top-color: #007A9A; border-radius: 50%; animation: spin 1s linear infinite; }
    @keyframes spin { to { transform: rotate(360deg); } }
    .loading-title { font-size: 15px; font-weight: 800; color: #04475B; }
    .loading-sub { display: block; margin-top: 4px; font-size: 12px; color: #5F7484; }

    /* ===== Screen sizes ===== */
    @media (max-width: 980px) {
        .shell { padding: 24px 16px 14px; }
        .stage { flex-direction: column; justify-content: center; gap: 22px; }
        .intro { flex: 0 0 auto; width: 100%; max-width: 440px; text-align: center; }
        .wordmark { justify-content: center; margin-bottom: 14px; }
        .intro h1 { font-size: 26px; }
        .intro h1 em { display: inline; }
        .intro p, .feat-list { display: none; }
        .login-card { flex: 0 0 auto; width: 100%; max-width: 440px; }
        .footer { text-align: center; }
    }
    @media (max-width: 480px) {
        .shell { padding: 18px 10px 12px; }
        .wordmark b { font-size: 24px; }
        .wordmark span { font-size: 9.5px; }
        .intro h1 { font-size: 21px; }
        .signin-pane { padding: 24px 18px 20px; }
        .picker { padding: 8px; }
        .picker-box { padding: 14px 10px; }
        .hospital-options { grid-template-columns: repeat(2, minmax(0, 1fr)); }
        .hospital-card img { height: 80px; }
    }
    @media (min-width: 981px) and (max-height: 720px) {
        .shell { padding-top: 14px; padding-bottom: 10px; }
        .wordmark { margin-bottom: 20px; }
        .intro h1 { font-size: 36px; }
        .feat-list { margin-top: 22px; gap: 14px 24px; }
        .signin-pane { padding: 18px 32px 14px; }
        .form-subtitle { margin-bottom: 12px; }
        .hospital-select-wrap { margin-bottom: 12px; }
        .field { margin-bottom: 10px; }
        body.login-screen input.dial-input { height: 42px; }
        .eye { width: 34px; height: 34px; }
        body.login-screen input.dial-btn { height: 44px; }
        .sec-row { margin-top: 10px; }
        .footer { margin-top: 8px; }
    }
</style>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet" />

    <script src="js/jquery-3.6.4.min.js"></script>
    <script language="javascript" type="text/javascript">
        var ISMULTITENANT = 0;
        var ServiceURL = '<%=ConfigurationManager.AppSettings["HTTP"].ToString()%>' + '://' + '<%=ConfigurationManager.AppSettings["EPEServer"].ToString()%>' + ':' + '<%=ConfigurationManager.AppSettings["AppPort"].ToString()%>' + "/Login/Service/",
            CryptoKey = '<%=ConfigurationManager.AppSettings["CryptoKey"].ToString()%>',
            ConProtocol = '<%=ConfigurationManager.AppSettings["HTTP"].ToString()%>',
            CryptoPwd = '<%=ConfigurationManager.AppSettings["CryptoIV"].ToString()%>';

        var Base64 = {
            _keyStr: "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=",
            encode: function (e) {
                var t = "", n, r, i, s, o, u, a, f = 0;
                e = Base64._utf8_encode(e);
                while (f < e.length) {
                    n = e.charCodeAt(f++); r = e.charCodeAt(f++); i = e.charCodeAt(f++);
                    s = n >> 2; o = (n & 3) << 4 | r >> 4; u = (r & 15) << 2 | i >> 6; a = i & 63;
                    if (isNaN(r)) { u = a = 64; } else if (isNaN(i)) { a = 64; }
                    t = t + this._keyStr.charAt(s) + this._keyStr.charAt(o) + this._keyStr.charAt(u) + this._keyStr.charAt(a);
                }
                return t;
            },
            decode: function (e) {
                var t = "", n, r, i, s, o, u, a, f = 0;
                e = e.replace(/[^A-Za-z0-9+/=]/g, "");
                while (f < e.length) {
                    s = this._keyStr.indexOf(e.charAt(f++)); o = this._keyStr.indexOf(e.charAt(f++));
                    u = this._keyStr.indexOf(e.charAt(f++)); a = this._keyStr.indexOf(e.charAt(f++));
                    n = s << 2 | o >> 4; r = (o & 15) << 4 | u >> 2; i = (u & 3) << 6 | a;
                    t = t + String.fromCharCode(n);
                    if (u != 64) { t = t + String.fromCharCode(r); }
                    if (a != 64) { t = t + String.fromCharCode(i); }
                }
                return Base64._utf8_decode(t);
            },
            _utf8_encode: function (e) {
                e = e.replace(/\r\n/g, "\n");
                var t = "";
                for (var n = 0; n < e.length; n++) {
                    var r = e.charCodeAt(n);
                    if (r < 128) { t += String.fromCharCode(r); }
                    else if (r > 127 && r < 2048) { t += String.fromCharCode(r >> 6 | 192); t += String.fromCharCode(r & 63 | 128); }
                    else { t += String.fromCharCode(r >> 12 | 224); t += String.fromCharCode(r >> 6 & 63 | 128); t += String.fromCharCode(r & 63 | 128); }
                }
                return t;
            },
            _utf8_decode: function (e) {
                var t = "", n = 0, r = 0, c2 = 0, c3 = 0;
                while (n < e.length) {
                    r = e.charCodeAt(n);
                    if (r < 128) { t += String.fromCharCode(r); n++; }
                    else if (r > 191 && r < 224) { c2 = e.charCodeAt(n + 1); t += String.fromCharCode((r & 31) << 6 | c2 & 63); n += 2; }
                    else { c2 = e.charCodeAt(n + 1); c3 = e.charCodeAt(n + 2); t += String.fromCharCode((r & 15) << 12 | (c2 & 63) << 6 | c3 & 63); n += 3; }
                }
                return t;
            }
        };

        function disableBack() { window.history.forward(); }
        window.onload = disableBack;
        window.onpageshow = function (evt) { if (evt.persisted) disableBack(); };

        $(document).ready(function () {
            // The loader stays until the hospital list has arrived, so the page does not jump
            function showPage() {
                $('#pageLoader').fadeOut(200);
                showChosenHospital();
            }
            $(document).one('ajaxStop', showPage);
            setTimeout(showPage, 6000);

            function showChosenHospital() {
                var $all = $('#hospitalList input[name="hospital"]');
                var $card = $all.filter(':checked').closest('.hospital-option');
                $('#openPicker').toggle($card.length > 0).prop('disabled', $all.length < 2);
                $('#noHospital').toggle($card.length === 0);
                $('#chosenName').text($card.find('.hospital-name').text());
                if ($card.length) $('#chosenLogo').attr('src', $card.find('img').attr('src'));
            }
            $('#hospitalList').on('change', 'input[name="hospital"]', showChosenHospital);

            function openPicker() {
                $('#hospitalSearch').val('').trigger('input');
                $('#hospitalPicker').addClass('open');
                var $focus = $('#hospitalSearch:visible');
                ($focus.length ? $focus : $('#hospitalList input:checked')).focus();
            }
            function closePicker(next) {
                $('#hospitalPicker').removeClass('open');
                $(next).focus();
            }
            $('#openPicker').on('click', openPicker);
            $('#closePicker').on('click', function () { closePicker('#openPicker'); });
            $('#hospitalPicker').on('click', function (e) {
                if (e.target === this) closePicker('#openPicker');
            });
            // a mouse or touch pick closes the window; arrow keys only move the selection
            $('#hospitalList').on('click', '.hospital-card', function () {
                var radio = $(this).prev('input').prop('checked', true).trigger('change');
                selectedHospital = radio.val();
                closePicker('#userid');
            });
            $('#hospitalPicker').on('keydown', function (e) {
                if (e.key === 'Escape') closePicker('#openPicker');
                if ((e.key === 'Enter' || e.key === ' ') && $(e.target).is('input[type="radio"]')) {
                    e.preventDefault();
                    closePicker('#userid');
                }
                if (e.key === 'Tab') {
                    var $items = $(this).find('button, input[type="search"], input:checked').filter(':visible, :checked');
                    var last = $items.length - 1, at = $items.index(e.target);
                    if (e.shiftKey && at <= 0) { e.preventDefault(); $items.eq(last).focus(); }
                    else if (!e.shiftKey && at === last) { e.preventDefault(); $items.eq(0).focus(); }
                }
            });

            $('#togglePassword').on('click', function () {
                var hidden = $('#password').attr('type') === 'password';
                $('#password').attr('type', hidden ? 'text' : 'password');
                $(this).attr('aria-label', hidden ? 'Hide password' : 'Show password')
                    .find('i').toggleClass('fa-eye', !hidden).toggleClass('fa-eye-slash', hidden);
            });

            var protocol = location.protocol.replace(":", "");
            if ((typeof ConProtocol === "undefined") || (ConProtocol !== protocol)) {
                window.location = ((typeof ConProtocol === "undefined") ? "https" : ConProtocol) + "://" + window.location.host + "/Login.aspx";
            }

            $('#userid').focus();
        });
    </script>
</head>

<body class="login-screen" ondragstart="return false;" ondrop="return false;">

    <div id="pageLoader" class="page-loader">
        <span class="loader-name">DIAL 50</span>
        <div class="loader-track">
            <div class="loader-fill"></div>
        </div>
    </div>

    <div class="shell">

        <main class="stage">
            <section class="intro">
                <div class="wordmark">
                    <b>DIAL <em>50</em></b>
                    <span>AI Healthcare<br>System</span>
                </div>
                <h1>Intelligent care, <em>precisely delivered.</em></h1>
                <p>A unified clinical intelligence platform engineered for modern healthcare operations across the globe.</p>
                <ul class="feat-list">
                    <li>Neural Task Allocation<span>AI-driven workflow distribution</span></li>
                    <li>Predictive Analytics<span>Real-time clinical decision support</span></li>
                    <li>Encrypted Infrastructure<span>End-to-end data protection</span></li>
                    <li>AI Decision Engine<span>Adaptive intelligence at the core</span></li>
                </ul>
            </section>

            <div class="login-card">
                <div class="signin-pane">
                    <h2 class="form-title">Welcome back</h2>
                    <p class="form-subtitle">Sign in with your username and password.</p>

                    <div class="hospital-select-wrap" id="hospitalWrap" style="display: none;">
                        <button type="button" class="chosen" id="openPicker" aria-haspopup="dialog">
                            <img id="chosenLogo" src="data:image/gif;base64,R0lGODlhAQABAAAAACw=" alt="">
                            <span>Signing in to<strong id="chosenName"></strong></span>
                            <span class="change">Change</span>
                        </button>
                        <div class="no-hospital" id="noHospital" style="display: none;">No hospitals configured.</div>

                        <div class="picker" id="hospitalPicker" role="dialog" aria-modal="true" aria-labelledby="pickerTitle">
                            <div class="picker-box">
                                <div class="picker-head">
                                    <h2 id="pickerTitle">Select your hospital</h2>
                                    <button type="button" class="picker-close" id="closePicker" aria-label="Close">&times;</button>
                                </div>
                                <div class="hospital-search" id="hospitalSearchWrap">
                                    <i class="fas fa-search"></i>
                                    <input type="search" id="hospitalSearch" placeholder="Search hospital" autocomplete="off" spellcheck="false" aria-label="Search hospital">
                                </div>
                                <div class="hospital-options" id="hospitalList">
                                </div>
                                <div class="hospital-empty" id="hospitalEmpty">No hospital matches your search.</div>
                            </div>
                        </div>
                    </div>

                    <div id="errorBar" class="error-bar" role="alert">
                        <i class="fas fa-exclamation-circle"></i>
                        <span id="errorMsg">
                            <label id="LblLoginError">Incorrect username or password. Please try again.</label></span>
                    </div>

                    <form id="formLogin" novalidate>
                        <div class="field">
                            <label class="field-label" for="userid">Username</label>
                            <div class="control">
                                <i class="fas fa-user"></i>
                                <input id="userid" class="dial-input" type="text"
                                    placeholder="Enter your username"
                                    autocomplete="username" autocapitalize="none" spellcheck="false">
                            </div>
                        </div>

                        <div class="field">
                            <label class="field-label" for="password">Password</label>
                            <div class="control">
                                <i class="fas fa-lock"></i>
                                <input id="password" class="dial-input" type="password"
                                    placeholder="Enter your password"
                                    autocomplete="current-password">
                                <button type="button" class="eye" id="togglePassword" aria-label="Show password"><i class="fas fa-eye"></i></button>
                            </div>
                        </div>

                        <input id="authBtn" type="submit" class="dial-btn" value="Sign In">
                    </form>

                    <div class="sec-row">
                        <i class="fas fa-lock"></i>
                        256-bit encrypted &nbsp;&middot;&nbsp; Secure session &nbsp;&middot;&nbsp; Compliance-ready
                    </div>
                </div>
            </div>
        </main>

        <footer class="footer">ICEGEN &copy; 2026 &nbsp;&middot;&nbsp; v1.0 AI Core</footer>
    </div>

    <div id="ModalLoading" class="auth-modal" role="dialog" style="display: none;">
        <div class="auth-modal-box">
            <div class="spinner"></div>
            <p class="loading-title">Authenticating...</p>
            <span class="loading-sub">Securing your session</span>
        </div>
    </div>

<script src="Scripts/bootstrap.min.js" type="text/javascript"></script>
<script src="js/aes.js" type="text/javascript"></script>
<script src="js/Login.js" type="text/javascript"></script>
</body>
</html>
