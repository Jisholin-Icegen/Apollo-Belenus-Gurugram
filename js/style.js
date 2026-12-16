// Loader
var loader = document.getElementById("loader");
loader.style.visibility = "visible";
setTimeout(function () {
    loader.style.visibility = "hidden";
}, 1000);



// Menu toggle
if (document.querySelector(".menu-btn")) {
    jQuery('.menu-btn').on('click', function (event) {
        jQuery('.secondary-menu').toggleClass('open-menu');
        jQuery('.menu-btn').toggleClass('open-menu');
        jQuery('body').toggleClass('open-menu');
        jQuery('header').toggleClass('open');
    });
}

// Custom Input File
if (document.querySelector(".input_btn")) {
    document.getElementById("input_btn")
        .addEventListener('click', function () {
            document.getElementById("input_file").click();
        }, false);
}


// Change the selector if needed
if (document.querySelector(".table")) {
    var $table = $('table.scroll'),
        $bodyCells = $table.find('tbody tr:first').children(),
        colWidth;

    // Adjust the width of thead cells when window resizes
    $(window).resize(function () {
        // Get the tbody columns width array
        colWidth = $bodyCells.map(function () {
            return $(this).width();
        }).get();

        // Set the width of thead columns
        $table.find('thead tr').children().each(function (i, v) {
            $(v).width(colWidth[i]);
        });
    }).resize(); // Trigger resize handler
}

// Sumo Select
if (document.querySelector(".sumoSelect")) {
    $('.sumoSelect').SumoSelect();
}

if (document.querySelector(".search_test")) {
    //$('#search_to').SumoSelect({
    //    search: true, searchText: 'Enter here.'
    //});

    $('#search_FloorName').SumoSelect({
        search: true, searchText: 'Enter here.'/*,
       searchFn: function (haystack, needle, el) {
           alert(haystack.toLowerCase().indexOf(needle.toLowerCase()) < 0);
       }*/
    });
    $('#search_Device').SumoSelect({
        search: true, searchText: 'Enter here.'/*,
       searchFn: function (haystack, needle, el) {
           alert(haystack.toLowerCase().indexOf(needle.toLowerCase()) < 0);
       }*/
    });
    $('#drpRemarks').SumoSelect({
        search: true, searchText: 'Enter here.'
    });

    $('#search_Kitchen').SumoSelect({
        search: true, searchText: 'Enter here.'
    });


    $('#search_TrackMsg').SumoSelect({
        search: true, searchText: 'Enter here.'
    });


    $('#drpCompletedRemarks').SumoSelect({
        search: true, searchText: 'Enter here.'
    });


    $('.search_CatChargeGroup').SumoSelect({
        search: true, searchText: 'Enter here.'
    });

    $('#search_Department').SumoSelect({
        search: true, searchText: 'Enter here.'
        //selectAll: true
    });
    $('#search_Department1').SumoSelect({
        search: true, searchText: 'Enter here.'
        //selectAll: true
    });

    $('#search_NurseLocation').SumoSelect({
        search: true, searchText: 'Enter here.'
        //selectAll: true
    });

    $('#search_NurseLocation1').SumoSelect({
        search: true, searchText: 'Enter here.'
        //selectAll: true
    });

    $('#drpCancelRemarks').SumoSelect({
        search: true, searchText: 'Enter here.'
    });

    $('#drpMsgTrack').SumoSelect({
        search: true, searchText: 'Enter here.'
    });

    /* $('#search_from').SumoSelect({
         search: true, searchText: 'Enter here.'
     });
 
     $('#search_Halt1').SumoSelect({
         search: true, searchText: 'Enter here.'
     });
 
     $('#search_Halt2').SumoSelect({
         search: true, searchText: 'Enter here.'
     });
 
     $('#search_to').SumoSelect({
         search: true, searchText: 'Enter here.'
     }); */


    $('#search_floorName').SumoSelect({
        search: true, searchText: 'Enter here.'/*,
        searchFn: function (haystack, needle, el) {
            alert(haystack.toLowerCase().indexOf(needle.toLowerCase()) < 0);
        }*/
    });

    $('#search_KitchenZone').SumoSelect({
        search: true, searchText: 'Enter here.'/*,
        searchFn: function (haystack, needle, el) {
            alert(haystack.toLowerCase().indexOf(needle.toLowerCase()) < 0);
        }*/
    });

    $('#search_CleaningZone').SumoSelect({
        search: true, searchText: 'Enter here.'/*,
        searchFn: function (haystack, needle, el) {
            alert(haystack.toLowerCase().indexOf(needle.toLowerCase()) < 0);
        }*/
    });
    $('#search_RoleName').SumoSelect({
        search: true, searchText: 'Enter here.'/*,
        searchFn: function (haystack, needle, el) {
            alert(haystack.toLowerCase().indexOf(needle.toLowerCase()) < 0);
        }*/
    });


    $('#search_PorterMT').SumoSelect({
        search: true, searchText: 'Enter here.'/*,
        searchFn: function (haystack, needle, el) {
            alert(haystack.toLowerCase().indexOf(needle.toLowerCase()) < 0);
        }*/
    });

    $('#search_Remarks').SumoSelect({
        search: true, searchText: 'Enter here.',
        okCancelInMulti: true
        /*selectAll: true*/
    });

    $('#search_CompleteRemarks').SumoSelect({
        search: true, searchText: 'Enter here.',
        okCancelInMulti: true
    });


    $('#ChartType').SumoSelect({
        search: true, searchText: 'Enter here.'
        //selectAll: true
    });


    $('#selRequestStatus').SumoSelect({
        search: true, searchText: 'Enter here.'
        //selectAll: true
    });

    $('#drpPorterRemarks').SumoSelect({
        search: true, searchText: 'Enter here.'
        //okCancelInMulti: false,
        // selectAll: true
    });

    $('#search_PatientRemarks').SumoSelect({
        search: true, searchText: 'Enter here.'
        //okCancelInMulti: false,
       // selectAll: true
    });


    $('#search_PatientRemarks').on('sumo:opening', function () {
        $('.select-all').css('height', '35px').css('text-align', 'center').css('margin-left', '-40px').css('font-weight', '14px !important');

        $('.select-all span').css('display', 'inline-block !important');

    });
    $('#search_TaskFields').SumoSelect({
        search: true, searchText: 'Enter here.'
        //okCancelInMulti: true,
        //selectAll: true
    });
    $('#search_TaskFields').on('sumo:opening', function () {
        $('.select-all').css('height', '35px').css('text-align', 'center').css('margin-left', '-40px').css('font-weight', '14px !important');

        $('.select-all span').css('display', 'inline-block !important');

    });

    $('#search_CancelRemarks').SumoSelect({
        search: true, searchText: 'Enter here.',
        okCancelInMulti: true
        //selectAll: true
    });

    $('#searchCR_CancelRemarks').SumoSelect({
        search: true, searchText: 'Enter here.',
        okCancelInMulti: true
        //selectAll: true
    });

    $('#selLogFilter').SumoSelect({
        search: true, searchText: 'Enter here.'
        //okCancelInMulti: true,
        //selectAll: true
    });
    $('#selRequestStatus').SumoSelect({
        search: true, searchText: 'Enter here.'
        //okCancelInMulti: true,
        //selectAll: true
    });


    $('#selectPorter').SumoSelect({
        search: true, searchText: 'Enter here.'/*,
        searchFn: function (haystack, needle, el) {
            alert(haystack.toLowerCase().indexOf(needle.toLowerCase()) < 0);
        }*/
    });


}

// Custom Calendar
if (document.querySelector(".custom-calendar-wrap")) {
    const daysTag = document.querySelector(".days"),
        currentDate = document.querySelector(".current-date"),
        prevNextIcon = document.querySelectorAll(".icons span");
    // getting new date, current year and month
    let date = new Date(),
        currYear = date.getFullYear(),
        currMonth = date.getMonth();
    // storing full name of all months in array
    const months = ["January", "February", "March", "April", "May", "June", "July",
        "August", "September", "October", "November", "December"];
    const renderCalendar = () => {
        let firstDayofMonth = new Date(currYear, currMonth, 1).getDay(), // getting first day of month
            lastDateofMonth = new Date(currYear, currMonth + 1, 0).getDate(), // getting last date of month
            lastDayofMonth = new Date(currYear, currMonth, lastDateofMonth).getDay(), // getting last day of month
            lastDateofLastMonth = new Date(currYear, currMonth, 0).getDate(); // getting last date of previous month
        let liTag = "";
        for (let i = firstDayofMonth; i > 0; i--) { // creating li of previous month last days
            liTag += `<li class="inactive">${lastDateofLastMonth - i + 1}</li>`;
        }
        for (let i = 1; i <= lastDateofMonth; i++) { // creating li of all days of current month
            // adding active class to li if the current day, month, and year matched
            let isToday = i === date.getDate() && currMonth === new Date().getMonth()
                && currYear === new Date().getFullYear() ? "active" : "";
            liTag += `<li class="${isToday}">${i}</li>`;
        }
        for (let i = lastDayofMonth; i < 6; i++) { // creating li of next month first days
            liTag += `<li class="inactive">${i - lastDayofMonth + 1}</li>`
        }
        //    currentDate.innerText = `${months[currMonth]} ${currYear}`; // passing current mon and yr as currentDate text
        //daysTag.innerHTML = liTag;
    }
    renderCalendar();
    prevNextIcon.forEach(icon => { // getting prev and next icons
        icon.addEventListener("click", () => { // adding click event on both icons
            // if clicked icon is previous icon then decrement current month by 1 else increment it by 1
            currMonth = icon.id === "prev" ? currMonth - 1 : currMonth + 1;
            if (currMonth < 0 || currMonth > 11) { // if current month is less than 0 or greater than 11
                // creating a new date of current year & month and pass it as date value
                date = new Date(currYear, currMonth, new Date().getDate());
                currYear = date.getFullYear(); // updating current year with new date year
                currMonth = date.getMonth(); // updating current month with new date month
            } else {
                date = new Date(); // pass the current date as date value
            }
            renderCalendar(); // calling renderCalendar function
        });
    });
}
// Custom Calendar end

// Custom Calendar page
if (document.querySelector(".custom-calendar-wrap-page")) {
    const daysTag = document.querySelector(".days-page"),
        currentDate = document.querySelector(".current-date-page"),
        prevNextIcon = document.querySelectorAll(".icons-page span");
    // getting new date, current year and month
    let date = new Date(),
        currYear = date.getFullYear(),
        currMonth = date.getMonth();
    // storing full name of all months in array
    const months = ["January", "February", "March", "April", "May", "June", "July",
        "August", "September", "October", "November", "December"];
    const renderCalendar = () => {
        let firstDayofMonth = new Date(currYear, currMonth, 1).getDay(), // getting first day of month
            lastDateofMonth = new Date(currYear, currMonth + 1, 0).getDate(), // getting last date of month
            lastDayofMonth = new Date(currYear, currMonth, lastDateofMonth).getDay(), // getting last day of month
            lastDateofLastMonth = new Date(currYear, currMonth, 0).getDate(); // getting last date of previous month
        let liTag = "";
        for (let i = firstDayofMonth; i > 0; i--) { // creating li of previous month last days
            liTag += `<li class="inactive">${lastDateofLastMonth - i + 1}</li>`;
        }
        for (let i = 1; i <= lastDateofMonth; i++) { // creating li of all days of current month
            // adding active class to li if the current day, month, and year matched
            let isToday = i === date.getDate() && currMonth === new Date().getMonth()
                && currYear === new Date().getFullYear() ? "active" : "";
            liTag += `<li class="${isToday}">${i}</li>`;
        }
        for (let i = lastDayofMonth; i < 6; i++) { // creating li of next month first days
            liTag += `<li class="inactive">${i - lastDayofMonth + 1}</li>`
        }
        currentDate.innerText = `${months[currMonth]} ${currYear}`; // passing current mon and yr as currentDate text
        daysTag.innerHTML = liTag;
    }
    renderCalendar();
    prevNextIcon.forEach(icon => { // getting prev and next icons
        icon.addEventListener("click", () => { // adding click event on both icons
            // if clicked icon is previous icon then decrement current month by 1 else increment it by 1
            currMonth = icon.id === "prevPage" ? currMonth - 1 : currMonth + 1;
            if (currMonth < 0 || currMonth > 11) { // if current month is less than 0 or greater than 11
                // creating a new date of current year & month and pass it as date value
                date = new Date(currYear, currMonth, new Date().getDate());
                currYear = date.getFullYear(); // updating current year with new date year
                currMonth = date.getMonth(); // updating current month with new date month
            } else {
                date = new Date(); // pass the current date as date value
            }
            renderCalendar(); // calling renderCalendar function
        });
    });
}
// Custom Calendar page end


if (document.querySelector(".category-master-item")) {
    jQuery('.edit-category').click(function () {
        jQuerythis = jQuery(this);
        jQuerythis.parents('.category-master-item').toggleClass('active');
        jQuerythis.parents('.category-master-item').find('.card-bottom').slideToggle();
    });
    jQuery('.cancel-edit').click(function () {
        jQuerythis = jQuery(this);
        jQuerythis.parents('.category-master-item').toggleClass('active');
        jQuerythis.parents('.category-master-item').find('.card-bottom').slideToggle();
    });
}

/* Chart */
if (document.querySelector(".dashboard-chart-large")) {
    const ctx = document.getElementById('dashboardChart');
    // This chart would show a line only for the third dataset
    const chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['FALL', 'ADII', 'Lorem', 'DTC', 'DMC', 'Lorem', 'EMID', 'University', 'EPC', 'Lorem', 'Lorem', 'Lorem'],
            datasets: [{
                label: ['In Progress (IP)'],
                data: [0.6, 0.7, 0.5, 0.6, 0.5, 0.4, 1.6, 0.6, 0.8, 0.4, 0.3, 0.4],
                borderColor: '#FFC727',
                backgroundColor: '#FFC727',
            }, {
                label: ['Completed (COM)'],
                data: [0.8, 0.8, 0.7, 0.4, 0.5, 0.6, 1.7, 0.6, 0.8, 0.5, 0.3, 0.3],
                borderColor: '#0CBC8B',
                backgroundColor: '#0CBC8B',
            }, {
                label: ['Not Delivered (ND)'],
                data: [0.9, 0.9, 0.9, 0.5, 0.6, 0.8, 1.9, 0.8, 0.5, 0.7, 0.5, 0.06],
                borderColor: '#E5F1FF',
                backgroundColor: '#E5F1FF',
            }]
        },
        options: {
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        drawOnChartArea: false
                    }
                },
                y: {
                    ticks: {
                        // Include a dollar sign in the ticks
                        callback: function (value, index, ticks) {
                            return value + 'k';
                        }
                    }
                }
            }
        }
    });
}

if (document.querySelector(".dashboard-chart-small")) {
    const ctx = document.getElementById('dashboardChartOne');
    // This chart would show a line only for the third dataset
    const chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['UA', 'ND', 'NS', 'IP', 'COM'],
            datasets: [{
                barThickness: 2,
                maxBarThickness: 8,
                minBarLength: 3,
                data: [0.5, 1, 1.5, 2.6, 1.2],
                backgroundColor: [
                    '#39291C',
                    '#4200FF',
                    '#F25252',
                    '#FFC727',
                    '#0CBC8B',
                    '#0CBC8B'
                ],
            }]
        },
        options: {
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        drawOnChartArea: false
                    }
                },
                y: {
                    ticks: {
                        // Include a dollar sign in the ticks
                        callback: function (value, index, ticks) {
                            return value + 'k';
                        }
                    }
                }
            }
        }
    });
}

if (document.querySelector(".dashboard-chart-small")) {
    const ctx = document.getElementById('dashboardChartTwo');
    // This chart would show a line only for the third dataset
    const chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['UA', 'ND', 'NS', 'IP', 'COM'],
            datasets: [{
                barPercentage: 0.5,
                barThickness: 2,
                maxBarThickness: 8,
                minBarLength: 3,
                data: [0.2, 1.7, 0.7, 1.8, 1],
                backgroundColor: [
                    '#39291C',
                    '#4200FF',
                    '#F25252',
                    '#FFC727',
                    '#0CBC8B',
                    '#0CBC8B'
                ],
            }]
        },
        options: {
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        drawOnChartArea: false
                    }
                }
            }
        }
    });
}

if (document.querySelector(".dashboard-chart-small")) {
    const ctx = document.getElementById('dashboardChartThree');
    // This chart would show a line only for the third dataset
    const chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['UA', 'ND', 'NS', 'IP', 'COM'],
            datasets: [{
                barPercentage: 0.5,
                barThickness: 2,
                maxBarThickness: 8,
                minBarLength: 3,
                data: [0.2, 1.7, 0.7, 1.8, 1],
                backgroundColor: [
                    '#39291C',
                    '#4200FF',
                    '#F25252',
                    '#FFC727',
                    '#0CBC8B',
                    '#0CBC8B'
                ],
            }]
        },
        options: {
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        drawOnChartArea: false
                    }
                }
            }
        }
    });
}

if (document.querySelector(".dashboard-chart-small")) {
    const ctx = document.getElementById('dashboardChartFour');
    // This chart would show a line only for the third dataset
    const chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['UA', 'ND', 'NS', 'IP', 'COM'],
            datasets: [{
                barPercentage: 0.5,
                barThickness: 2,
                maxBarThickness: 8,
                minBarLength: 3,
                data: [0.2, 1.7, 0.7, 1.8, 1],
                backgroundColor: [
                    '#39291C',
                    '#4200FF',
                    '#F25252',
                    '#FFC727',
                    '#0CBC8B',
                    '#0CBC8B'
                ],
            }]
        },
        options: {
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        drawOnChartArea: false
                    }
                }
            }
        }
    });
}

if (document.querySelector(".dashboard-chart-small")) {
    const ctx = document.getElementById('dashboardChartFive');
    // This chart would show a line only for the third dataset
    const chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['UA', 'ND', 'NS', 'IP', 'COM'],
            datasets: [{
                barPercentage: 0.5,
                barThickness: 2,
                maxBarThickness: 8,
                minBarLength: 3,
                data: [0.2, 1.7, 0.7, 1.8, 1],
                backgroundColor: [
                    '#39291C',
                    '#4200FF',
                    '#F25252',
                    '#FFC727',
                    '#0CBC8B',
                    '#0CBC8B'
                ],
            }]
        },
        options: {
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        drawOnChartArea: false
                    }
                }
            }
        }
    });
}

if (document.querySelector(".dashboard-chart-small")) {
    const ctx = document.getElementById('dashboardChartSix');
    // This chart would show a line only for the third dataset
    const chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['UA', 'ND', 'NS', 'IP', 'COM'],
            datasets: [{
                barPercentage: 0.5,
                barThickness: 2,
                maxBarThickness: 8,
                minBarLength: 3,
                data: [0.2, 1.7, 0.7, 1.8, 1],
                backgroundColor: [
                    '#39291C',
                    '#4200FF',
                    '#F25252',
                    '#FFC727',
                    '#0CBC8B',
                    '#0CBC8B'
                ],
            }]
        },
        options: {
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        drawOnChartArea: false
                    }
                }
            }
        }
    });
}

if (document.querySelector(".dashboard-chart-small")) {
    const ctx = document.getElementById('dashboardChartSeven');
    // This chart would show a line only for the third dataset
    const chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['UA', 'ND', 'NS', 'IP', 'COM'],
            datasets: [{
                barPercentage: 0.5,
                barThickness: 2,
                maxBarThickness: 8,
                minBarLength: 3,
                data: [0.2, 1.7, 0.7, 1.8, 1],
                backgroundColor: [
                    '#39291C',
                    '#4200FF',
                    '#F25252',
                    '#FFC727',
                    '#0CBC8B',
                    '#0CBC8B'
                ],
            }]
        },
        options: {
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        drawOnChartArea: false
                    }
                }
            }
        }
    });
}

if (document.querySelector(".dashboard-chart-small")) {
    const ctx = document.getElementById('dashboardChartEight');
    // This chart would show a line only for the third dataset
    const chart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['UA', 'ND', 'NS', 'IP', 'COM'],
            datasets: [{
                barPercentage: 0.5,
                barThickness: 2,
                maxBarThickness: 8,
                minBarLength: 3,
                data: [0.2, 1.7, 0.7, 1.8, 1],
                backgroundColor: [
                    '#39291C',
                    '#4200FF',
                    '#F25252',
                    '#FFC727',
                    '#0CBC8B',
                    '#0CBC8B'
                ],
            }]
        },
        options: {
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                x: {
                    grid: {
                        drawOnChartArea: false
                    }
                }
            }
        }
    });
}

function redirectFloorwiseTrac() {

    var wind = window.open('../Track/FloorWiseTrack.aspx', '_blank', 'directories=no,titlebar=yes,toolbar=no,location=no,status=no,menubar=no,scrollbars=no,resizable=no,width=1500,height=750');

}


// Tooltip
var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
    return new bootstrap.Tooltip(tooltipTriggerEl)
})

// Select Language
// jQuery('.select-language').on('click',function(){
//     jQuery(this).text(jQuery(this).text() == "English" ? "Thai": "English");
//     jQuery(this).toggleClass('btn-toggle')
// })

$(function () {
    if (typeof window.jQuery === "undefined" || typeof document === "undefined") return;
    var $ = window.jQuery;

    var PAGE_URL_RE = /^(?:\.\.\/|\.\/|\/)/i;
    var ASPX_URL_RE = /\.aspx(?:\?.*)?$/i;
    var ICON_PATH_RE = /(?:^|\/)images?\//i;
    var URL_SEG_RE = /^(?:https?:\/\/|\.\.\/|\.\/|\/|[a-z0-9_-]+\/|[a-z0-9_-]+\.aspx(?:\?.*)?$)/i;
    var STYLE_JS_RE = /(?:^|\/)js\/style\.js(?:\?.*)?$/i;

    function detectAppRoot() {
        var scripts = document.getElementsByTagName("script");
        for (var i = scripts.length - 1; i >= 0; i--) {
            var src = scripts[i].getAttribute("src") || "";
            if (STYLE_JS_RE.test(src)) {
                var prefix = src.split("?")[0].replace(STYLE_JS_RE, "");
                if (!prefix) return "./";
                return prefix.charAt(prefix.length - 1) === "/" ? prefix : prefix + "/";
            }
        }
        return "./";
    }

    var root = detectAppRoot();
    var currentPath = (window.location.pathname || "").toLowerCase();

    function store(key, value) {
        try {
            if (value) sessionStorage.setItem(key, value);
            else sessionStorage.removeItem(key);
        } catch (e) { }
    }

    function read(key) {
        try { return sessionStorage.getItem(key) || ""; } catch (e) { return ""; }
    }

    function escapeHtml(value) {
        return String(value == null ? "" : value).replace(/[&<>"']/g, function (ch) {
            return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#039;" }[ch];
        });
    }

    function toMultilineHtml(value) {
        return String(value == null ? "" : value)
            .replace(/\r\n|\r|\n/g, "<br>")
            .split(/<br\s*\/?>/i)
            .map(function (part) { return escapeHtml($.trim(part)); })
            .join("<br>");
    }

    function toPlainText(value) {
        return String(value == null ? "" : value)
            .replace(/<br\s*\/?>|\r\n|\r|\n/gi, " ")
            .replace(/\s+/g, " ")
            .trim();
    }

    function resolveAssetUrl(rawUrl) {
        if (!rawUrl) return "";
        var trimmed = $.trim(String(rawUrl));
        if (!trimmed) return "";
        if (/^(?:https?:\/\/|data:|\/)/i.test(trimmed)) return trimmed;
        return root + trimmed.replace(/^(\.\.\/)+/, "");
    }

    function normalizePath(href) {
        if (!href || href === "#") return "";
        return href.split("?")[0].split("#")[0]
            .replace(/^\.\//, "")
            .replace(/^(\.\.\/)+/, "")
            .replace(/^\/+/, "")
            .toLowerCase();
    }

    function isCurrentPage(href) {
        var cleanHref = normalizePath(href);
        if (!cleanHref || !currentPath) return false;
        return currentPath.indexOf("/" + cleanHref) !== -1 || currentPath.slice(-cleanHref.length) === cleanHref;
    }

    function isHomeEntry(page) {
        var lbl = $.trim(String(page.label || "")).toLowerCase();
        var href = normalizePath(page.href || "");
        return lbl === "home" || href === "index/index.aspx" || href === "index.aspx";
    }

    /* ---------------- 1. Hospital Info (Old + New Left Panels) ---------------- */
    function getHospitalControls() {
        return {
            $title: $(".hospital-title h6, #leftNavigationPanel .left-brand-text h6, .left-brand-text h6"),
            $address: $(".hospital-title p, #leftNavigationPanel .left-brand-text p, .left-brand-text p"),
            $img: $(".hospital-img img, #leftNavigationPanel .left-brand-image img, .left-brand-image img")
        };
    }

    var initControls = getHospitalControls();
    var fallback = {
        name: $.trim(initControls.$title.first().text()),
        address: $.trim(initControls.$address.first().text()),
        logo: initControls.$img.first().attr("src") || "",
        alt: initControls.$img.first().attr("alt") || ""
    };

    function paintHospital(d) {
        if (!d) return;
        var c = getHospitalControls();
        var name = d.name || d.HospitalName || d.hospitalName || "";
        var address = d.address || d.Address || d.hospitalAddress || "";
        var logo = resolveAssetUrl(d.logoUrl || d.LogoUrl || d.logo || "");

        if (name && c.$title.length) {
            c.$title.each(function () {
                this.innerHTML = toMultilineHtml(name);
            });
        }
        if (address && c.$address.length) {
            c.$address.each(function () {
                this.innerHTML = toMultilineHtml(address);
            });
        }

        if (logo && c.$img.length) {
            c.$img
                .off("error.hosp")
                .on("error.hosp", function () {
                    $(this).off("error.hosp");
                    if (fallback.logo) $(this).attr("src", fallback.logo);
                })
                .attr("src", logo)
                .attr("alt", toPlainText(name) || fallback.alt)
                .css("visibility", "visible");
        }
    }

    function initHospital() {
        paintHospital({
            name: read("HOSPITAL_NAME"),
            address: read("HOSPITAL_ADDRESS"),
            logoUrl: read("HOSPITAL_LOGO")
        });

        $.ajax({
            url: root + "GetHospitalInfo.ashx",
            type: "GET",
            cache: false
        }).done(function (res) {
            var d = res;
            if (typeof d === "string") {
                try { d = JSON.parse(d); } catch (e) { d = null; }
            }
            if (!d || typeof d !== "object") return;

            var name = d.name || d.HospitalName || d.hospitalName || "";
            var address = d.address || d.Address || d.hospitalAddress || "";
            var logoUrl = d.logoUrl || d.LogoUrl || d.logo || "";
            if (!name && !address && !logoUrl) return;

            if (name) store("HOSPITAL_NAME", name);
            if (address) store("HOSPITAL_ADDRESS", address);
            if (logoUrl) store("HOSPITAL_LOGO", logoUrl);

            paintHospital({ name: name, address: address, logoUrl: logoUrl });
        });
    }

    /* ---------------- 2. Role Menu (Old + New Left Panels) ---------------- */
    function resolveMenuUrl(rawUrl) {
        if (!rawUrl) return "#";
        var trimmed = $.trim(String(rawUrl));
        if (/^https?:\/\//i.test(trimmed) || trimmed.charAt(0) === "/" || trimmed === "#") {
            return trimmed;
        }
        return root + trimmed.replace(/^(\.\.\/)+/, "");
    }

    function parseMenuEntries(resultString) {
        if (!resultString || typeof resultString !== "string") return [];

        var rawEntries = resultString.split(",");
        var pages = [];

        for (var idx = 0; idx < rawEntries.length; idx++) {
            var trimmed = $.trim(rawEntries[idx]);
            if (!trimmed) continue;

            var parts = trimmed.split("_");
            if (parts.length < 4) continue;
            if ($.trim(parts[parts.length - 1]).toUpperCase() !== "PAGE") continue;

            var iconIndex = -1;
            var urlIndex = -1;

            for (var i = 0; i < parts.length - 1; i++) {
                if (ICON_PATH_RE.test($.trim(parts[i]))) {
                    iconIndex = i;
                    break;
                }
            }

            var startUrlSearch = iconIndex !== -1 ? iconIndex + 1 : 1;
            for (var j = startUrlSearch; j < parts.length - 1; j++) {
                var uSeg = $.trim(parts[j]);
                if (PAGE_URL_RE.test(uSeg) || ASPX_URL_RE.test(uSeg) || URL_SEG_RE.test(uSeg)) {
                    urlIndex = j;
                    break;
                }
            }

            if (urlIndex === -1) continue;

            var labelEnd = iconIndex !== -1 ? iconIndex : urlIndex;
            var label = $.trim(parts.slice(0, labelEnd).join("_"));
            var rawIcon = iconIndex !== -1 ? $.trim(parts[iconIndex]) : "";
            var rawUrl = $.trim(parts[urlIndex]);

            if (!label || !rawUrl) continue;

            pages.push({
                label: label,
                icon: rawIcon ? resolveMenuUrl(rawIcon) : "",
                href: resolveMenuUrl(rawUrl),
                id: (urlIndex + 1 < parts.length - 1) ? $.trim(parts[urlIndex + 1]) : ""
            });
        }

        return pages;
    }

    function getMenuTargets() {
        var targets = [];
        var $newList = $("#leftNavigationPanel .left-nav-list").not("#homeChildDashboardsList, #mastersMenuList").first();
        var $oldList = $(".left-panel-menu > ul, .left-panel-menu ul").not(".home-child-dashboards").first();

        if ($newList.length) targets.push({ $el: $newList, isNew: true });
        if ($oldList.length && (!$newList.length || $oldList[0] !== $newList[0])) {
            targets.push({ $el: $oldList, isNew: false });
        }
        return targets;
    }

    window.renderLeftMenuFromResult = function (resultString) {
        var pages = parseMenuEntries(resultString);
        if (!pages.length) return false;

        var targets = getMenuTargets();
        if (!targets.length) return false;

        var rendered = false;

        for (var t = 0; t < targets.length; t++) {
            var $list = targets[t].$el;
            var isNew = targets[t].isNew;
            var html = [];

            // Keep only ONE Home item (with all its child dashboards)
            var $existingHomes = $list.find("#homeNavItem");
            var $homeItem = $existingHomes.first();
            if (!$homeItem.length && isNew) {
                $homeItem = $("#homeNavItem").first();
            }

            if (isNew && $homeItem.length) {
                html.push($homeItem[0].outerHTML);
            }

            var addedHomeFromDb = false;

            for (var i = 0; i < pages.length; i++) {
                var page = pages[i];

                if (isHomeEntry(page)) {
                    if (!isNew || !$homeItem.length) {
                        if (addedHomeFromDb) continue;
                        addedHomeFromDb = true;
                    } else {
                        continue;
                    }
                }

                var active = isCurrentPage(page.href);
                var liClass = isNew
                    ? ("left-nav-item" + (active ? " is-active" : ""))
                    : (active ? "current-menu-item active" : "");
                var iconHtml = page.icon
                    ? (isNew
                        ? '<span class="left-nav-icon"><img src="' + escapeHtml(page.icon) + '" alt="' + escapeHtml(toPlainText(page.label)) + '"></span>'
                        : '<span><img src="' + escapeHtml(page.icon) + '" alt="' + escapeHtml(toPlainText(page.label)) + '"></span> ')
                    : "";
                var labelHtml = isNew
                    ? '<span class="left-nav-text">' + toMultilineHtml(page.label) + "</span>"
                    : toMultilineHtml(page.label);

                html.push(
                    "<li" + (liClass ? ' class="' + liClass + '"' : "") + ">" +
                    '<a href="' + escapeHtml(page.href) + '"' + (active ? ' class="active"' : "") + ">" +
                    iconHtml + labelHtml +
                    "</a></li>"
                );
            }

            $list.html(html.join(""));
            rendered = true;
        }

        return rendered;
    };

    function extractResultFromResponse(res) {
        if (!res) return "";
        if (typeof res === "string") {
            var trimmed = $.trim(res);
            if (!trimmed) return "";
            try {
                return extractResultFromResponse(JSON.parse(trimmed));
            } catch (e) {
                return trimmed;
            }
        }
        if (Array.isArray(res) && res.length > 0 && res[0].RESULT) return String(res[0].RESULT);
        if (res.RESULT) return String(res.RESULT);
        if (res.d !== undefined) return extractResultFromResponse(res.d);
        return "";
    }

    function initLeftMenuByRole() {
        var cachedResult = read("ROLE_PAGES_RESULT") || read("MENU_RESULT") || "";
        var roleVal = read("ROLE") || read("ROLEID") || "";

        if (cachedResult && window.renderLeftMenuFromResult(cachedResult)) {
            return;
        }

        if (!roleVal || typeof Encrypt !== "function") return;

        var ajaxUrl = root + "MasterPage/Service/Service.aspx" +
            "?Process=" + encodeURIComponent(Encrypt("GETMENU")) +
            "&ROLEID=" + encodeURIComponent(Encrypt(roleVal));

        $.ajax({
            url: ajaxUrl,
            type: "POST",
            data: "pData",
            cache: false
        }).done(function (res) {
            var resultStr = extractResultFromResponse(res);
            if (!resultStr) return;

            store("ROLE_PAGES_RESULT", resultStr);
            window.renderLeftMenuFromResult(resultStr);
        });
    }

    initHospital();
    initLeftMenuByRole();
});