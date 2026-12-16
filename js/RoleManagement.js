var Tenantconfiguration = 1;
var FoodDashboardConfig = 1;
var dataSet = [];
var allRoles = [];
var allDepartments = [];
var currentPage = 1;
var rowsPerPage = 10;
var isEditMode = false;
var editRoleId = null;
var deleteRoleId = null;
var currentPermissions = {};

var permissionList = [
    { id: '1', key: 'HOME', label: 'Home', group: 'Core' },
    { id: '2', key: 'TRACK', label: 'Track', group: 'Core' },
    { id: '3', key: 'REPORTS', label: 'Reports', group: 'Core' },
    { id: '4', key: 'ROUTINE', label: 'Planner', group: 'Core' },
    { id: '5', key: 'PORTER', label: 'Operative Master', group: 'Masters' },
    { id: '6', key: 'TASKTYPE', label: 'Task Types', group: 'Masters' },
    { id: '7', key: 'LOCATIONS', label: 'Location Master', group: 'Masters' },
    { id: '8', key: 'UPLOAD', label: 'Upload Tasks', group: 'System' },
    { id: '9', key: 'GROUP', label: 'Group Master', group: 'Masters' },
    { id: '10', key: 'REMARKS', label: 'Remarks Master', group: 'Masters' },
    { id: '11', key: 'USERS', label: 'User Master', group: 'Masters' },
    { id: '12', key: 'ROLES', label: 'Role Master', group: 'Masters' },
    { id: '13', key: 'P3RFORMLOGS', label: 'P3rform Logs / Food Request', group: 'System' },
    { id: '14', key: 'BREAKS', label: 'Breaks', group: 'System' },
    { id: '15', key: 'STARTCOMPLETE', label: 'StartComplete', group: 'System' },
    { id: '16', key: 'CANCELTASK', label: 'CancelTask', group: 'System' },
    { id: '17', key: 'EQUIPMENT', label: 'Equipment Master', group: 'Masters' },
    { id: '18', key: 'DEPARTMENT', label: 'Department Master', group: 'Masters' },
    { id: '19', key: 'DIETTYPES', label: 'Diet Types', group: 'Food Dashboard' },
    { id: '20', key: 'MENUMASTER', label: 'Menu Master', group: 'Food Dashboard' },
    { id: '21', key: 'PATIENT', label: 'Patient', group: 'Food Dashboard' },
    { id: '22', key: 'KITCHEN', label: 'Kitchen', group: 'Food Dashboard' },
    { id: '23', key: 'ORDERS', label: 'Orders', group: 'Food Dashboard' },
    { id: '24', key: 'PREORDERSHEETS', label: 'Pre-Order Sheets', group: 'Food Dashboard' },
    { id: '25', key: 'MENUDOCKET', label: 'Menu Docket', group: 'Food Dashboard' },
    { id: '26', key: 'DELIVERIES', label: 'Deliveries', group: 'Food Dashboard' },
    { id: '27', key: 'DASHBOARD', label: 'Dashboard', group: 'Food Dashboard' },
    { id: '28', key: 'USERMANAGEMENT', label: 'User Management', group: 'Food Dashboard' },
    { id: '29', key: 'PATIENTSATISFACTION', label: 'Satisfaction', group: 'Food Dashboard' },
    { id: '30', key: 'KITCHENORDERREPORT', label: 'OrderReport', group: 'Food Dashboard' },
    { id: '31', key: 'MYSTATION', label: 'MyStation', group: 'Food Dashboard' },
    { id: '32', key: 'DELIVERYMASTER', label: 'Delivery Master', group: 'Masters' },
    { id: '33', key: 'ASSEMBLER', label: 'Assembler', group: 'Food Dashboard' },
    { id: '34', key: 'DISCHARGEFEEDBACK', label: 'Feedback', group: 'Food Dashboard' },
    { id: '35', key: 'SERVINGMASTER', label: 'Serving Master', group: 'Masters' },
    { id: '36', key: 'AUDITLOG', label: 'Audit Log', group: 'Masters' },
    { id: '37', key: 'QUALITY', label: 'Quality', group: 'System' },
    { id: '38', key: 'DIETITIANPREORDER', label: 'Dietitian Pre Order', group: 'Food Dashboard' },
    { id: '39', key: 'DIETREPORT', label: 'Diet Report', group: 'Food Dashboard' },
    { id: '40', key: 'LIVEORDERS', label: 'Live Orders', group: 'Food Dashboard' },
    { id: '41', key: 'ALLERGYMASTER', label: 'Allergy Master', group: 'Masters' },
    { id: '42', key: 'TRAYVERIFICATION', label: 'Tray Verification', group: 'Food Dashboard' },
    { id: '43', key: 'MEALORDERLIST', label: 'Meal Order List', group: 'Food Dashboard' },
    { id: '44', key: 'WARDMASTER', label: 'Ward Master', group: 'Masters' }
];

var changePwdArrError = ["ErCurrent", "ErPassword", "ErCPassword"];

function getRolesTableColCount() {
    var cols = $('.roles-table thead th').length;
    return cols > 0 ? cols : 5;
}

function getRolesEmptyRowHtml(message, withSpinner) {
    var colSpan = getRolesTableColCount();
    var iconHtml = withSpinner ? '<i class="fas fa-spinner fa-spin"></i> ' : '';
    return '<tr><td colspan="' + colSpan + '" style="text-align:center; padding:30px; color:#888;">' +
        iconHtml + escapeHtml(message) + '</td></tr>';
}

function applyTenantConfigurationTab() {
    var showTenantTab = Number(Tenantconfiguration) === 1 || Tenantconfiguration === true;
    var $tenantTabBtn = $('#rolePageTabs .page-tab[data-tab="tenant"]');

    if (showTenantTab) {
        $tenantTabBtn.show();
    } else {
        $tenantTabBtn.hide();
        if ($tenantTabBtn.hasClass('active')) {
            $tenantTabBtn.removeClass('active');
            $('#rolePageTabs .page-tab[data-tab="roles"]').addClass('active');
            $('#tabTenant').removeClass('active');
            $('#tabRoles').addClass('active');
        }
    }
}

function getPermissionGroups() {
    var groups = {};
    permissionList.forEach(function (perm) {
        var groupName = perm.group || 'Other';
        if (!groups[groupName]) {
            groups[groupName] = [];
        }
        groups[groupName].push(perm.id);
    });
    return groups;
}

function getPermissionFlag(item, perm) {
    var aliases = [perm.key];
    if (perm.key === 'P3RFORMLOGS') aliases.push('FOODREQUEST');
    if (perm.key === 'STARTCOMPLETE') aliases.push('STARTCOMPLETE_TASK');

    for (var i = 0; i < aliases.length; i++) {
        var alias = aliases[i];
        if (item[alias] !== undefined && item[alias] !== null) {
            return item[alias];
        }
    }
    if (item[perm.id] !== undefined && item[perm.id] !== null) {
        return item[perm.id];
    }
    return 0;
}

function loadDepartments(callback) {
    var encProcess = Encrypt('GETDEPARTMENTS');
    var url = hurl + "Service/Service.aspx?Process=" + encodeURIComponent(encProcess);

    $.ajax({
        url: url,
        type: 'POST',
        data: 'pData',
        dataType: 'json',
        timeout: 30000,
        success: function (response) {
            var rows = Array.isArray(response) ? response : (response && Array.isArray(response.departments) ? response.departments : []);
            allDepartments = rows.map(function (d) {
                var id = d.DEPARTMENTID != null ? d.DEPARTMENTID : (d.DepartmentId != null ? d.DepartmentId : (d.id != null ? d.id : ''));
                var name = d.DEPARTMENTNAME || d.DepartmentName || d.name || '';
                return {
                    id: String(id).trim(),
                    name: String(name).trim()
                };
            }).filter(function (d) {
                return d.id !== '' && d.name !== '';
            });

            renderDepartmentCheckboxes([]);
            if (allRoles.length > 0) {
                filterRoles();
            }
            if (typeof callback === 'function') callback();
        },
        error: function () {
            $('#deptCheckboxList').html('<div class="dept-empty-msg">Failed to load departments</div>');
            if (typeof callback === 'function') callback();
        }
    });
}

function renderDepartmentCheckboxes(selectedIds) {
    var selectedSet = new Set((selectedIds || []).map(function (id) {
        return String(id).trim();
    }));

    var $container = $('#deptCheckboxList');
    $container.empty();

    if (!allDepartments || allDepartments.length === 0) {
        $container.html('<div class="dept-empty-msg">No departments available</div>');
        updateDepartmentDropdownLabel();
        return;
    }

    allDepartments.forEach(function (dept) {
        var checked = selectedSet.has(dept.id) ? ' checked' : '';
        var html =
            '<label class="dept-checkbox-item">' +
            '<input type="checkbox" class="dept-checkbox-input" value="' + escapeHtml(dept.id) + '"' + checked + ' />' +
            '<span>' + escapeHtml(dept.name) + '</span>' +
            '</label>';
        $container.append(html);
    });

    updateDepartmentDropdownLabel();
}

function setSelectedDepartmentIds(idsArray) {
    var selectedSet = new Set((idsArray || []).map(function (id) {
        return String(id).trim();
    }).filter(Boolean));

    $('.dept-checkbox-input').each(function () {
        var val = String($(this).val()).trim();
        $(this).prop('checked', selectedSet.has(val));
    });

    updateDepartmentDropdownLabel();
}

function getSelectedDepartmentIds() {
    var ids = [];
    $('.dept-checkbox-input:checked').each(function () {
        var val = String($(this).val()).trim();
        if (val && ids.indexOf(val) === -1) {
            ids.push(val);
        }
    });
    return ids.join(',');
}

function updateDepartmentDropdownLabel() {
    var checkedNames = [];
    $('.dept-checkbox-input:checked').each(function () {
        var labelText = $(this).closest('.dept-checkbox-item').find('span').text().trim();
        if (labelText) checkedNames.push(labelText);
    });

    if (checkedNames.length === 0) {
        $('#deptDropdownText').text('Select Departments');
    } else if (checkedNames.length <= 2) {
        $('#deptDropdownText').text(checkedNames.join(', '));
    } else {
        $('#deptDropdownText').text(checkedNames.length + ' Departments Selected');
    }
}

function getDepartmentBadgesHtml(departmentIdsRaw) {
    var ids = String(departmentIdsRaw || '')
        .split(',')
        .map(function (id) { return id.trim(); })
        .filter(Boolean);

    if (ids.length === 0) {
        return '<span class="dept-badge empty">No department</span>';
    }

    var deptLookup = {};
    allDepartments.forEach(function (d) {
        deptLookup[String(d.id).trim()] = d.name;
    });

    var labels = ids.map(function (id) {
        return deptLookup[id] || id;
    });

    var maxVisible = 3;
    var visibleLabels = labels.slice(0, maxVisible);
    var html = visibleLabels.map(function (label) {
        return '<span class="dept-badge">' + escapeHtml(label) + '</span>';
    }).join('');

    if (labels.length > maxVisible) {
        html += '<span class="dept-badge empty">+' + (labels.length - maxVisible) + ' more</span>';
    }

    return html;
}

function Encrypt(Value) {
    try {
        var key = CryptoJS.enc.Utf8.parse(CryptoKey);
        var iv = CryptoJS.enc.Utf8.parse(CryptoPwd);
        var encryptedVal = CryptoJS.AES.encrypt(CryptoJS.enc.Utf8.parse(Value), key, {
            keySize: 128 / 8,
            iv: iv,
            mode: CryptoJS.mode.CBC,
            padding: CryptoJS.pad.Pkcs7
        });
        return encryptedVal.toString();
    } catch (e) {
        console.error("Encrypt error:", e);
        return Value;
    }
}

function encryptAES(text) {
    if (!text) return '';
    try {
        var key = CryptoJS.enc.Utf8.parse('9090909090909090');
        var iv = CryptoJS.enc.Utf8.parse('9090909090909090');
        var encrypted = CryptoJS.AES.encrypt(text.toString(), key, {
            iv: iv,
            mode: CryptoJS.mode.CBC,
            padding: CryptoJS.pad.Pkcs7
        });
        return encodeURIComponent(encrypted.toString());
    } catch (e) {
        return text;
    }
}

function ShowModalPopUp(modalId) {
    if (typeof $('#' + modalId).modal === 'function') {
        $('#' + modalId).modal('show');
    } else {
        $('#' + modalId).modal('toggle');
    }
}

function HideModalPopUp(modalId) {
    if (typeof $('#' + modalId).modal === 'function') {
        $('#' + modalId).modal('hide');
    }
}

function OpenChangePassword() {
    $('#TxtCurPassword').val('');
    $('#TxtPassword').val('');
    $('#TxtConfirmPassword').val('');
    ClearChangePasswordErrors();
    ResetChangePasswordIndicators();
    ShowModalPopUp('ModalChangepwd');
}

function ResetChangePasswordIndicators() {
    $('#letter').removeClass('valid').addClass('invalid');
    $('#capital').removeClass('valid').addClass('invalid');
    $('#splChar').removeClass('valid').addClass('invalid');
    $('#number').removeClass('valid').addClass('invalid');
    $('#length').removeClass('valid').addClass('invalid');
}

function ClearChangePasswordErrors() {
    $.each(changePwdArrError, function (i, val) {
        $('#' + val).css('visibility', 'hidden');
    });
}

function InitChangePasswordValidation() {
    var myInput = document.getElementById("TxtPassword");
    var letter = document.getElementById("letter");
    var capital = document.getElementById("capital");
    var number = document.getElementById("number");
    var length = document.getElementById("length");
    var splCharv = document.getElementById("splChar");

    if (myInput) {
        myInput.onkeyup = function () {
            if (myInput.value.match(/[a-z]/g)) {
                letter.classList.remove("invalid");
                letter.classList.add("valid");
            } else {
                letter.classList.remove("valid");
                letter.classList.add("invalid");
            }

            if (myInput.value.match(/[!@#$%^&*()\-+.]/g)) {
                splCharv.classList.remove("invalid");
                splCharv.classList.add("valid");
            } else {
                splCharv.classList.remove("valid");
                splCharv.classList.add("invalid");
            }

            if (myInput.value.match(/[A-Z]/g)) {
                capital.classList.remove("invalid");
                capital.classList.add("valid");
            } else {
                capital.classList.remove("valid");
                capital.classList.add("invalid");
            }

            if (myInput.value.match(/[0-9]/g)) {
                number.classList.remove("invalid");
                number.classList.add("valid");
            } else {
                number.classList.remove("valid");
                number.classList.add("invalid");
            }

            if (myInput.value.length >= 12) {
                length.classList.remove("invalid");
                length.classList.add("valid");
            } else {
                length.classList.remove("valid");
                length.classList.add("invalid");
            }
        };
    }
}

function IsChangePasswordStrong(password) {
    var isValid = true;

    if (password.match(/[a-z]/)) {
        $('#letter').removeClass('invalid').addClass('valid');
    } else {
        $('#letter').removeClass('valid').addClass('invalid');
        isValid = false;
    }

    if (password.match(/[A-Z]/)) {
        $('#capital').removeClass('invalid').addClass('valid');
    } else {
        $('#capital').removeClass('valid').addClass('invalid');
        isValid = false;
    }

    if (password.match(/[!@#$%^&*()\-+.]/)) {
        $('#splChar').removeClass('invalid').addClass('valid');
    } else {
        $('#splChar').removeClass('valid').addClass('invalid');
        isValid = false;
    }

    if (password.match(/[0-9]/)) {
        $('#number').removeClass('invalid').addClass('valid');
    } else {
        $('#number').removeClass('valid').addClass('invalid');
        isValid = false;
    }

    if (password.length >= 12) {
        $('#length').removeClass('invalid').addClass('valid');
    } else {
        $('#length').removeClass('valid').addClass('invalid');
        isValid = false;
    }

    return isValid;
}

function ValidateChangePassword() {
    var currentPassword = $('#TxtCurPassword').val().trim();
    var newPassword = $('#TxtPassword').val().trim();
    var confirmPassword = $('#TxtConfirmPassword').val().trim();
    var userId = sessionStorage.getItem('ID');

    ClearChangePasswordErrors();

    if (!currentPassword) {
        $('#ErCurrent').css('visibility', 'visible');
        $('#TxtCurPassword').focus();
        return false;
    }

    if (!newPassword) {
        $('#ErPassword').css('visibility', 'visible');
        $('#TxtPassword').focus();
        return false;
    }

    if (!IsChangePasswordStrong(newPassword)) {
        $('#ErPassword').css('visibility', 'visible');
        $('#TxtPassword').focus();
        return false;
    }

    if (!confirmPassword) {
        $('#ErCPassword').css('visibility', 'visible');
        $('#TxtConfirmPassword').focus();
        return false;
    }

    if (newPassword !== confirmPassword) {
        $('#ErCPassword').css('visibility', 'visible');
        $('#TxtConfirmPassword').focus();
        return false;
    }

    if (!userId) {
        alert('User ID missing, please login again.');
        return false;
    }

    var changeBtn = $('.export-link a');
    var originalText = changeBtn.html();
    if (changeBtn.length) {
        changeBtn.html('Changing...').css('opacity', '0.7');
    }

    var processName = 'ChangePassword';
    var encProcess = Encrypt(processName).toString();
    var encUserId = Encrypt(userId.toString()).toString();
    var encNewPassword = Encrypt(newPassword).toString();

    var url = '/Master/Service/Service.aspx?Process=' + encodeURIComponent(encProcess);

    $.ajax({
        type: 'POST',
        url: url,
        data: JSON.stringify({
            USERID: encUserId,
            PWD: encNewPassword
        }),
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function (response) {
            if (changeBtn.length) {
                changeBtn.html(originalText).css('opacity', '1');
            }

            if (!response.success) {
                var err = response.data && response.data.ERROR;
                alert('Failed to change password. ' + (err ? err : 'Please try again.'));
                return;
            }

            var result = response.data.RESULT;
            var error = response.data.ERROR;

            if (result === "TRUE") {
                $('#ModalChangepwd').modal('hide');
                alert('Password changed successfully! You will be redirected to login.');
                setTimeout(function () {
                    window.location = '../Login.aspx';
                }, 3000);
            } else {
                alert('Failed to change password. ' + (error ? error : 'Please try again.'));
            }
        },
        error: function (xhr, status, error) {
            if (changeBtn.length) {
                changeBtn.html(originalText).css('opacity', '1');
            }
            console.error('Error changing password:', error);
            alert('An error occurred while changing password. Please try again.');
        }
    });

    return false;
}

$(document).ready(function () {
    var userName = sessionStorage.getItem('NAME') || '';
    var userRole = sessionStorage.getItem('ROLENAME') || '';

    $('#spndepNursname').text(userName);
    $('#spnUserTypeLabel').text(userRole);
    $('#spanUserName').text(userName);
    $('#hfUserName').val(userName);
    $('#hfUserRole').val(userRole);

    applyTenantConfigurationTab();
    InitChangePasswordValidation();
    loadDepartments();
    loadRoles();

    $('#btnDeptDropdown').on('click', function (e) {
        e.preventDefault();
        e.stopPropagation();
        $('#deptMultiSelect').toggleClass('open');
        $('#deptDropdownMenu').toggleClass('open');
    });

    $(document).on('click', function (e) {
        if (!$(e.target).closest('#deptMultiSelect').length) {
            $('#deptMultiSelect').removeClass('open');
            $('#deptDropdownMenu').removeClass('open');
        }
    });

    $('#btnSelectAllDepts').on('click', function (e) {
        e.preventDefault();
        setSelectedDepartmentIds(allDepartments.map(function (d) { return d.id; }));
    });

    $('#btnClearDepts').on('click', function (e) {
        e.preventDefault();
        setSelectedDepartmentIds([]);
    });

    $(document).on('change', '.dept-checkbox-input', function () {
        updateDepartmentDropdownLabel();
    });

    $('#ModalChangepwd').on('hidden.bs.modal', function () {
        $('#TxtCurPassword').val('');
        $('#TxtPassword').val('');
        $('#TxtConfirmPassword').val('');
        ClearChangePasswordErrors();
        ResetChangePasswordIndicators();
    });

    $('#TxtConfirmPassword').keypress(function (e) {
        if (e.which === 13) {
            ValidateChangePassword();
            return false;
        }
    });

    $('#btnCreateRole').on('click', function (e) {
        e.preventDefault();
        openCreateRoleModal();
    });

    $('#closeRoleModalBtn, #cancelRoleBtn').on('click', function (e) {
        e.preventDefault();
        closeCreateRoleModal();
    });

    $('#createRoleModal').on('click', function (e) {
        if (e.target === this) {
            closeCreateRoleModal();
        }
    });

    $('#createRoleBtn').on('click', function () {
        if (isEditMode) {
            updateRole();
        } else {
            createRole();
        }
    });

    $('#btnRefresh').on('click', function () {
        var btn = $(this);
        btn.addClass('spinning');
        loadDepartments(function () {
            loadRoles(function () {
                btn.removeClass('spinning');
                ShowToast('Roles refreshed successfully!', 'success');
            });
        });
    });

    var searchTimer;
    $('#txtSearchRole').on('keyup', function () {
        clearTimeout(searchTimer);
        searchTimer = setTimeout(function () {
            filterRoles();
        }, 300);
    });

    $('#ddlStatusFilter').on('change', function () {
        filterRoles();
    });

    $(document).on('click', '.edit-btn', function (e) {
        e.preventDefault();
        e.stopPropagation();
        var roleId = $(this).data('roleid');
        if (roleId) {
            editRole(roleId);
        }
        return false;
    });

    $(document).on('click', '.delete-btn', function (e) {
        e.preventDefault();
        e.stopPropagation();
        var roleId = $(this).data('roleid');
        if (roleId) {
            deleteRole(roleId);
        }
        return false;
    });

    $('#btnKeepRole').on('click', function () {
        closeDeleteModal();
    });

    $('#btnYesDelete').on('click', function () {
        if (deleteRoleId) {
            confirmDeleteRole(deleteRoleId);
        }
        closeDeleteModal();
    });

    $('#deleteModalOverlay').on('click', function () {
        closeDeleteModal();
    });

    $(document).on('keydown', function (e) {
        if (e.key === 'Escape') {
            $('#deptMultiSelect').removeClass('open');
            $('#deptDropdownMenu').removeClass('open');
            if ($('#createRoleModal').hasClass('active')) {
                closeCreateRoleModal();
            }
            if ($('#deleteModal').hasClass('show')) {
                closeDeleteModal();
            }
        }
        if ((e.ctrlKey || e.metaKey) && e.key === 'f') {
            e.preventDefault();
            $('#txtSearchRole').focus();
        }
    });
});

function openCreateRoleModal() {
    isEditMode = false;
    editRoleId = null;
    resetCreateRoleModal();
    $('#createRoleModal').addClass('active');
    $('body').css('overflow', 'hidden');
}

function closeCreateRoleModal() {
    $('#deptMultiSelect').removeClass('open');
    $('#deptDropdownMenu').removeClass('open');
    $('#createRoleModal').removeClass('active');
    $('body').css('overflow', '');
    resetCreateRoleModal();
}

function resetCreateRoleModal() {
    $('#roleName').val('');
    $('#chkActive').prop('checked', true);
    $('#createRoleBtn').html('<i class="fas fa-plus-circle"></i> Create Role');
    $('#modalIcon').attr('src', '../images/roles-icon.png');
    $('#modalTitleText').text('Create Role');
    isEditMode = false;
    editRoleId = null;
    currentPermissions = {};
    renderDepartmentCheckboxes([]);
    renderPermissions();
    $('#roleName').removeClass('error');
}

function openDeleteModal(roleId, roleName) {
    deleteRoleId = roleId;
    $('#deleteRoleName').text(roleName);
    $('#deleteModal').addClass('show');
    $('#deleteModalOverlay').addClass('show');
    $('body').css('overflow', 'hidden');
}

function closeDeleteModal() {
    $('#deleteModal').removeClass('show');
    $('#deleteModalOverlay').removeClass('show');
    $('body').css('overflow', '');
    deleteRoleId = null;
}

function renderPermissions() {
    var container = $('#permissionsGrid');
    container.empty();

    var groups = getPermissionGroups();
    var groupOrder = Object.keys(groups);
    groupOrder.forEach(function (groupName) {
        if (groupName === 'Food Dashboard' && Number(FoodDashboardConfig) === 0) {
            return;
        }

        var groupPerms = groups[groupName] || [];
        if (groupPerms.length > 0) {
            var groupHtml = '<div class="permission-group"><div class="permission-group-title">' + escapeHtml(groupName) + '</div><div class="permission-group-grid">';
            groupPerms.forEach(function (permId) {
                var perm = permissionList.find(function (p) { return p.id === permId; });
                if (perm) {
                    var isChecked = currentPermissions[perm.key] === true;
                    var imgSrc = isChecked ? '../images/CCheck.png' : '../images/CNoCheck.png';
                    groupHtml += `
                        <div class="permission-item" data-perm="${perm.key}">
                            <img src="${imgSrc}" class="perm-icon" onclick="togglePermission(this, '${perm.key}')" />
                            <span class="perm-label">${escapeHtml(perm.label)}</span>
                        </div>
                    `;
                }
            });
            groupHtml += '</div></div>';
            container.append(groupHtml);
        }
    });
}

function togglePermission(ele, permKey) {
    var src = $(ele).attr('src');
    var isChecked = src === '../images/CCheck.png';
    var newSrc = isChecked ? '../images/CNoCheck.png' : '../images/CCheck.png';
    $(ele).attr('src', newSrc);
    currentPermissions[permKey] = !isChecked;
}

function getPermissionsTree() {
    var treeParts = [];
    permissionList.forEach(function (perm) {
        if (perm.group === 'Food Dashboard' && Number(FoodDashboardConfig) === 0) {
            return;
        }

        if (currentPermissions[perm.key] === true) {
            treeParts.push(perm.id);
        }
    });
    return treeParts.join('_');
}

function loadRoles(callback) {
    $('#tblRolesBody').html(getRolesEmptyRowHtml('Loading roles...', true));

    var encProcess = encryptAES('GETROLESWEBUSER');
    var encSearch = encryptAES('');
    var encPageIndex = encryptAES('0');
    var encPageSize = encryptAES('100');

    var url = hurl + "Service/Service.aspx?Process=" + encProcess +
        "&SEARCH=" + encSearch +
        "&PageIndex=" + encPageIndex +
        "&PageSize=" + encPageSize;

    $.ajax({
        url: url,
        type: 'POST',
        data: 'pData',
        dataType: 'json',
        timeout: 30000,
        success: function (response) {
            if (response && response.length > 0) {
                allRoles = response.map(function (item) {
                    var mappedRole = {
                        Id: item.ID || 0,
                        RoleName: item.ROLENAME || '',
                        IsActive: item.ISACTIVE || 0,
                        DepartmentIds: item.DEPARTMENTID || item.DepartmentIds || ''
                    };
                    permissionList.forEach(function (perm) {
                        mappedRole[perm.key] = getPermissionFlag(item, perm);
                    });
                    return mappedRole;
                });
                filterRoles();
                if (callback) callback();
            } else {
                $('#tblRolesBody').html(getRolesEmptyRowHtml('No roles found', false));
                if (callback) callback();
            }
        },
        error: function (xhr, status, error) {
            $('#tblRolesBody').html(getRolesEmptyRowHtml('Error loading roles', false));
            if (callback) callback();
        }
    });
}

function filterRoles() {
    var searchTerm = $('#txtSearchRole').val().toLowerCase().trim();
    var statusFilter = $('#ddlStatusFilter').val();

    var filtered = allRoles.filter(function (role) {
        var name = (role.RoleName || '').toLowerCase();
        var status = role.IsActive == 1 ? 'Active' : 'Inactive';

        var matchSearch = !searchTerm || name.indexOf(searchTerm) > -1;
        var matchStatus = !statusFilter || status === statusFilter;

        return matchSearch && matchStatus;
    });

    renderRolesTable(filtered);
}

function renderRolesTable(roles) {
    var tbody = $('#tblRolesBody');
    tbody.empty();

    if (!roles || roles.length === 0) {
        tbody.html(getRolesEmptyRowHtml('No roles found', false));
        return;
    }

    roles.forEach(function (role) {
        var id = role.Id || 0;
        var name = role.RoleName || '';
        var status = role.IsActive == 1 ? 'Active' : 'Inactive';
        var statusClass = status === 'Active' ? 'active' : 'inactive';

        var deptBadges = getDepartmentBadgesHtml(role.DepartmentIds);

        var permissions = [];
        permissionList.forEach(function (perm) {
            if (perm.group === 'Food Dashboard' && Number(FoodDashboardConfig) === 0) {
                return;
            }

            if (role[perm.key] == 1 || role[perm.key] === true || role[perm.key] === '1') {
                permissions.push(perm.label);
            }
        });

        var permBadges = '';
        if (permissions.length > 0) {
            var displayPerms = permissions.slice(0, 5);
            permBadges = displayPerms.map(function (p) {
                return '<span class="permission-badge active">' + escapeHtml(p) + '</span>';
            }).join('');
            if (permissions.length > 5) {
                permBadges += '<span class="permission-badge">+' + (permissions.length - 5) + ' more</span>';
            }
        } else {
            permBadges = '<span class="permission-badge">No permissions</span>';
        }

        var row = `
            <tr data-id="${id}">
                <td><span class="role-name">${escapeHtml(name)}</span></td>
                <td><div class="permission-badges">${deptBadges}</div></td>
                <td><div class="permission-badges">${permBadges}</div></td>
                <td><span class="status-badge ${statusClass}">${status}</span></td>
                <td>
                    <div class="action-buttons">
                        <button type="button" class="action-btn edit-btn" data-roleid="${id}" title="Edit Role">
                            <img src="../images/edit-icon.png" alt="Edit" />
                        </button>
                        <button type="button" class="action-btn delete-btn" data-roleid="${id}" title="Delete Role">
                            <img src="../images/delete-icon.png" alt="Delete" />
                        </button>
                    </div>
                </td>
            </tr>
        `;
        tbody.append(row);
    });
}

function editRole(roleId) {
    var role = allRoles.find(function (r) {
        var id = r.Id || 0;
        return id == roleId;
    });

    if (!role) {
        ShowToast('Role not found.', 'error');
        return;
    }

    isEditMode = true;
    editRoleId = roleId;

    $('#roleName').val(role.RoleName || '');
    $('#chkActive').prop('checked', role.IsActive == 1);

    var depIds = String(role.DepartmentIds || '')
        .split(',')
        .map(function (d) { return d.trim(); })
        .filter(Boolean);

    if (allDepartments.length === 0) {
        loadDepartments(function () {
            setSelectedDepartmentIds(depIds);
        });
    } else {
        setSelectedDepartmentIds(depIds);
    }

    currentPermissions = {};

    permissionList.forEach(function (perm) {
        var value = role[perm.id];
        if (value === undefined) {
            value = role[perm.key];
        }
        currentPermissions[perm.key] = (value == 1 || value === true || value === '1');
    });

    renderPermissions();

    $('#modalTitleText').text('Edit Role: ' + role.RoleName);
    $('#createRoleBtn').html('<i class="fas fa-save"></i> Update Role');
    $('#modalIcon').attr('src', '../images/roles-icon.png');

    $('#createRoleModal').addClass('active');
    $('body').css('overflow', 'hidden');
}

function updateRole() {
    var roleName = $('#roleName').val().trim();
    var isActive = $('#chkActive').is(':checked') ? '1' : '0';
    var treeId = getPermissionsTree();
    var departmentIds = getSelectedDepartmentIds();

    if (!roleName) {
        $('#roleName').addClass('error');
        ShowToast('Please enter a role name.', 'error');
        return;
    }
    $('#roleName').removeClass('error');

    $('#createRoleBtn').html('<i class="fas fa-spinner fa-spin"></i> Updating...').prop('disabled', true);

    var encProcess = Encrypt('UPDATEROLE');
    var encRoleName = Encrypt(roleName);
    var encIsActive = Encrypt(isActive);
    var encAction = Encrypt('UPDATE');
    var encTreeId = treeId ? Encrypt(treeId) : '';
    var encDepartmentIds = Encrypt(departmentIds);
    var encId = Encrypt(editRoleId.toString());

    var url = hurl + "Service/Service.aspx?Process=" + encodeURIComponent(encProcess) +
        "&ROLENAME=" + encodeURIComponent(encRoleName) +
        "&ISACTIVE=" + encodeURIComponent(encIsActive) +
        "&ACTION=" + encodeURIComponent(encAction) +
        "&TREEID=" + encodeURIComponent(encTreeId) +
        "&DEPARTMENTIDS=" + encodeURIComponent(encDepartmentIds) +
        "&ID=" + encodeURIComponent(encId);

    $.ajax({
        url: url,
        type: 'POST',
        data: 'pData',
        dataType: 'json',
        success: function (response) {
            $('#createRoleBtn').html('<i class="fas fa-save"></i> Update Role').prop('disabled', false);

            if (response && response.length > 0 && response[0].RESULT) {
                var result = response[0].RESULT;
                if (result === 'TRUE' || result.split('_')[0] === 'TRUE') {
                    ShowToast('Role "' + roleName + '" updated successfully!', 'success');
                    closeCreateRoleModal();
                    loadRoles();
                } else {
                    ShowToast('Failed to update role: ' + result, 'error');
                }
            } else {
                ShowToast('Failed to update role. Please try again.', 'error');
            }
        },
        error: function (xhr, status, error) {
            $('#createRoleBtn').html('<i class="fas fa-save"></i> Update Role').prop('disabled', false);
            console.error('Error updating role:', error);
            console.error('Response Text:', xhr.responseText);
            ShowToast('Error updating role. Please try again.', 'error');
        }
    });
}

function createRole() {
    var roleName = $('#roleName').val().trim();
    var isActive = $('#chkActive').is(':checked') ? '1' : '0';
    var treeId = getPermissionsTree();
    var departmentIds = getSelectedDepartmentIds();

    if (!roleName) {
        $('#roleName').addClass('error');
        ShowToast('Please enter a role name.', 'error');
        return;
    }
    $('#roleName').removeClass('error');

    $('#createRoleBtn').html('<i class="fas fa-spinner fa-spin"></i> Creating...').prop('disabled', true);

    var encProcess = Encrypt('UPDATEROLE');
    var encRoleName = Encrypt(roleName);
    var encIsActive = Encrypt(isActive);
    var encAction = Encrypt('INSERT');
    var encTreeId = treeId ? Encrypt(treeId) : '';
    var encDepartmentIds = Encrypt(departmentIds);
    var encId = Encrypt('0');

    var url = hurl + "Service/Service.aspx?Process=" + encodeURIComponent(encProcess) +
        "&ROLENAME=" + encodeURIComponent(encRoleName) +
        "&ISACTIVE=" + encodeURIComponent(encIsActive) +
        "&ACTION=" + encodeURIComponent(encAction) +
        "&TREEID=" + encodeURIComponent(encTreeId) +
        "&DEPARTMENTIDS=" + encodeURIComponent(encDepartmentIds) +
        "&ID=" + encodeURIComponent(encId);

    $.ajax({
        url: url,
        type: 'POST',
        data: 'pData',
        dataType: 'json',
        success: function (response) {
            $('#createRoleBtn').html('<i class="fas fa-plus-circle"></i> Create Role').prop('disabled', false);

            if (response && response.length > 0 && response[0].RESULT) {
                var result = response[0].RESULT;
                if (result === 'TRUE' || result.split('_')[0] === 'TRUE') {
                    ShowToast('Role "' + roleName + '" created successfully!', 'success');
                    closeCreateRoleModal();
                    loadRoles();
                } else if (result.indexOf('already exists') > -1) {
                    ShowToast('Role "' + roleName + '" already exists.', 'error');
                } else {
                    ShowToast('Failed to create role: ' + result, 'error');
                }
            } else {
                ShowToast('Failed to create role. Please try again.', 'error');
            }
        },
        error: function (xhr, status, error) {
            $('#createRoleBtn').html('<i class="fas fa-plus-circle"></i> Create Role').prop('disabled', false);
            console.error('Error creating role:', error);
            console.error('Response Text:', xhr.responseText);
            ShowToast('Error creating role. Please try again.', 'error');
        }
    });
}

function deleteRole(roleId) {
    var role = allRoles.find(function (r) {
        var id = r.Id || 0;
        return id == roleId;
    });

    if (!role) {
        ShowToast('Role not found.', 'error');
        return;
    }

    openDeleteModal(roleId, role.RoleName || '');
}

function confirmDeleteRole(roleId) {
    var role = allRoles.find(function (r) {
        var id = r.Id || 0;
        return id == roleId;
    });
    var roleName = role ? role.RoleName : '';

    var encProcess = Encrypt('UPDATEROLE');
    var encAction = Encrypt('DELETE');
    var encId = Encrypt(roleId.toString());

    var url = hurl + "Service/Service.aspx?Process=" + encodeURIComponent(encProcess) +
        "&ACTION=" + encodeURIComponent(encAction) +
        "&ID=" + encodeURIComponent(encId);

    $.ajax({
        url: url,
        type: 'POST',
        data: 'pData',
        dataType: 'json',
        success: function (response) {
            if (response && response.length > 0 && response[0].RESULT) {
                var result = response[0].RESULT;
                if (result.split('_')[0] === 'TRUE') {
                    ShowToast('Role "' + roleName + '" deleted successfully!', 'success');
                    loadRoles();
                } else if (result.indexOf('in use') > -1) {
                    ShowToast('Role "' + roleName + '" is in use and cannot be deleted.', 'error');
                } else {
                    ShowToast('Failed to delete role: ' + result, 'error');
                }
            } else {
                ShowToast('Failed to delete role. Please try again.', 'error');
            }
        },
        error: function (xhr, status, error) {
            ShowToast('Error deleting role. Please try again.', 'error');
        }
    });
}

function escapeHtml(value) {
    if (!value) return '';
    return String(value).replace(/[&<>"']/g, function (ch) {
        return ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#039;" })[ch];
    });
}

function ShowToast(message, type) {
    type = type || 'success';

    var toast = $('#dashToastNotification');

    if (toast.length === 0) {
        $('body').append(
            '<div class="dash-toast-notification" id="dashToastNotification">' +
            '<i class="fas fa-check-circle"></i>' +
            '<span id="dashToastMessage"></span>' +
            '<button class="toast-close" onclick="HideDashToast();">&times;</button>' +
            '</div>'
        );
        toast = $('#dashToastNotification');
    }

    var icon = type === 'success'
        ? 'fa-check-circle'
        : type === 'error'
            ? 'fa-exclamation-circle'
            : type === 'warning'
                ? 'fa-exclamation-triangle'
                : 'fa-info-circle';

    toast.find('i').attr('class', 'fas ' + icon);
    toast.find('#dashToastMessage').text(message);

    toast.removeClass('success error warning info');
    toast.addClass(type);
    toast.addClass('show');

    clearTimeout(toast.data('timer'));
    toast.data('timer', setTimeout(function () {
        HideDashToast();
    }, 3000));
}

function HideDashToast() {
    var toast = $('#dashToastNotification');
    toast.removeClass('show');
    if (toast.data('timer')) {
        clearTimeout(toast.data('timer'));
        toast.data('timer', null);
    }
}

function InitChangePassword() {
    console.log('ChangePassword initialized');
}

var allTenants = [];

function initTabs() {
    applyTenantConfigurationTab();

    $('#rolePageTabs .page-tab').on('click', function () {
        var target = $(this).data('tab');

        if (target === 'tenant' && !(Number(Tenantconfiguration) === 1 || Tenantconfiguration === true)) {
            return;
        }

        $('#rolePageTabs .page-tab').removeClass('active');
        $(this).addClass('active');

        $('.tab-pane').removeClass('active');
        if (target === 'tenant') {
            $('#tabTenant').addClass('active');
            if (allTenants.length === 0) {
                loadTenants();
            }
        } else {
            $('#tabRoles').addClass('active');
        }
    });
}

function loadTenants(callback) {
    $('#tblTenantBody').html(
        '<tr><td colspan="3" style="text-align:center; padding:30px; color:#888;">' +
        '<i class="fas fa-spinner fa-spin"></i> Loading tenants...</td></tr>'
    );

    var encProcess = Encrypt('GETHOSPITALTENANT');
    var encAction = Encrypt('GET');

    var url = hurl + 'Service/Service.aspx?Process=' + encodeURIComponent(encProcess) +
        '&ACTION=' + encodeURIComponent(encAction);

    $.ajax({
        url: url,
        type: 'POST',
        data: 'pData',
        dataType: 'json',
        timeout: 30000,
        success: function (response) {
            if (response && response.length > 0) {
                allTenants = response.map(function (item) {
                    return {
                        HospitalId: item.HospitalId || 0,
                        HospitalCode: item.HospitalCode || '',
                        DisplayName: item.DisplayName || '',
                        LogoPath: item.LogoPath || '',
                        IsActive: item.IsActive || 0
                    };
                });
                renderTenantsTable(allTenants);
            } else {
                $('#tblTenantBody').html(
                    '<tr><td colspan="3" style="text-align:center; padding:30px; color:#888;">' +
                    'No tenants found</td></tr>'
                );
            }
            if (callback) callback();
        },
        error: function () {
            $('#tblTenantBody').html(
                '<tr><td colspan="3" style="text-align:center; padding:30px; color:#888;">' +
                'Error loading tenants</td></tr>'
            );
            if (callback) callback();
        }
    });
}

function renderTenantsTable(rows) {
    var tbody = $('#tblTenantBody');
    tbody.empty();

    if (!rows || rows.length === 0) {
        tbody.html(
            '<tr><td colspan="3" style="text-align:center; padding:30px; color:#888;">' +
            'No tenants found</td></tr>'
        );
        return;
    }

    rows.forEach(function (t) {
        var logoHtml;
        if (t.LogoPath && String(t.LogoPath).trim() !== '') {
            var cleanPath = String(t.LogoPath).replace(/^~?\//, '');
            logoHtml = '<img src="../' + escapeHtml(cleanPath) + '" alt="' +
                escapeHtml(t.HospitalCode) + '" class="tenant-logo" ' +
                'onerror="this.style.display=\'none\'; this.nextElementSibling.style.display=\'block\';" />' +
                '<span class="tenant-logo-missing" style="display:none;">No logo</span>';
        } else {
            logoHtml = '<span class="tenant-logo-missing">No logo</span>';
        }

        var checkedAttr = t.IsActive == 1 ? 'checked' : '';

        var row = `
            <tr data-id="${t.HospitalId}">
                <td>${escapeHtml(t.HospitalCode || '—')}</td>
                <td>${logoHtml}</td>
                <td>
                    <label class="tenant-switch">
                        <input type="checkbox" class="tenant-active-toggle"
                            data-id="${t.HospitalId}" ${checkedAttr} />
                        <span class="tenant-slider"></span>
                    </label>
                </td>
            </tr>
        `;
        tbody.append(row);
    });
}

$(document).on('change', '.tenant-active-toggle', function () {
    var checkbox = $(this);
    var hospitalId = checkbox.data('id');
    var newStatus = checkbox.is(':checked') ? '1' : '0';

    checkbox.prop('disabled', true);

    var encProcess = Encrypt('UPDATEHOSPITALSTATUS');
    var encId = Encrypt(hospitalId.toString());
    var encStatus = Encrypt(newStatus);

    var url = hurl + 'Service/Service.aspx?Process=' + encodeURIComponent(encProcess) +
        '&HOSPITALID=' + encodeURIComponent(encId) +
        '&ISACTIVE=' + encodeURIComponent(encStatus);

    $.ajax({
        url: url,
        type: 'POST',
        data: 'pData',
        dataType: 'json',
        success: function (response) {
            checkbox.prop('disabled', false);

            var ok = false;
            if (response && response.length > 0 && response[0].RESULT) {
                ok = response[0].RESULT.split('_')[0] === 'TRUE';
            }

            if (!ok) {
                checkbox.prop('checked', !checkbox.is(':checked'));
                ShowToast('Failed to update tenant status.', 'error');
                return;
            }

            for (var i = 0; i < allTenants.length; i++) {
                if (allTenants[i].HospitalId == hospitalId) {
                    allTenants[i].IsActive = newStatus === '1' ? 1 : 0;
                    break;
                }
            }
            ShowToast('Tenant status updated successfully!', 'success');
        },
        error: function () {
            checkbox.prop('disabled', false);
            checkbox.prop('checked', !checkbox.is(':checked'));
            ShowToast('Error updating tenant status.', 'error');
        }
    });
});

$(function () {
    initTabs();

    $('#btnRefreshTenant').on('click', function () {
        var btn = $(this);
        btn.addClass('spinning');
        allTenants = [];
        loadTenants(function () {
            btn.removeClass('spinning');
            ShowToast('Tenants refreshed successfully!', 'success');
        });
    });
});