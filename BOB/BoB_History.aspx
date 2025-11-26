<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BoB_History.aspx.cs" Inherits="Leave_Attendance.BoB_History" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Bouquet of Benefits</title>
    <link rel="stylesheet" type="text/css" href="images/jqueryslidemenu.css" />
    <link href="images/style18.css" rel="stylesheet" type="text/css" />

    <script type="text/javascript" language="javascript">

        function confirmMessage() {
            return confirm('Please note that these changes will be applied for your salary structure for the entire financial year. Do you want to continue and make these changes? Click cancel to review again.');
        }

        

    </script>

    <script runat="server">

        
    </script>

    <style type="text/css">
    body
    {
    background-color: #fff !important;
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:12pt !important;
    margin:0px;
    padding:0px
    }
    html
    {
    background-color: #fff !important;
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:12pt !important;
    }
    table
    {
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:12pt !important;
    }
    .loginbutt2
    {
    background-color: #159EB3;
    border-radius: 3px;
  border: 0px solid #336666;
  padding: 3px 10px;
  color: #fff;
  font-size:12pt;
  margin:10px 0px;
  cursor:hand;
    }
    .tb1
{
background-color:#bfecfc !important;
font-family: Efra !important;
font-size:12px;
color:#000;
}
.tr1
{
background-color: #e0f6ff;
}
.td1
{
background-color:#fff;
}
.tb
{
background-color:#e1e1e1 !important;
font-family: Efra !important;
font-size:12px;
color:#000;
}
.tr
{
background-color: #f1f1f1;
}
.td
{
background-color:#fff;
padding:7px;
font-weight:normal
}
    .fixed_footer {
    position:fixed;
    width:100%;
    background-color:#666;
    padding:3px 6px;
    color:#fff;
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:11pt !important;
    bottom:0px
    }
    .tablecss {
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:11pt !important;
    }
    .textbox {
    font-family: "Effra", "Helvetia Neue", "Segoe UI" !important;
    font-size:11pt !important;
    } 
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200">
        </asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
                <table width="100%" cellpadding="0" cellspacing="0" border="0">
                    <tr>
                        <td style="background-color: #53565A; padding: 15px 10px; text-align: left; font-size: 15pt; color: #fff">Bouquet of Benefits History
                        </td>
                    </tr>
                    <tr>
                        <td style="padding: 10px">
                            <table width="100%" cellpadding="0" cellspacing="0" border="0" runat="server" id="tblRvwrDtls"
                                class="tablecss">
                                <tr>
                                    <td align="center" class="tdbg">
                                        <table width="100%" border="0" cellspacing="1" cellpadding="3" class="tablecss tb1">
                                            <tr class="tr1">
                                                <td align="center">Associate ID
                                                </td>
                                                <td align="center">Associate Name
                                                </td>
                                                <%--  <td align="center">
                                                                        Vertical</td>
                                                                    <td align="center">
                                                                        Department</td>--%>
                                            </tr>
                                            <tr class="td1">
                                                <td align="center">
                                                    <asp:Label ID="lblAscID" runat="server"></asp:Label>
                                                </td>
                                                <td align="center">
                                                    <asp:Label ID="lblAscName" runat="server"></asp:Label>
                                                </td>
                                                <%--  <td align="center">
                                                                        <asp:Label ID="lblVert" runat="server"></asp:Label></td>
                                                                    <td align="center">
                                                                        <asp:Label ID="lblDept" runat="server"></asp:Label></td>--%>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" style="color: #ff0000; height: 30px">
                                       <%-- <asp:Button ID="btnReset" runat="server" CssClass="loginbutt2" Text="Reset" OnClick="btnReset_Click" />
                                    
                                        <asp:Button ID="btnHistory" runat="server" CssClass="loginbutt2" Text="View History" OnClick="btnHistory_Click" />--%>

                                    </td>
                                </tr>

                                <tr>
                      <td align="center" valign="top"><table width="100%"  border="0" cellpadding="2" cellspacing="1" class="tablecss tb" >
                                       
                    <tr class="tr">
                        <th style="padding:10px" align="center"  class="td">Effective Date</th>
                      <th style="padding:5px" align="center"  class="td">Conveyance</th>
                      <th style="padding:5px" align="center" class="td">Food Voucher</th>
                      <th style="padding:5px" align="center" class="td">Petrol</th>
                      <th style="padding:5px" align="center" class="td">Driver </th>
                      <th style="padding:5px" align="center" class="td">Entertainment </th>
                      <th style="padding:5px" align="center" class="td">Books</th>
                        <th style="padding:5px" align="center" class="td">Child Education</th>
                        <th style="padding:5px" align="center" class="td">Telephone </th>
                        <th style="padding:5px" align="center" class="td">LTA</th>
                        <th style="padding:5px" align="center" class="td">Super Annuation(%)</th>
                        <th style="padding:5px" align="center" class="td">NPS(%)</th>
                         <th style="padding:5px" align="center" class="td">Car Lease</th>
                        <th style="padding:5px" align="center" class="td">Submitted Date</th>
                     </tr>
                    
                   
                          
                    
                    <asp:Repeater ID="rptOB" runat="server" >
                          <ItemTemplate>
                          <tr class="tr">
                             <td style="padding:10px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.Revdates")%></td>

                            <td style="padding:5px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.CONV")%></td>
                            <td style="padding:5px" align="right" class="td"><%# DataBinder.Eval(Container, "DataItem.FOODVOUCHER")%></td>
                            <td style="padding:5px" align="right"  class="td"> <%# DataBinder.Eval(Container, "DataItem.PETROL")%></td>
                            <td style="padding:5px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.DRIVER")%></td>
                            <td style="padding:5px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.ENTERTAINMENT")%></td>
                            <td style="padding:5px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.BOOKS")%></td>

                              <td style="padding:5px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.CHILDREN")%></td>
                              <td style="padding:5px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.BROADBAND")%></td>
                              <td style="padding:5px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.LTA")%></td>
                               <td style="padding:5px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.SUPANN_PER")%></td>
                               <td style="padding:5px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.NPS_PER")%></td>
                               <td style="padding:5px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.CARLEASE")%></td>
                           <td style="padding:10px" align="right" class="td"> <%# DataBinder.Eval(Container, "DataItem.CreateDates")%></td>
                               </tr>
                          
                          </ItemTemplate>
                          </asp:Repeater>   
			    </table>
                          <asp:Label ID="lblrptOB" runat="server" Text="Label"></asp:Label></td>
                    </tr>


                                




                                
                                
                                
                                
                                
                                
                                
                               
                                



                            </table>
                        </td>
                    </tr>


                </table>
                <div style="height: 80px">
                    &nbsp;
                </div>
                <div class="fixed_footer">
                    &copy; 2024 Cyient
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </form>
</body>
</html>

