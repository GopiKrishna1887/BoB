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

using System.IO;
using System.Text;
using SSO.Common;
using SSO.BusinessFacade;
using System.Collections.Generic;
using System.Data.SqlClient;
public partial class SSO_WebBridgeUPrivaspx : System.Web.UI.Page
{
    public DataSet dsWBUsers;
    public IndexBF objBF;
    string strattachment = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        //if (Session["UID"] == null)
        //{
        //    Response.Redirect(Common.SSO_SESSIONEXPIRE);
        //}
        //if (Session["UNAME"] == null)
        //{
        //    Response.Redirect(Common.SSO_SESSIONEXPIRE);
        //}
        BindGrid();
            
    }

    public void BindGrid()
    {   
        dsWBUsers = new DataSet();
        objBF = new IndexBF();
        dsWBUsers = objBF.GetWebBUserprvBF();
        if (dsWBUsers.Tables["WBUSERPRV"].Rows.Count == 0)
        {
            dsWBUsers.Tables["WBUSERPRV"].Rows.Add(dsWBUsers.Tables["WBUSERPRV"].NewRow());
            gvWebBridegeUP.DataSource = dsWBUsers.Tables["WBUSERPRV"];
            gvWebBridegeUP.DataBind();
            gvWebBridegeUP.Rows[0].Visible = false;
            dsWBUsers.Tables["WBUSERPRV"].Rows.Clear();
        }
        else
        {
            gvWebBridegeUP.DataSource = dsWBUsers.Tables["WBUSERPRV"];
            gvWebBridegeUP.DataBind();
        }
    }

    public void btnExporttoExcel_Click(object sender, EventArgs e)
    {
        PrepareGridViewForExport(gvWebBridegeUP);
        ExportGridView();       

    }

    private void PrepareGridViewForExport(Control gv)	//If Controls like LinkButton used in Datagrid then use this function
    {
        HyperLink hl = new HyperLink();
        LinkButton lb = new LinkButton();
        Literal l = new Literal();
        string name = String.Empty;
        for (int i = 0; i < gv.Controls.Count; i++)
        {
            if (gv.Controls[i].GetType() == typeof(HyperLink))
            {
                l.Text = (gv.Controls[i] as HyperLink).Text;
                gv.Controls.Remove(gv.Controls[i]);
                //gv.Controls.AddAt(i, l);
            }
            if (gv.Controls[i].GetType() == typeof(LinkButton))
            {
                l.Text = (gv.Controls[i] as LinkButton).Text;
                gv.Controls.Remove(gv.Controls[i]);
                //gv.Controls.AddAt(i, l);
            }

            else if (gv.Controls[i].GetType() == typeof(CheckBox))
            {
                l.Text = (gv.Controls[i] as CheckBox).Checked ? "True" : "False";
                gv.Controls.Remove(gv.Controls[i]);
                gv.Controls.AddAt(i, l);
            }

            else if (gv.Controls[i].GetType() == typeof(DataGridColumn))
            {
                l.Text = (gv.Controls[i] as TableCell).Text.Trim();
                //gv.Controls.Remove(gv.Controls[i]);
                //gv.Controls.AddAt(i, l);
            }

            if (gv.Controls[i].HasControls())
            {
                PrepareGridViewForExport(gv.Controls[i]);

            }

        }
    }

    private void ExportGridView()	//function to Export data to excel from datagrid
    {
        
        gvWebBridegeUP.BorderWidth = 1;
        gvWebBridegeUP.BackColor = System.Drawing.Color.White;
        strattachment = "attachment; filename=WebBridge_User_Prv.xls";
        Response.ClearContent();
        Response.AddHeader("content-disposition", strattachment);
        Response.ContentType = "application/ms-excel";
        Response.Charset = "";
        this.EnableViewState = false;
        //Response.Charset = ""
        //Me.EnableViewState = False
        StringWriter sw = new StringWriter();
        HtmlTextWriter htw = new HtmlTextWriter(sw);
        gvWebBridegeUP.RenderControl(htw);
        Response.Write(sw.ToString().Replace("&nbsp;\r", "\r"));
        //Response.Write(sw.ToString());
        Response.End();

    }
    public override void VerifyRenderingInServerForm(Control control)
    {
        // Confirms that an HtmlForm control is rendered for the specified ASP.NET server control at run time.
    }

}
