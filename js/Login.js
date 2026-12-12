function RaiseInvalid(message) {

    if (message) {
        $("#LblLoginError").text(message);
    } else {
        $("#LblLoginError").text("The credentials you entered are incorrect.");
    }

    $('#errorBar').css('display', 'flex').css('visibility', 'visible');

    $("#password").val('');

    $('#authBtn').prop('disabled', true);

    if (!$("#userid").val()) {
        $('#userid').addClass('input-error');
    }
    if (!$("#password").val()) {
        $('#password').addClass('input-error');
    }

    $("#userid").focus();

    setTimeout(function () {
        $('#errorBar').fadeOut(300); 

        $('#userid').removeClass('input-error');
        $('#password').removeClass('input-error');

        $('#errorBar').css('display', 'none').css('visibility', 'hidden');
        $('#authBtn').prop('disabled', false);
    }, 1000);
}
function SetFalse() {
    $("#LblLoginError").css('visibility', 'hidden');
}

function smoothRedirect(url) {
    $('body').fadeOut(300, function () {
        window.location = url;
    });
}

function ValidateLogin() {
    var userid = $("#userid"), Password = $("#password");
    if (userid.val().length === 0) {
        $('#userid').addClass('input-error');

        RaiseInvalid('User Identifier is required.');

        userid.focus();

        return false;
    }
    else if (Password.val().length === 0) {
        $('#password').addClass('input-error');

        RaiseInvalid('Access Key is required.');

        Password.focus();

        return false;
    }
    else {
        ShowModalPopUp('ModalLoading');
        var UsID = encodeURIComponent(Encrypt(userid.val())), pwd = encodeURIComponent(Encrypt(Password.val()));
        $.ajax({
            async: true,
            url: ServiceURL + "Service.aspx?Process=CHECKUSER&USERNAME=" + UsID + "&PWD=" + pwd + "",
            type: 'POST',
            data: 'pData',
            dataType: 'json',
            success: function (data) {
                if (data[0].RESULT !== 'FALSE') {
                    var LandingURL = data[0].RESULT.split('_')[9];
                    sessionStorage.setItem('ID', data[0].RESULT.split('_')[0]);
                    sessionStorage.setItem('NAME', data[0].RESULT.split('_')[1]);
                    sessionStorage.setItem('PASSWORD', Base64.encode(data[0].RESULT.split('_')[2]));
                    sessionStorage.setItem('ROLE', data[0].RESULT.split('_')[3]);
                    sessionStorage.setItem('EXPIRY', data[0].RESULT.split('_')[4]);
                    sessionStorage.setItem('ROLENAME', data[0].RESULT.split('_')[5]);
                    sessionStorage.setItem('DEFAULTLOCID', data[0].RESULT.split('_')[6]);
                    sessionStorage.setItem('DEFAULTLOC', data[0].RESULT.split('_')[7]);

                    sessionStorage.setItem('SESSIONID', data[0].RESULT.split('_')[8]);

                    sessionStorage.setItem('LURL', LandingURL);

                    smoothRedirect(LandingURL);
                }
                else
                    RaiseInvalid();
                HideModalPopUp('ModalLoading');

            },
            error: function (data) {

            }

        });
    }
}

function Encrypt(Value) {
    var key = CryptoJS.enc.Utf8.parse(CryptoKey);
    var iv = CryptoJS.enc.Utf8.parse(CryptoPwd);

    var encryptedVal = CryptoJS.AES.encrypt(CryptoJS.enc.Utf8.parse(Value), key,
        {
            keySize: 128 / 8,
            iv: iv,
            mode: CryptoJS.mode.CBC,
            padding: CryptoJS.pad.Pkcs7
        });
    return encryptedVal;
}


//function ShowModalPopUp(ModalId) {
//    $('#' + ModalId).modal('show');
//}
//function HideModalPopUp(ModalId) {
//    $('#' + ModalId).modal('hide');
//}

function ShowModalPopUp(ModalId) {
    $('#' + ModalId).css('display', 'flex');
}

function HideModalPopUp(ModalId) {
    $('#' + ModalId).fadeOut(300);
}