<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
  <html>
    <head>
      <title>Manpower Requisition -HR Online</title>
    </head>
    <body leftMargin="0" topMargin="0" MARGINHEIGHT="0" MARGINWIDTH="0">
      <form name="mailfrm">
        <table width='100%' border='0'>
          <tr>
            <td align='center'>
              <table cellSpacing='0' cellPadding='0' width='800' style='border:1px solid #336699' height='258'>
                <tbody>
                  <tr>
                    <td vAlign='middle' height='80px' align='right'>
                      <img border='0' src='http://192.168.240.52/hronline/images/visiting_card_logo.gif' width="87" height="59"/>&#xa0;&#xa0;
                    </td>
                  </tr>
                  <tr>
                    <td vAlign='middle' height='35' bgcolor='#528CAD'>
                      <font color='#00FFFF'>
                       
                          <img border='0' src='http://192.168.240.52/hronline/images/hr_logo5.gif'
                          width="133" height="23" />
                        
                      </font>
                    </td>
                  </tr>
                  <tr>
                    <td vAlign='top' height='21'>&#xa0;</td>
                  </tr>
                  <tr>
                    <td vAlign='top' align='center' height='21' ></td>
                  </tr>
                  <tr>
                    <td vAlign='top' align='center' height='21' >
                      <p align='left' style='margin-left:10'>
                        <b>
                          <font color='#BB4A00'>An MR has been approved and sent to the recruitment team Kindly Check the status page and process the same at the earliest</font>
                        </b>
                      </p>
                    </td>
                  </tr>
                  <tr>
                    <td vAlign='top' align='center' height='21'></td>
                  </tr>
                  <tr>
                    <td vAlign='top' align='left' height='21'>
                      &#xa0;&#xa0;<strong>Navigation: </strong>Please login to www.infotech4all.com
				</td>
                  </tr>
                  <tr>
                    <td vAlign='top' align='left' height='21'></td>
                  </tr>
                  <tr>
                    <td vAlign='top' align='left' height='46'>
                      <p align='left' style='margin-right:10='>
                        &#xa0;&#xa0;<b>
                          <font color='#5A29B5'>
                            Administrator, HR Online,<br/>&#xa0;&#xa0;Infotech Enterprises Ltd.,</font>
                        </b>
                      </p>
                    </td>
                  </tr>
                  <tr>
                    <td align='center'>
                      <table width='98%' cellpadding='2' cellspacing='1' border='0' bgcolor='#c1c1c1'>
                        <tr bgcolor='#e1e1e1'>
                          <td align='left'>
                            <font face='arial' size='2px'> MR No.</font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'> Dept.</font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>Location</font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>Indenter</font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>Requisition Date</font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>Date of Requirement</font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>Designation</font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>Project</font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>Required Number</font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>Skill</font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>Job Description</font>
                          </td>
                        </tr>
                        <tr bgcolor='#ffffff'>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@MRNO"/>
                            </font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@Dept"/>
                            </font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@Location"/>
                            </font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@Indenter"/> </font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@RequisitionDate"/>
                            </font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@RequiredDate"/> 
                            </font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@Designation"/>
                            </font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@Project"/>
                            </font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@RequiredNO"/>
                            </font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@Skill"/>
                            </font>
                          </td>
                          <td align='left'>
                            <font face='arial' size='2px'>
                              <xsl:value-of select="MailData/Content/@JobDesc"/>
                            </font>
                          </td>
                        </tr>
                      </table>
                    </td>
                  </tr>
                      <tr>
                        <td>&#xa0;</td>
                      </tr>
                </tbody>
              </table>
            </td>
          </tr>
        </table>
      </form>
    </body>
  </html>

  </xsl:template>

</xsl:stylesheet> 

