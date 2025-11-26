<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <head>
        <title>Manpower Requisition</title>
      </head>
      <body leftMargin="0" topMargin="0" MARGINHEIGHT="0" MARGINWIDTH="0">
        <form name="mailfrm">
          <table cellSpacing="0" cellPadding="0" width="438" border="0" height="258">
            <tbody>
              <tr>
                <td vAlign="top" width="509" height="1" background="http://192.168.240.52/hronline/images/linebg.gif">
                  <p align="right">
                    <img border="0" src="http://192.168.240.52/hronline/images/infologo3.gif"
                    width="105" height="34"/>
                  </p>
                </td>
              </tr>
              <tr>
                <td vAlign="top" width="509" height="21" bgcolor="#1852AD">
                  <font color="#00FFFF">
                    <!--<a href='http://192.168.240.52/hronline'>-->
                      <img border='0' src="http://192.168.240.52/hronline/images/hr_logo5.gif"
                      width="133" height="23" />
                    <!--</a>-->
                  </font>
                </td>
              </tr>
              <tr>
                <td vAlign='top' width='509' align='center' height='21'>
                  <p align='left' style='margin-left: 25' >
                    <b>
                      <font color="#5828B0">Dear Support,</font>
                    </b>
                  </p>
                  </td>
              </tr>
              <tr>
                <td vAlign='top' width='509' align='center' height='21'>
                  <p align='left' style='margin-left: 25' >
                    <b>
                      <font color='#BB4A00'>This is to inform you that there is a requisition for <xsl:value-of select="MailData/Content/@ReqType"/> in the Manpower Requisition Numbered </font>
                      <font color='#5828B0'>
                        <xsl:value-of select="MailData/Content/@ReqNO"/> 
                      </font>
                      <font color='#BB4A00'>  raised by</font>
                      <font color='#5828B0'>
                        &#xa0;<xsl:value-of select="MailData/Content/@RaisedBy"/> &#xa0;
                      </font>
                      <font color='#BB4A00'></font>
                    </b>
                  </p>
                </td>
              </tr>
              <tr>
                <td vAlign='top' width='509' align='center' height='21'>
                  <b>
                    <font color='#BB4A00'>Kindly check the MR Status page and process the same.</font>
                  </b>
                </td>
              </tr>
              <tr>
                <td vAlign='top' width='509' align='center' height='21'>&#xa0;</td>
              </tr>
              <tr>
                <td vAlign='top' width='509' align='center' height='21'>
                  <table border='0' width='100%' cellspacing='0' cellpadding='0'>
                    <tr>
                      <td width='45%'>
                        <p style='margin-left: 25'>
                          <font face='Verdana' size='2'>From Infocity:</font>
                        </p>
                      </td>
                      
                      <td width='55%'>
                        <font face='Verdana' size='2'>
							<!--<a href='https://192.168.240.52/hronline'>https://192.168.240.52/hronline</a>-->
							<strong>Navigation: </strong>Please login to www.infotech4all.com
						</font>
                      </td>
                    </tr>
                    <tr>
                      <td width='100%' colspan='2'>&#xa0;</td>
                    </tr>
                    <tr>
                      <td width='45%'>
                        <p style='margin-left: 25'>
                          <font face='Verdana' size='2'>From Other Locations:</font>
                        </p>
                      </td>
                      <td width='55%'>
                        <font face='Verdana' size='2'>
							<!--<a href='https://203.200.218.52/hronline'>https://203.200.218.52/hronline</a>-->
							<strong>Navigation: </strong>Please login to www.infotech4all.com
						</font>
                      </td>
                    </tr>
                    <tr>
                      <td vAlign='top' width='509' align='center' height='21'>
                        <p align='right' style='margin-right: 100'/>
                      </td>
                    </tr>
                    <tr>
                      <td vAlign='top' width='561' align='center' height='46'>
                        <p align='right' style='margin-right: 10'>
                          <b>
                            <font color='#5A29B5'>
                              Administrator, HR Online,<br/>Infotech Enterprises Ltd.,
                            </font>
                          </b>
                        </p>
                      </td>
                    </tr>
                  </table>
                </td>
              </tr>
                  </tbody>
          </table>
        </form>
      </body>
    </html>

  </xsl:template>

</xsl:stylesheet>

