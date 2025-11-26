using System;
using System.Collections.Generic;
using System.Text;
using System.Net.Mail;
using System.Xml;
using System.Xml.Xsl;
using System.IO;

namespace Common_methods
{
    public class Common
    {
        public const string strHomePage = "body.aspx";
        public string currentDate()
        {
            string strDate = null;
            string strText = null;

            strText = DateTime.Now.Day.ToString();
            if (strText.Length == 1)
                strText = "0" + strText;
            strDate = strText + "/";

            strText = DateTime.Now.Month.ToString();
            if (strText.Length == 1)
                strText = "0" + strText;
            strDate = strDate + strText + "/" + DateTime.Now.Year.ToString();

            return strDate;
        }

        public string DateFormat(string strDate, string strDateFormat)
        {
            string strConvertDate = "";
            string strReturnDate = "";

            //Converts date form "DD/MM/YYYY" to "MM/DD/YYYY"
            if ((strDate != "") && (strDateFormat == "DD/MM/YYYY"))
            {
                string[] strArr;
                strArr = strDate.Split('/');
                if (strArr[0].Length < 2)
                    strArr[0] = "0" + strArr[0];
                if (strArr[1].Length < 2)
                    strArr[1] = "0" + strArr[1];
                strConvertDate = strArr[1] + "/" + strArr[0] + "/" + strArr[2];

            }

            //Converts date form "MM/DD/YYYY" to "DD/MM/YYYY"
            if ((strDate != "") && (strDateFormat == "MM/DD/YYYY"))
            {
                string[] strArr;
                strArr = strDate.Split('/');
                if (strArr[0].Length < 2)
                    strArr[0] = "0" + strArr[0];
                if (strArr[1].Length < 2)
                    strArr[1] = "0" + strArr[1];
                strConvertDate = strArr[1] + "/" + strArr[0] + "/" + strArr[2];

            }

            strReturnDate = strConvertDate;
            return strReturnDate;
        }

        public void mailSend(string mailBody, string mailSubject, string mailFrom, string mailTo, string mailCC)
        {
            MailMessage email = new MailMessage(System.Configuration.ConfigurationSettings.AppSettings.Get("OTPAdmin"), mailTo, mailSubject, mailBody);

            //if (mailTo.IndexOf(";") > -1)
            //{
            //    string[] strArr;
            //    strArr = mailTo.Split(';');
            //    for (int i = 0; i < strArr.Length; i++)
            //    {
            //        email.To.Add(strArr[i]);
            //    }
            //}
            //else
            //    email.To.Add(mailTo);


            if (mailCC != "")
            {
                if (mailCC.IndexOf(';') > -1)
                {
                    string[] strArr;
                    strArr = mailCC.Split(';');
                    for (int i = 0; i < strArr.Length; i++)
                    {
                        email.CC.Add(strArr[i]);
                    }
                }
                else
                    email.CC.Add(mailCC);
            }

            email.IsBodyHtml = true;

            SmtpClient client = new SmtpClient();
            client.Host = System.Configuration.ConfigurationSettings.AppSettings.Get("SMTPIP");

            client.Send(email);
        }
        public void SAFmailSend(string mailBody, string mailSubject, string mailFrom, string mailTo, string mailCC)
        {
            MailMessage email = new MailMessage(System.Configuration.ConfigurationSettings.AppSettings.Get("SAFAdmin"), mailTo, mailSubject, mailBody);

            if (mailCC != "")
            {
                if (mailCC.IndexOf(";") > -1)
                {
                    string[] strArr;
                    strArr = mailCC.Split(';');
                    for (int i = 0; i < strArr.Length - 1; i++)
                    {
                        email.CC.Add(strArr[i]);
                    }
                }
                else
                    email.CC.Add(mailCC);
            }

            email.IsBodyHtml = true;

            SmtpClient client = new SmtpClient();
            client.Host = System.Configuration.ConfigurationSettings.AppSettings.Get("SMTPIP");

            client.Send(email);
        }


        public string MailHeader()
        {
            StringBuilder strHeader = new StringBuilder();


            strHeader.Append("<HTML><head></head><BODY leftMargin=0 topMargin=0 MARGINHEIGHT=0 MARGINWIDTH=0>");
            strHeader.Append("<FORM name=mailfrm><TABLE cellSpacing=0 cellPadding=0 width=438 border=0 height=258><TBODY>");
            strHeader.Append("<TR><TD vAlign=top width=509 height=1 background=http://192.168.240.52/hronline/images/linebg.gif><p align=right><img border=0 src=http://192.168.240.52/hronline/images/infologo3.gif width=105 height=34></p></TD></TR>");
            strHeader.Append("<TR><TD vAlign=top width=509 height=21 bgcolor=#1852AD><font color=#00FFFF>");
            strHeader.Append("<A href='http://192.168.240.52/hronline'><img border=0 src=http://192.168.240.52/hronline/images/hr_logo5.gif width=133 height=23></a></font></TD></TR>");
            strHeader.Append("<tr><TD vAlign=top width=509 align=center height=21></TD></tr>");

            return strHeader.ToString();
        }

        public string MailFooter()
        {
            StringBuilder strFooter = new StringBuilder();

            strFooter.Append("</td></tr><tr><td width='100%'><table width=100% border=0><tr><td width='100%'><font face=Verdana color='#000000'>");
            strFooter.Append("<tr><td width='100%'><font face='Verdana' size='2'>&nbsp;</font></td></tr><tr><td width='100%'><p style='margin-left: 25'><font face='Verdana' size='2'><b>Navigation:</b></p></td></tr>");
            strFooter.Append("<TR><TD vAlign=top width=509 align=center height=21><table border='0' width='100%' cellspacing='0' cellpadding='0'><tr><td width='100%'><font face='Verdana' size='2'>&nbsp;</font></td></tr><tr><td width='45%'><p style='margin-left: 25'>");
            strFooter.Append("<font face='Verdana' size='2'>From Infocity:</font></td><td width='55%'><font face='Verdana' size='2'>");
            strFooter.Append("<a href='https://192.168.240.52/hronline'>https://192.168.240.52/hronline</a></font></td></tr><tr><td width='100%' colspan='2'>&nbsp;</td></tr>");
            strFooter.Append("<tr><td width='45%'><p style='margin-left: 25'><font face='Verdana' size='2'>From Other Locations:</font></td><td width='55%'><font face='Verdana' size='2'>");
            strFooter.Append("<a href='https://203.200.218.52/hronline'>https://203.200.218.52/hronline</a></font></td></tr></table></TD></TR>");
            strFooter.Append("<TR><TD vAlign=top width=509 align=center height=21><p align=right style='margin-right: 100' 100>&nbsp;</TD></TR>");
            strFooter.Append("<tr><TD vAlign=top width=561 align=center height=46><p align=right style='margin-right: 10'><b><font color=#5A29B5 face=Verdana size=2>Administrator, HR Online,<br>Infotech Enterprises Ltd.,</font></b></TD></tr>");
            strFooter.Append("</TBODY></TABLE></FORM></BODY></HTML>");



            return strFooter.ToString();
        }


        public string MailBody(string strMailReceiver, string strBodyText)
        {
            StringBuilder strBody = new StringBuilder();

            strBody.Append("<TR><TD vAlign=left width=509 height=21 align=left 10><p align=left style='margin-left: 10' 10><b><font color=#5828B0>");
            strBody.Append(strMailReceiver);
            strBody.Append(",<b></font></TD></TR>");
            strBody.Append("<TR><TD vAlign=top width=509 align=left height=21 20><font face=Verdana size=2>&nbsp;</font></TD></TR>");
            strBody.Append("<TR><TD vAlign=top width=509 align=left height=21 20><p style='margin-left: 25'><font face=Verdana size=2>&nbsp;");
            strBody.Append(strBodyText);
            strBody.Append("</font></p></TD></TR>");
            return strBody.ToString();
        }
        public string SplitString(string strValue, int intLen)
        {
            if ((strValue != "") && (strValue.Length > intLen))
            {
                Int32 intI = 0;
                Int32 intJ = 0;
                String strTempResult = "";
                String strResult;


                strResult = Convert.ToString(strValue.Length / intLen);

                if (strResult.IndexOf(".") > 0)
                    intI = Convert.ToInt32(strResult.Substring(0, strResult.IndexOf(".")));
                else
                    intI = Convert.ToInt32(strResult);


                for (intJ = 1; intJ < intI; intJ++)
                {
                    strTempResult = strTempResult + strValue.Substring(0, intLen) + "-<br>";
                    strValue = strValue.Substring(intLen, (strValue.Length) - (intLen));

                }

                return strTempResult + strValue;
            }
            else
                return strValue;

        }
        //Function to convert xslt to html to get mail body
        public string GetMailBody(string strXMLContent, string strPhysicalPath)
        {
            XmlDocument xmlDoc = new XmlDocument();
            xmlDoc.LoadXml(strXMLContent);            
            XslCompiledTransform xslTransform = new XslCompiledTransform();
            xslTransform.Load(strPhysicalPath);
            //string strPhysicalPath = Server.MapPath(strXSLFileName);                   
            StringBuilder sbContent = new StringBuilder();
            StringWriter swContent = new StringWriter(sbContent);
            xslTransform.Transform(xmlDoc, null, swContent);
            return sbContent.ToString();
        }

        public int EmpLevel;
    }

    public static class Constants
    {
        public static string EmpLeavel;
    }

}
