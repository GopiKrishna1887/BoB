using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Leave_Attendance
{
    public partial class Login_Bob : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {

            if (txtCodes.Text == "cyient@19")

                Response.Redirect("mBA.aspx?empno=" + (txtEmployee.Text.ToString()));

            else
                Response.Redirect("Login_Bob.aspx");
        }
    }


}