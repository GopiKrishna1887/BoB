using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using Common_methods;

public partial class UserControls_Header : System.Web.UI.UserControl
{
    public static string strMonthName;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (System.DateTime.Now.Date.Month == 1)
        {
            strMonthName = "January";
        }
         if(System.DateTime.Now.Date.Month == 2)   
         {
            strMonthName = "February";
         }
         if (System.DateTime.Now.Date.Month == 3)
         {
             strMonthName = "March";
         }

         if (System.DateTime.Now.Date.Month == 4)
         {
             strMonthName = "April";
         }

         if (System.DateTime.Now.Date.Month == 5)
         {
             strMonthName = "May";
         }

         if (System.DateTime.Now.Date.Month == 6)
         {
             strMonthName = "June";
         }

         if (System.DateTime.Now.Date.Month == 7)
         {
             strMonthName = "July";
         }

         if (System.DateTime.Now.Date.Month == 8)
         {
             strMonthName = "August";
         }

         if (System.DateTime.Now.Date.Month == 9)
         {
             strMonthName = "September";
         }

         if (System.DateTime.Now.Date.Month == 10)
         {
             strMonthName = "October";
         }

         if (System.DateTime.Now.Date.Month == 11)
         {
             strMonthName = "November";
         }

         if (System.DateTime.Now.Date.Month == 12)
         {
             strMonthName = "December";
         }  
    }
}
