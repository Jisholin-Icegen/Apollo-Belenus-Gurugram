<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Bulk.aspx.cs" Inherits="Admin_Bulk" %>

<%--<%@ Register TagPrefix="telerik" Namespace="Telerik.QuickStart" %>--%>
<%@ Register TagPrefix="telerik" Namespace="Telerik.Charting" %>
<%@ Register TagPrefix="telerik" Namespace="Telerik.Web.UI" Assembly="Telerik.Web.UI" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bulk Upload</title>
    <link rel="stylesheet" type="text/css" href="../css/style.css" />
    <script src="../js/jquery-3.6.4.min.js" type="text/javascript"></script>
    <script src="../js/ChangePassword.js" type="text/javascript"></script>
    <telerik:RadCodeBlock ID="RadCodeBlock" runat="server">
        <script type="text/javascript">
            var ServiceCode = '1', EServiceCode = '', callFrom = 'Parent',
                ConProtocol = '<%=ConfigurationManager.AppSettings["HTTP"].ToString() %>';
            $(document).ready(function () {
                ServiceCode = sessionStorage.getItem('ServiceCode');
                document.getElementById('HFUserID').value = sessionStorage.getItem('ID');
                document.getElementById('HFServiceCode').value = ServiceCode;

                $('.services-btn-icon').click(function () {
                    $('.services-btn-icon').removeClass('active');
                    ServiceCode = $(this).attr('id').replace("divService", "");
                    callFrom = 'Parent'
                    document.getElementById('HFServiceCode').value = ServiceCode;
                    setRootServices(this);
                    $(this).addClass('active');
                });

                if (ServiceCode == null)
                    $('.services-btn-icon').first().trigger('click');
                else {
                    ServiceCode = (ServiceCode == '0') ? "1" : ServiceCode;
                    sessionStorage.setItem('ServiceCode', ServiceCode);
                    document.getElementById('HFServiceCode').value = ServiceCode;
                    $('#divService' + ServiceCode).trigger('click');
                }

                getAccess();
            });

            function setRootServices(ele) {
                $('.services-btn-icon').removeClass('active');
                $(ele).addClass('active');
                var rgbColor = $(ele).data('color');
                sessionStorage.setItem('ServiceCode', ServiceCode);
                var rgbaColor = rgbColor.replace('rgb', 'rgba').replace(')', ', 0.1)');
                $(':root').css('--active-color', rgbColor);
                $(':root').css('--active-bg-color', rgbaColor);
            }
        </script>
    </telerik:RadCodeBlock>
    
    <style type="text/css">
        /* Fix 3 & 4: Proper Alignment and Hand Cursor */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            background: #E5F1FF;
            font-family: Arial, Helvetica, sans-serif;
        }
        
        /* Main Container */
        .bulk-container {
            max-width: 600px;
            margin: 50px auto;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        /* Services Navigation */
        .services-nav {
            background: white;
            padding: 20px;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .services-nav label {
            font-size: 16px;
            font-weight: bold;
            color: #333;
            display: block;
            margin-bottom: 15px;
        }
        
        .services-buttons {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .services-btn-icon {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 10px 20px;
            background: #f5f5f5;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .services-btn-icon:hover {
            transform: translateY(-2px);
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        
        .services-btn-icon.active {
            background-color: rgba(255, 116, 0, 0.1);
            border-left: 3px solid #FF7400;
        }
        
        .services-btn-icon.active span {
            color: #FF7400;
            font-weight: bold;
        }
        
        .services-btn-icon img {
            width: 24px;
            height: 24px;
        }
        
        /* Upload Task Section - Fixed Alignment */
        .upload-section {
            padding: 30px;
        }
        
        /* Removed the meaningless "Task" text - Fixed */
        .upload-title {
            font-size: 20px;
            font-weight: bold;
            color: #333;
            margin-bottom: 25px;
            padding-bottom: 10px;
            border-bottom: 2px solid #FF7400;
            display: inline-block;
        }
        
        /* Proper Form Alignment */
        .form-group {
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .form-label {
            width: 100px;
            font-weight: 600;
            color: #555;
            font-size: 14px;
        }
        
        .form-field {
            flex: 1;
        }
        
        /* Button Group - Fixed Alignment */
        .button-group {
            display: flex;
            gap: 20px;
            margin-top: 30px;
            justify-content: center;
        }
        
        /* Button Styles - Hand Cursor Fixed */
        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer !important;
            transition: all 0.3s ease;
            min-width: 140px;
        }
        
        .btn:hover {
            cursor: pointer !important;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        
        .btn:active {
            transform: translateY(0);
        }
        
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        
        .btn-secondary:hover {
            background-color: #5a6268;
        }
        
        .btn-primary {
            background-color: #FF7400;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #e06600;
        }
        
        /* RadUpload Styles - Hand Cursor Fixed */
        div.RadUpload .ruBrowse {
            background-color: #FF7400 !important;
            border-color: #FF7400 !important;
            color: white !important;
            padding: 8px 20px !important;
            border-radius: 6px !important;
            font-size: 14px !important;
            font-weight: 500 !important;
            cursor: pointer !important;
            height: 38px !important;
            font-family: Arial, sans-serif !important;
        }
        
        div.RadUpload .ruBrowse:hover {
            background-color: #e06600 !important;
            cursor: pointer !important;
        }
        
        .RadUpload .ruFakeInput,
        .RadUpload .ruFileWrap {
            height: 38px !important;
        }
        
        .RadUpload .ruFileInput {
            cursor: pointer !important;
        }
        
        /* Error Message */
        .error-message {
            text-align: center;
            margin-top: 20px;
            padding: 10px;
        }
        
        .error-message span {
            color: red;
            font-weight: bold;
        }
        
        #divService2 {
            display: none !important;
        }
        
        @media (max-width: 500px) {
            .bulk-container {
                margin: 20px;
            }
            
            .form-group {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .form-label {
                width: auto;
            }
            
            .form-field {
                width: 100%;
            }
            
            .button-group {
                flex-direction: column;
                gap: 10px;
            }
            
            .btn {
                width: 100%;
            }
        }

        .custom-file-upload {
    display: flex;
    align-items: center;
}

.file-input {
    display: none;
}

.browse-btn {
    background-color: #FF7400;
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 6px;
    cursor: pointer;
    display: flex;
    align-items: center;
    gap: 8px;
    font-weight: 600;
    font-size: 14px;
    transition: all 0.3s ease;
    width: 100%;
    justify-content: space-between;
}

.browse-btn:hover {
    background-color: #e06600;
    transform: translateY(-1px);
    cursor: pointer;
}

.browse-icon {
    font-size: 20px;
}

.selected-file-name {
    background-color: rgba(255, 255, 255, 0.2);
    padding: 5px 10px;
    border-radius: 4px;
    font-size: 12px;
    font-weight: normal;
    max-width: 200px;
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
        <asp:HiddenField ID="HFUserID" runat="server" ClientIDMode="Static" />
        <asp:HiddenField ID="HFServiceCode" runat="server" ClientIDMode="Static" />

        <asp:Panel ID="panel1" runat="server">
            <div class="bulk-container">
                <div class="services-nav">
                    <div class="services-buttons">
                        <div class="services-btn-icon active" data-color="rgb(255, 116, 0)" id="divService1">
                            <img src="../images/porter-icon.svg" alt="Portering" />
                            <span>Portering</span>
                        </div>
                        <div class="services-btn-icon" data-color="rgb(12, 188, 139)" id="divService2" style="display:none">
                            <img src="../images/cater-icon.png" alt="Receipt and Distribution" />
                            <span>Receipt and Distribution</span>
                        </div>
                    </div>
                </div>

                <div class="upload-section">
                    <div class="upload-title">Upload Task</div>
    
<div class="form-group">
    <div class="form-label">Select File:</div>
    <div class="form-field">
        <div class="custom-file-upload">
            <asp:FileUpload ID="FileUploadTask" runat="server" CssClass="file-input" onchange="updateFileName(this)" />
            <button type="button" class="browse-btn" onclick="document.getElementById('<%= FileUploadTask.ClientID %>').click();">
                <span class="browse-icon">📁</span> Browse Files
                <span id="fileNameDisplay" class="selected-file-name">No file chosen</span>
            </button>
        </div>
    </div>
</div>    
                    <div class="button-group">
                        <asp:Button ID="btnHrTmp" runat="server" 
                            Text="Get Template" 
                            OnClick="btnTaskTmp_Click"
                            CssClass="btn btn-secondary" />
        
                        <asp:Button ID="btnHrSubmit" runat="server" 
                            Text="Submit" 
                            OnClick="btnTaskSubmit_Click" 
                            CssClass="btn btn-primary" />
                    </div>
    
                    <div class="error-message">
                        <asp:Label ID="Errorlb" ForeColor="Red" Font-Bold="true" runat="server"></asp:Label>
                    </div>
                </div>

            </div>
        </asp:Panel>
    </form>
</body>
</html>

<script type="text/javascript">
    function updateFileName(input) {
        var fileName = input.value;
        if (fileName) {
            fileName = fileName.split('\\').pop();
            document.getElementById('fileNameDisplay').innerHTML = fileName;
        } else {
            document.getElementById('fileNameDisplay').innerHTML = 'No file chosen';
        }
    }
</script>