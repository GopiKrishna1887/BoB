<?xml version="1.0" encoding="utf-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1"/>
      <title>Awards Nomination - TOM</title>
    </head>

  <body>
    <table width="100%"  border="0" cellspacing="0" cellpadding="0">
      <tr>
        <td align="center" valign="top">&#xa0;</td>
      </tr>
      <tr>
        <td align="center" valign="top">
          <table width="900"  border="0" cellpadding="0" cellspacing="1" bgcolor="#528CAD">
            <tr>
              <td align="center" valign="top" bgcolor="#FFFFFF">
                <table width="900"  border="0" cellspacing="0" cellpadding="0">
                  <tr>
                    <td height="64" valign="top">
                      <a href='http://192.168.240.52/hronline'>
                        <img border='0' src='http://192.168.240.52/hronline/images/hr_banner.jpg'
                        width="33" height="23" />
                      </a>
                      <!--<img src="hr_banner.jpg" width="900" height="64"/>-->
                    </td>
                  </tr>

                  <tr>
                    <td>&#xa0;</td>
                  </tr>
                  <tr>
                    <td align="center" valign="top">
                      <table width="95%"  border="0" cellspacing="0" cellpadding="0">
                        <tr>
                          <td align="left" valign="top">
                            <font face="arial" size="2px">
                              <strong>
                                <xsl:value-of select="MailData/Content/@FwdAuth_Name"/> 
                              </strong>
                              <br>
                                </br>
                                  This is to inform you that <em>
                                    <xsl:value-of select="MailData/Content/@By"/>
                                  </em> has forwarded a Nomination
                                  for Team of the Month numbered  <xsl:value-of select="MailData/Content/@Prelimno"/>
                                  .
                                  Kindly check the Nomination and process the same at the
                                  earliest.

                                </font>
                          </td>
                        </tr>
                        <tr>
                          <td align="left">
                            <font face="arial" size="2px">&#xa0; </font>
                          </td>
                        </tr>
                        <tr>
                          <td align="left">
                            <font face="arial" size="2px">

                            </font>
                          </td>
                        </tr>
                        <tr>
                          <td>&#xa0;</td>
                        </tr>
                        <tr>
                          <td align="left" valign="top">
                            <font face="arial" size="2px" color="#ff6600">
                              <strong>
                                Administrator,<br>
                                  HR Online</br>
                                    Infotech Enterprises Ltd.,
                                  
                              </strong>
                         
                            </font>
                          </td>
                        </tr>
                      </table>
                    </td>
                  </tr>
                  <tr>
                    <td>&#xa0;</td>
                  </tr>
                  <tr>
                    <td>&#xa0;</td>
                  </tr>
                  <tr>
                    <td height="22" align="center" bgcolor="#94C4DF">
                      <font face="arial" size="1px">Copyright 2010 Infotech Enterprises Ltd.</font>
                    </td>
                  </tr>
                </table>
              </td>
            </tr>
          </table>
        </td>
      </tr>
      <tr>
        <td align="center" valign="top">&#xa0;</td>
      </tr>
    </table>
  </body>
</html>

</xsl:template>

</xsl:stylesheet> 

