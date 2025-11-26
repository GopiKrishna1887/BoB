using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Common_methods;
using Business_Layer;

using System.Security.Principal;


namespace Leave_Attendance
{
    public partial class Login_Bob : System.Web.UI.Page
    {
        UserDetails_WebBridge udWeb = new UserDetails_WebBridge();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string strOuts = "";


            //if (txtCodes.Text == "cyient@19")
            if (txtCodes.Text != "")
            {
                strOuts=udWeb.checkuserCompAdmin(txtEmployee.Text.ToString(), txtCodes.Text.Trim());

                if (strOuts=="Y")

                    Response.Redirect("mBA.aspx?empno=" + (txtEmployee.Text.ToString()));
                else
                    Response.Redirect("Login_Bob.aspx");

            }

            else
                Response.Redirect("Login_Bob.aspx");
        }
    }


}