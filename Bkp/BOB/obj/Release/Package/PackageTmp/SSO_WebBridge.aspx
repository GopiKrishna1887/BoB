<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SSO_WebBridge.aspx.cs" Inherits="Leave_Attendance.SSO_WebBridge" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Web-Bridge</title>
    <link href="Images_WebBridge/jqueryslidemenu.css" rel="stylesheet" type="text/css" />
    <link href="Images_WebBridge/ss.css" rel="stylesheet" type="text/css" />
    <link href="Images_WebBridge/style.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
       <table class="maintable" border="0" cellspacing="0" cellpadding="0">
  <tr>
    <td height="65" align="center" valign="bottom" style="width: 845px"><table width="835"  border="0" cellspacing="0" cellpadding="0">
        <tr> 
          <td width="50%" height="55" valign="bottom" class="logo">&nbsp;</td>
          <td align="right" valign="middle" style="padding-bottom:5px">
            <a href="http://www.infotech4all.com/SAP_Help_Docs/index.htm" target="_blank"><img src="Images_WebBridge/help_button.gif" width="93" height="32" border="0"></a>
            &nbsp;<%--<a href="#"><img src="Images_WebBridge/signout.gif" width="47" height="32" border="0" onclick="javascript:window.close()"></a>--%></td>
        </tr>
         
       
      </table></td>
  </tr>
 
   
  
   <tr>
     
    <td align="center" valign="top" style="width: 845px"><table width="835px" border="0" cellspacing="0" cellpadding="0">
        <tr> 
          <td class="ban"></td>
        </tr>
        <tr> 
          <td align="center" valign="middle">&nbsp;</td>
        </tr>
        <tr> 
          <td align="center" valign="top"><table width="98%" border="0" cellspacing="0" cellpadding="0">
              <tr> 
                <td style="border-bottom: 1px solid #DBCDB5; height:30px"><img src="Images_WebBridge/hea1.gif" width="138" height="24"></td>
              </tr>
              <tr> 
                <td valign="top" style="padding:5px"><table width="100%" border="0" cellspacing="0" cellpadding="0">
                    <tr> 
                      <td width="33%" valign="top"><table width="100%" border="0" cellspacing="0" cellpadding="0" class="text">
		<tr> 
                                    <td width="85"><img src="Images_WebBridge/im4.gif" width="61" height="59"></td>
                                    <td height="100" valign="top" style="padding-top:10px"> 
                                      <strong><span class="htext">Purchases</span></strong><br><br> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                      <a id="WDPPRC" runat="server" class="dummy">PR Creation</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                      <a id="WDPPRG" runat="server" class="dummy">PR Change</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                      <a id="WDPPRD" runat="server" class="dummy">PR Display</a><br> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                      <a id="WDPPRR" runat="server" class="dummy">PR Release</a> <br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                      <a id="WDPRPC" runat="server" class="dummy">PR Status Report</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                      <a id="WDPRPS" runat="server" class="dummy">PR Summary Report</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
				      <a id="WDPRPT" runat="server" class="dummy">Purchase Tracker</a></td>
                                  </tr>
                          <tr> 
                            <td>&nbsp;</td>
                            <%--<td height="20" valign="top" style="padding-left:8px"><img src="Images_WebBridge/ar.gif" width="12" height="12" align="absmiddle"> 
                              <a href="" class="mlink">MORE</a></td>--%>
                          </tr>
                        </table></td>
                         <td valign="top" style="border-top: 1px solid #DBCDB5"><table width="100%" border="0" cellspacing="0" cellpadding="0" class="text">
                          <tr> 
                            <td width="85"><img src="Images_WebBridge/user_man.gif" width="58" height="83"></td>
                            <td height="115" valign="top" style="padding-top:10px"> 
                              <strong><span class="htext">User Management</span></strong><br> 
                              <br> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                              <a id="WDPRUP" runat="server" class="dummy">Users & their Privileges<br></a> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                              <a id="WDPRLP" runat="server" class="dummy">Access Management<br></a> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                             <a id="WDPRUT" runat="server" class="dummy">User Transaction Log<br></a><br> </td>
                          </tr>
                          <tr> 
                            <%--<td height="20" valign="top" style="padding-left:8px"><img src="images/ar.gif" width="12" height="12" align="absmiddle"> 
                              <a href="" class="mlink">MORE</a></td>--%>
                          </tr>
                        </table></td>
                      <%--<td width="2%" align="center"><img src="Images_WebBridge/v.gif" width="1" height="120"></td>
                      <td width="33%" valign="top"><table width="100%" border="0" cellspacing="0" cellpadding="0" class="text">
		<tr> 
                                    <td width="85"><img src="Images_WebBridge/im2.gif" width="77" height="63"></td>
                                    <td height="100" valign="top" style="padding-top:10px"> 
                                      <strong><span class="htext">Projects</span></strong><br><br> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                      <a id="WDPPC" runat="server" class="dummy">Project Creation</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                      <a id="WDPPD" runat="server" class="dummy">Project Display</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
					<a id="WDPRFS" runat="server" class="dummy">Revenue Forecasting System</a></td>

                                  </tr>
                          <tr> 
                            <td>&nbsp;</td>
                          </tr>
                        </table></td>
                      <td width="2%" align="center" valign="middle"><img src="Images_WebBridge/v.gif" width="1" height="120"></td>--%>
                      <%--<td valign="top"><table width="100%" border="0" cellspacing="0" cellpadding="0" class="text">
                          <tr> 
                            <td width="85"><img src="Images_WebBridge/fin_icon.gif" width="71" height="78"></td>
                            <td height="100" valign="top" style="padding-top:10px"> 
                              <strong><span class="htext">Finance</span></strong><br> 
                              <br> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                              <a id="WDPFAM" runat="server" class="dummy">STPI Asset Maintenance</a><br>&nbsp;&nbsp;<br> 
                            </td>
                          </tr>
                          <tr> 
                            <td>&nbsp;</td>
                          </tr>
                        </table></td>--%>
                    </tr>
                    <tr> 
                     <%-- <td valign="top" style="border-top: 1px solid #DBCDB5"><table width="100%" border="0" cellspacing="0" cellpadding="0" class="text">
                          
		<tr> 
                                    <td width="85"><img src="Images_WebBridge/im9.gif" width="70" height="64"></td>
                                    <td height="130" valign="top" style="padding-top:10px">
                                        <strong><span class="htext">Sales &amp; Billing</span></strong><br><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                        <a id="WDPSOC" runat="server" class="dummy">Sales Order Creation</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                        <a id="WDPSOCG" runat="server" class="dummy">Sales Order Change</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                        <a id="WDPSOD" runat="server" class="dummy">Sales Order Display</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                        <a id="WDPBRC" runat="server" class="dummy">Bill Order Creation</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                        <a id="WDPBRCG" runat="server" class="dummy">Bill Order Change</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                        <a id="WDPBRD" runat="server" class="dummy">Bill Order Display</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                        <a id="WDPWIPC" runat="server" class="dummy">WIP Creation</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                        <a id="WDPWIPCG" runat="server" class="dummy">WIP Change</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                        <a id="WDPWIPD" runat="server" class="dummy">WIP Display</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                        <a id="WDPRPOL" runat="server" class="dummy">PO List Report</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                        <a id="WDPRSR" runat="server" class="dummy">Sales Revenue Report</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                        <a id="WDPRSOWBS" runat="server" class="dummy">WBS Element Report</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                        <a id="WDPRBD" runat="server" class="dummy">Billing Document Report</a><br></td>
                                  </tr>
                          <tr> 
                            <td>&nbsp;</td>
                          </tr>
                        </table></td>--%>
                      <td valign="top" style="border-top: 1px solid #DBCDB5"><table width="100%" border="0" cellspacing="0" cellpadding="0" class="text">
                          
		 <%--<tr> 
                                    <td width="85"><img src="Images_WebBridge/im8.gif" width="83" height="63"></td>
                                    <td height="115" valign="top" style="padding-top:10px"> 
                                      <strong><span class="htext">Reports</span></strong><br><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                      <a id="RWDPRPC" runat="server" class="dummy">Purchases</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                      <a id="WDPRPJ" runat="server" class="dummy">Projects</a><br>&nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif">
                                      <a id="WDPRSB" runat="server" class="dummy">Sales &amp; Billing<br></a> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                      <a id="WDPRHR" runat="server" class="dummy">HR Reports<br></a> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                      <a id="WDPRFN" runat="server" class="dummy">Finance<br></a> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                      <a id="WDPRRF" runat="server" class="dummy">Revenue Forecasting<br></a> &nbsp;&nbsp;&nbsp;<img src="Images_WebBridge/ar2.gif"> 
                                      <a id="WDPPRP" runat="server" class="dummy">PR Print<br></a> &nbsp;<br>
                                    </td>
                                  </tr>--%>
                          <tr> 
                          </tr>
                        </table></td>
                     
                    </tr>
                  </table></td>
              </tr>
            </table></td>
        </tr>
        <tr>
          <td>&nbsp;</td>
        </tr>
      </table></td>
   </tr>
   <tr><td class="footertop" style="width: 845px"></td></tr>
  <tr>
    <td height="50" align="center" valign="top" class="footer" style="padding-top:15px; width: 845px;"><table width="835" border="0" cellspacing="0" cellpadding="0">
        <tr>
          
		  <td align="left"><a href="http://www.cyient.com" target="_blank" class="wlink">www.cyient.com</a></td>
		  <td width="50%" align="right" style="color: #C79D88">© 2014 Copyright Cyient Ltd.,  All Rights Reserved.</td>
          
        </tr>
      </table></td>
  </tr>
</table> 
    </form>
</body>
</html>
