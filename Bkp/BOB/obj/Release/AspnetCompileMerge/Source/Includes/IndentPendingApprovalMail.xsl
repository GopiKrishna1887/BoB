<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <head>
        <title>Manpower Requisition Pending-HR Online</title>
      </head>
      <body leftMargin="0" topMargin="0" MARGINHEIGHT="0" MARGINWIDTH="0">
        <form name="mailfrm">
          <TABLE cellSpacing="0" cellPadding="0" width="438" border="0" height="258">
            <TBODY>
              <tr>
                <td vAlign="top" width="509" height="1" background="http://192.168.240.52/hronline/images/linebg.gif">
                  <p align="right">
                    <img border="0" src="http://192.168.240.52/hronline/images/infologo3.gif"
                    width="105" height="34"/>
                  </p>
                </td>
              </tr>							  <tr>
                <td vAlign="top" width="509" height="21" bgcolor="#1852AD">
                  <font color="#00FFFF">
                    <!--<a href='http://192.168.240.52/hronline'>-->
                      <img border='0' src='http://192.168.240.52/hronline/images/hr_logo5.gif'
                    width="133" height="23"/>
                      <!--</a>-->
                    </font>
                </td>
              </tr>
              <tr>
                <td vAlign='top' width='509' height='21'>&#xa0;</td>
              </tr><tr>
                <td vAlign='middle' width='509' height='21' align='left' >
                  <p align='left' style='margin-left: 10' >
                    <b>
                      <font color='#5828B0'></font>
                      <font color='#BB4A00'> </font>
                      <font color='#5828B0'>
                       Dear &#xa0; <xsl:value-of select="MailData/Content/@NameTo"/>,
                      </font>
                    </b>
                  </p>
                  </td>
              </tr>
              <tr>
                <td vAlign='top' width='509' align='center' height='21'></td>
              </tr><tr>
                <td vAlign='top' width='509' align='center' height='21' >
                  <p align='left' style='margin-left: 25' >
                    <b>
                      <font color='#BB4A00'>This is to inform you that </font>
                      <font color='#5828B0'>
                        <xsl:value-of select="MailData/Content/@FwdBy"/>
                      </font>
                      <font color='#BB4A00'> has forwarded an indent numbered </font>
                      <font color='#5828B0'>
                        <xsl:value-of select="MailData/Content/@IndentNO"/>
                      </font>
                      <font color='#BB4A00'> for your Recommendation/Approval. Kindly check the indenters status page and process the same at the earliest.</font>
                    </b>
                  </p>
                  </td>
              </tr><tr>
                <td vAlign='top' width='509' align='center' height='21'></td>
              </tr><tr>
                <td vAlign='top' width='509' align='center' height='21'>
					<!--<a href='http://192.168.240.52/hronline'>http://192.168.240.52/hronline</a>-->
					<strong>Navigation: </strong>Please login to www.infotech4all.com
				</td>
              </tr><tr>
                <td vAlign='top' width='509' align='center' height='21'>
                  <p align='right' style='margin-right: 100' />
                  </td>
              </tr><tr>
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
            </TBODY>
          </TABLE>
        </form>
      </body>
    </html>


  </xsl:template>

</xsl:stylesheet>

