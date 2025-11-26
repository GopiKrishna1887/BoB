<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Leave_Application_Approval_Details.aspx.cs" Inherits="Leave_Attendance.Leave_Application_Approval_Details" %>

<!DOCTYPE html PUBLIC "-//W3C//Dtd XHTML 1.0 transitional//EN" "http://www.w3.org/tr/xhtml1/Dtd/xhtml1-transitional.dtd">
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<%@ Register Assembly="System.Web.Extensions, Version=1.0.61025.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35"
    Namespace="System.Web.UI" TagPrefix="asp" %>

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1"/>
<link href="images/style.css" rel="stylesheet" type="text/css"/>
<link href="includes/style.css" type="text/css" rel="stylesheet"/>
<link href="Includes/HRstyle.css" rel="stylesheet" type="text/css"/>
<title>:: Leave Application Details ::</title>
<script language="JavaScript" type="text/JavaScript"> 
<!--
function MM_preloadImages() { //v3.0
  var d=document; if(d.images){ if(!d.MM_p) d.MM_p=new Array();
    var i,j=d.MM_p.length,a=MM_preloadImages.arguments; for(i=0; i<a.length; i++)
    if (a[i].indexOf("#")!=0){ d.MM_p[j]=new Image; d.MM_p[j++].src=a[i];}}
}
 
function MM_findObj(n, d) { //v4.01
  var p,i,x;  if(!d) d=document; if((p=n.indexOf("?"))>0&&parent.frames.length) {
    d=parent.frames[n.substring(p+1)].document; n=n.substring(0,p);}
  if(!(x=d[n])&&d.all) x=d.all[n]; for (i=0;!x&&i<d.forms.length;i++) x=d.forms[i][n];
  for(i=0;!x&&d.layers&&i<d.layers.length;i++) x=MM_findObj(n,d.layers[i].document);
  if(!x && d.getElementById) x=d.getElementById(n); return x;
}
 
function MM_swapImgRestore() { //v3.0
  var i,x,a=document.MM_sr; for(i=0;a&&i<a.length&&(x=a[i])&&x.oSrc;i++) x.src=x.oSrc;
}
 
function MM_swapImage() { //v3.0
  var i,j=0,x,a=MM_swapImage.arguments; document.MM_sr=new Array; for(i=0;i<(a.length-2);i+=3)
   if ((x=MM_findObj(a[i]))!=null){document.MM_sr[j++]=x; if(!x.oSrc) x.oSrc=x.src; x.src=a[i+2];}
}
//-->
function select_deselectAll (idVal,chkVal) 
{ 
    var frm = document.forms[0];
     // Loop through all elements
    for (i=0; i<frm.length; i++) 
    {
        // Look for our Header Template's Checkbox
         if (idVal.indexOf ('chkSel') != -1) 
        {
           // Check if main checkbox is checked, then select or deselect datagrid checkboxes 
            if(chkVal == true) 
            {
                frm.elements[i].checked = true;
            } 
            else 
            {
                frm.elements[i].checked = false;
            }
            // Work here with the Item Template's multiple checkboxes
        } 
        else if (idVal.indexOf ('DeleteThis') != -1) 
        {
            // Check if any of the checkboxes are not checked, and then uncheck top select all checkbox
            if(frm.elements[i].checked == false) 
            {
                frm.elements[1].checked = false; //Uncheck main select all checkbox
            }
        }
    }

}





var TargetBaseControl = null;
        
   window.onload = function()
   {
      try
      {
         //get target base control.
         TargetBaseControl = 
           document.getElementById('<%= this.gridLeaveApprDtls.ClientID %>');
      }
      catch(err)
      {
         TargetBaseControl = null;
      }
   }
        
   function TestCheckBox()
   {   
          
      if(TargetBaseControl == null) return false;
      
      //get target child control.
      var TargetChildControl = "chkSel";
            
      //get all the control of the type INPUT in the base control.
      var Inputs = TargetBaseControl.getElementsByTagName("input"); 
            
      for(var n = 0; n < Inputs.length; ++n)
         if(Inputs[n].type == 'checkbox' && 
            Inputs[n].id.indexOf(TargetChildControl,0) >= 0 && 
            Inputs[n].checked)
          return true;        
            
      alert('Your need to select at least one record before you can approve/forward any leave!');
   
      return false;
   }
    
   function FrwdAuthChk()
   {
       if(TestCheckBox())
       {
            if(document.getElementById("ddlForwardTo").value == "")
            {
                alert("Please select forwarding authority");
                document.getElementById("ddlForwardTo").focus();
                return false;
            }
       }
       else
       {
        return false;
       }
       document.frmLeaveApprDtls.btnForward.style.visibility="hidden"; 
       document.frmLeaveApprDtls.btnApprove.style.visibility="hidden";
   }

   function Check()
   {
       if(TestCheckBox())
       {
             mesgdiv.innerText=''
             mesgdiv.innerHTML  = '<B>'+'Processing please wait...'+'<B>';
             
             document.frmLeaveApprDtls.btnForward.style.visibility="hidden"; 
             document.frmLeaveApprDtls.btnApprove.style.visibility="hidden";
             
       }
       else
       {
            return false;
       }
   }
</script>
 
 
</head>
 
<body leftmargin="0" topmargin="0" rightmargin="0" bottommargin="0">
<table cellspacing="0" cellpadding="0" width="100%" border="0">
  <tbody>
  
  <tr>
    <td width="100%" valign="top">
    <form id = "frmLeaveApprDtls" runat="server">
       <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="1200">
       </asp:ScriptManager>
       <asp:UpdatePanel ID = "UpdatePanel1" runat="server">
       <ContentTemplate>
    <asp:HiddenField ID = "hdnRefNo" runat="server" />
    <asp:HiddenField ID = "hdnEmpNo" runat="server" />
    <asp:HiddenField ID = "hdnLeaveType" runat="server" />
    <asp:HiddenField ID = "hdnAppliedDate" runat="server" />
    <asp:HiddenField ID = "hdnLeaveYear" runat="server" />
        <table cellspacing="0" cellpadding="0" width="100%" border="0">
          <tbody>
          <tr>
            <td width="100%" height="13" align="left" bgcolor="528CAD"><table cellspacing="0" cellpadding="0" width="100%" border="0">
                <tbody>
                  <tr>
                    <td width="22%" height="40"><img src="images/hr_logo5.gif" width="133"></td>
                    <td width="73%" height="30" align="right"><marquee 
                  style="FONT-SIZE: 8pt; COLOR: #ffffff; FONT-FAMILY: Verdana" 
                  scrolldelay="150" width="600" height="13">
                      </marquee></td>
                    <td valign="middle" align="center" width="5%" height="30"><a href="body.aspx" onmouseout="MM_swapImgRestore()" onmouseover="MM_swapImage('Image2','','images/b_home_over.gif',1)"><img src="images/b_home.gif" alt="Home" name="Image2" width="22" height="22" border="0"></a></td>
                  </tr>
                </tbody>
            </table></td>
          </tr>
          <tr>
            <td width="100%" align="middle" valign="top" bgcolor="#ffffff"><div align=center>
              <table width="100%" border="0" cellpadding="0" cellspacing="0" class="mtt">
                <tr>
                 <td width="3%" bgcolor="528CAD">&nbsp;</td>
                  <td width="94%" align="right" class="newf" style="padding-right:10px"><strong><font color="#ff6600"><%=System.DateTime.Now.DayOfWeek%>,&nbsp;<%=Session["MonthName"]%>&nbsp;<%=System.DateTime.Now.Day%>,&nbsp;<%=System.DateTime.Now.Year%></font></strong></td>
                  <td width="3%" height="25" bgcolor="528CAD">&nbsp;</td>
                </tr>
              </table>
            </div></td>
          </tr>
          <tr>
            <td align="center" valign="top" bgcolor="#ffffff"><table width="94%" cellpadding="0" cellspacing="0" class="mtt" style="border-left:1px solid #528CAD; border-right:1px solid #528CAD; border-bottom:1px solid #528CAD">
              <tbody>
              <center>
                <tr>
                  <td width="100%" height="25" align="left" 
                bgcolor="50B2EA">
                  <p style="MARGIN-LEFT: 11px"><font color="#ffffff"><strong>Approval  Details</strong></font></p>
                  </td>
                  <td align="right" width="50%" bgcolor="50B2EA" 
                height="25"><p style="MARGIN-RIGHT: 15px">&nbsp;</p></td>
                </tr>
                <tr align="center">
                  <td width="100%" height="1" colspan="2">
                   
                  </td>
                </tr>
				<tr align="center" valign="top">
                  <td colspan="2"><table width="98%"  border="0" cellspacing="0" cellpadding="0">
                    <tr>
                      <td height="30" align="right">
                      <asp:Button ID="btnForward" runat="server" CssClass="but2" Text = "Forward" OnClick="btnForward_Click" />
                      <asp:Button ID="btnApprove" runat="server" CssClass="but2" Text = "Approve" OnClick="btnApprove_Click" />
                      
                      </td>
                    </tr>
                  </table></td>
                </tr>
                <tr><td align="center" colspan="2"><font color="red"><div name="mesgdiv" id="mesgdiv"></div></font></td></tr>
                <tr align="center" valign="top">
                  <td colspan="2"><table width="98%"  border="0" cellpadding="2" cellspacing="1" bgcolor="#74A3DC" class="mtt">
                    <tr align="center" bgcolor="#E1E1E1">
                      <td width="20%" align="left" bgcolor="#C0D6EF"><strong>Forward to: </strong></td>
                      <td align="left" bgcolor="#FFFFFF">
                      <asp:DropDownList ID = "ddlForwardTo" runat="server" CssClass="textfield1" />
                      
                      </td>
                      </tr>
                  </table></td>
                </tr><tr align="center" valign="top">
                  <td colspan="2">&nbsp;</td>
                </tr>
                <tr align="center" valign="top">
                  <td colspan="2"><table width="98%"  border="0" cellspacing="0" cellpadding="0">
                     <tr>
                      <td align="center" class="mtt"><table width="100%"  border="0" cellpadding="2" cellspacing="1" bgcolor="#C1C1C1" class="mtt">
                        <tr align="center" bgcolor="#E1E1E1">
                          <td><strong>Associate ID </strong></td>
                          <td><strong>Designation</strong></td>
                          <td bgcolor="#E1E1E1"><strong>Function / Vertical </strong></td>
                          <td><strong>Department</strong></td>
                          </tr>
                        <tr align="center" bgcolor="#FFFFFF">
                          <td><asp:Label ID = "lblEmpNo" runat="server" /></td>
                          <td><asp:Label ID = "lblDesg" runat="server" /></td>
                          <td><asp:Label ID = "lblVert" runat="server" /></td>
                          <td><asp:Label ID = "lblDept" runat="server" /></td>
                          </tr>
                      </table> </td>
                    </tr>
					<tr>
                      <td align="left" class="mtt">&nbsp;</td>
                    </tr>
                    <tr>
                      <td align="left" valign="top" class="mtt"><table width="100%"  border="0" cellpadding="2" cellspacing="1" bgcolor="#C1C1C1" class="mtt">
                        <tr align="center" bgcolor="#E1E1E1">
                          <td width="20%" align="left"><strong>Type:</strong></td>
                          <td align="left" bgcolor="#FFFFFF"><asp:Label ID = "lblType" runat="server" /></td>
                          <td width="20%" align="left" bgcolor="#e1e1e1"><strong> Applied Date: </strong></td>
                          <td align="left" bgcolor="#FFFFFF"><asp:Label ID = "lblAppDate" runat="server" /></td>
                        </tr>
                        <tr align="center" bgcolor="#E1E1E1">
                          <td align="left"><strong>App ./Rej Date: </strong></td>
                          <td align="left" bgcolor="#FFFFFF"><asp:Label ID = "lblAppRej" runat="server" /></td>
                          <td align="left" bgcolor="#e1e1e1"><strong>Comments/Remarks:</strong></td>
                          <td align="left" bgcolor="#FFFFFF"><asp:Label ID = "lblComments" runat="server" /></td>
                        </tr>
                      </table></td>
                    </tr>
                    <tr>
                      <td height="35" align="center" valign="middle" class="mtt">
                      <%--<input name="Submit" type="submit" class="but2" value="Select All">--%>
                      </td>
                    </tr>
					<tr>
					  <td height="30" align="right">Remarks(If any):
					  <asp:TextBox ID = "txtRemarks" runat="server" CssClass = "textfield1" MaxLength="100" />
					    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" FilterMode="InvalidChars" InvalidChars="<>`~!@#$%^&*-_=+|{}[]" TargetControlID="txtRemarks">
                          </cc1:FilteredTextBoxExtender>
                          <%--<cc1:MaskedEditExtender ID="MaskedEditExtender1" runat="server" Mask="?{100}" TargetControlID="txtRemarks" PromptCharacter="" />--%>
					     </td>
					</tr>
                    <tr align="center" valign="top">
                <td colspan="2">
                <asp:GridView ID="gridLeaveApprDtls" BorderWidth="0" Width="100%" CellPadding="2" CellSpacing="1"
                   BackColor="#c1c1c1" HeaderStyle-BackColor="#D8D8D8"  runat="server" AutoGenerateColumns="False" 
                   CssClass="bodytext" OnRowDataBound="gridLeaveApprDtls_DataBound" 
                   AllowPaging = "false" 
                   RowStyle-HorizontalAlign ="left" >
                   <Columns>
                   <asp:TemplateField AccessibleHeaderText="SrlNo" HeaderText="SrlNo" HeaderStyle-HorizontalAlign="center" HeaderStyle-BackColor="#D8D8D8" >
                            <ItemStyle  HorizontalAlign="center" BackColor="#ffffff" />
                            <ItemTemplate > 
                                <%#Container.DataItemIndex + 1%>
                            </ItemTemplate>
                            <FooterStyle HorizontalAlign="Center" BackColor="#ffffff" />
                       </asp:TemplateField>
                   
                   <asp:TemplateField HeaderText="Select" HeaderStyle-HorizontalAlign="center" HeaderStyle-BackColor="#D8D8D8" >
                            <ItemStyle  HorizontalAlign="center" BackColor="#ffffff" />
                            <HeaderTemplate>
                             <input id="chkAllItems" type="checkbox" onclick="select_deselectAll('chkSel',this.checked)"/>
                             </HeaderTemplate>
                            <ItemTemplate > 
                                <asp:CheckBox ID = "chkSel" runat="server" />
                            </ItemTemplate>
                           
                   </asp:TemplateField>
                   
               
                  <asp:TemplateField AccessibleHeaderText="Leave Date" HeaderText="Leave Date" HeaderStyle-HorizontalAlign="center" HeaderStyle-BackColor="#D8D8D8">
                    <ItemStyle  HorizontalAlign="Center" BackColor="#ffffff" />
                    <ItemTemplate > 
                     <asp:Label ID = "lblLeaveDate" runat = "server" Text = '<%# DataBinder.Eval(Container.DataItem, "LEAVEDATE")%>' />
                    </ItemTemplate>
                   </asp:TemplateField>
                   
                   <asp:TemplateField AccessibleHeaderText="REFNO" HeaderText="REFNO" HeaderStyle-HorizontalAlign="center" HeaderStyle-BackColor="#D8D8D8" Visible = "false" >
                    <ItemStyle  HorizontalAlign="Center" BackColor="#ffffff" />
                    <ItemTemplate > 
                     <asp:Label ID = "lblRefNo" runat = "server" Text = '<%# DataBinder.Eval(Container.DataItem, "REFNO")%>' />
                    </ItemTemplate>
                   </asp:TemplateField>
                   
                    <asp:TemplateField AccessibleHeaderText="EMPNO" HeaderText="EMPNO" HeaderStyle-HorizontalAlign="center" HeaderStyle-BackColor="#D8D8D8" Visible = "false" >
                    <ItemStyle  HorizontalAlign="Center" BackColor="#ffffff" />
                    <ItemTemplate > 
                     <asp:Label ID = "lblEmpNo" runat = "server" Text = '<%# DataBinder.Eval(Container.DataItem, "EMPNO")%>' />
                    </ItemTemplate>
                   </asp:TemplateField>
                
                    <asp:TemplateField AccessibleHeaderText="STATUS" HeaderText="STATUS" HeaderStyle-HorizontalAlign="center" HeaderStyle-BackColor="#D8D8D8" Visible = "false" >
                    <ItemStyle  HorizontalAlign="Center" BackColor="#ffffff" />
                    <ItemTemplate > 
                     <asp:Label ID = "lblStatus" runat = "server" Text = '<%# DataBinder.Eval(Container.DataItem, "STATUS")%>' />
                     <asp:HiddenField ID = "hdnStatus" runat = "server" Value = '<%# DataBinder.Eval(Container.DataItem, "STATUS")%>' />
                    </ItemTemplate>
                   </asp:TemplateField>
                  </Columns>
                  
                   </asp:GridView>
                   </td>
                   </tr>
				<tr align="center" valign="top">
                  <td colspan="2">&nbsp;</td>
                </tr>
          		 
              </center>
            </table></td>
          </tr>
          <tr>
            <td valign="top" bgcolor="#ffffff">&nbsp;</td>
          </tr>
          
        </table>
        </ContentTemplate>
        </asp:UpdatePanel>
    </form></td>
  </tr>
  </tbody>
</table>
</body>
</html>
