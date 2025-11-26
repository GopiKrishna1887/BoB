using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Leave_Attendance
{
    public partial class ErrMsg : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblMesg.Text = Request.QueryString["Err"];

            // Added on : 12/05/2009.
            // Added By : Abhishek Kashyap
            // Approved By : Srinivas Rao Jampani
            // Purpose: There are associates whose balance is not available for the current quarter,
            //          for this case error will be shown to the user excluding the general message.

            if (Request.QueryString["LTA"] == "YES")
            {
                lblGenMsg.Visible = false;
            }
            else
            {
                lblGenMsg.Visible = true;
            }
        }
    }
}
