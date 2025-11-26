using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data;
using System.Data.SqlClient;

namespace DataAcess_Layer
{
    public class DALIndentVisitingCardsNewIndent
    {
        DataSet ds;
        public DataSet GetEmpMaster(int userid, string reqIndent, string vcid, string indentXML)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SP_Indent_VisitingCards", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;


                    da.SelectCommand.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    da.SelectCommand.Parameters["@userid"].Value = userid;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@requestIndent"].Value = reqIndent;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    da.SelectCommand.Parameters["@vcid"].Value = string.Empty;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@indentXML", SqlDbType.Text));
                    da.SelectCommand.Parameters["@indentXML"].Value = indentXML;

                    ds = new DataSet();
                    da.Fill(ds);
                    return ds;
                }
            }
        }

        public string UpdateLocationDetails(int userid, string reqIndent, string vcid, string indentXML)
        {
            string result = string.Empty;
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlCommand cmd = new SqlCommand("SP_Indent_VisitingCards", conn))
                {
                    conn.Open();
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandTimeout = 0;


                    cmd.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    cmd.Parameters["@userid"].Value = userid;
                    cmd.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    cmd.Parameters["@requestIndent"].Value = reqIndent;
                    cmd.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    cmd.Parameters["@vcid"].Value = string.Empty;
                    cmd.Parameters.Add(new SqlParameter("@indentXML", SqlDbType.Text));
                    cmd.Parameters["@indentXML"].Value = indentXML;

                    result = Convert.ToString(cmd.ExecuteScalar());
                    return result;
                }
            }
        }


        public DataSet GetLocationDetails(int userid, string reqIndent, string vcid, string indentXML)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SP_Indent_VisitingCards", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    da.SelectCommand.Parameters["@userid"].Value = userid;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@requestIndent"].Value = reqIndent;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    da.SelectCommand.Parameters["@vcid"].Value = string.Empty;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@indentXML", SqlDbType.Text));
                    da.SelectCommand.Parameters["@indentXML"].Value = indentXML;

                    ds = new DataSet();
                    da.Fill(ds);
                    return ds;
                }
            }
        }


        public string UpdateEmpDetails(int userid, string reqIndent, string vcid, string indentXML) //string offTelNo, string phnDirect, string phnExtn, string phone, string faxNo, string mobile, string disMobile)
        {
            string result = string.Empty;
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlCommand cmd = new SqlCommand("SP_Indent_VisitingCards", conn))
                {
                    conn.Open();
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandTimeout = 0;

                    cmd.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    cmd.Parameters["@userid"].Value = userid;
                    cmd.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    cmd.Parameters["@requestIndent"].Value = reqIndent;
                    cmd.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    cmd.Parameters["@vcid"].Value = string.Empty;
                    cmd.Parameters.Add(new SqlParameter("@indentXML", SqlDbType.Text));
                    cmd.Parameters["@indentXML"].Value = indentXML;

                    result = Convert.ToString(cmd.ExecuteScalar());
                    return result;
                }
            }
        }


        public string insertVisitCardDetails(int userid, string reqIndent, string vcid, string indentXML)// string remarks, string quantity, string address)
        {
            string result = string.Empty;
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlCommand cmd = new SqlCommand("SP_Indent_VisitingCards", conn))
                {
                    conn.Open();
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandTimeout = 0;

                    cmd.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    cmd.Parameters["@userid"].Value = userid;
                    cmd.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    cmd.Parameters["@requestIndent"].Value = reqIndent;
                    cmd.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    cmd.Parameters["@vcid"].Value = vcid;
                    cmd.Parameters.Add(new SqlParameter("@indentXML", SqlDbType.Text));
                    cmd.Parameters["@indentXML"].Value = indentXML;

                    result = Convert.ToString(cmd.ExecuteScalar());
                    return result;
                }
            }
        }


        public DataSet GetVistCardforVCID(int userid, string reqIndent, string vcid, string indentXML)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SP_Indent_VisitingCards", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    da.SelectCommand.Parameters["@userid"].Value = userid;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@requestIndent"].Value = reqIndent;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    da.SelectCommand.Parameters["@vcid"].Value = vcid;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@indentXML", SqlDbType.Text));
                    da.SelectCommand.Parameters["@indentXML"].Value = indentXML;

                    ds = new DataSet();
                    da.Fill(ds);
                    return ds;
                }
            }
        }


        public string updateVisitingCardDtls(int userid, string reqIndent, string vcid, string indentXML)
        {
            string result = string.Empty;
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlCommand cmd = new SqlCommand("SP_Indent_VisitingCards", conn))
                {
                    conn.Open();
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandTimeout = 0;

                    cmd.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    cmd.Parameters["@userid"].Value = userid;
                    cmd.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    cmd.Parameters["@requestIndent"].Value = reqIndent;
                    cmd.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    cmd.Parameters["@vcid"].Value = vcid;
                    cmd.Parameters.Add(new SqlParameter("@indentXML", SqlDbType.Text));
                    cmd.Parameters["@indentXML"].Value = indentXML;

                    result = Convert.ToString(cmd.ExecuteScalar());
                    return result;
                }
            }
        }



        public DataSet GetOfcAddDetails(int userid, string reqIndent, string vcid, string indentXML)
        {
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlDataAdapter da = new SqlDataAdapter("SP_Indent_VisitingCards", conn))
                {
                    conn.Open();
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.CommandTimeout = 0;

                    da.SelectCommand.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    da.SelectCommand.Parameters["@userid"].Value = userid;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    da.SelectCommand.Parameters["@requestIndent"].Value = reqIndent;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    da.SelectCommand.Parameters["@vcid"].Value = string.Empty;
                    da.SelectCommand.Parameters.Add(new SqlParameter("@indentXML", SqlDbType.Text));
                    da.SelectCommand.Parameters["@indentXML"].Value = indentXML;

                    ds = new DataSet();
                    da.Fill(ds);
                    return ds;
                }
            }
        }


        public string UpdateCancelStatus(int userid, string reqIndent, string vcid, string indentXML)
        {
            string result = string.Empty;
            using (SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStrForm16")))
            {
                using (SqlCommand cmd = new SqlCommand("SP_Indent_VisitingCards", conn))
                {
                    conn.Open();
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandTimeout = 0;

                    cmd.Parameters.Add(new SqlParameter("@userid", SqlDbType.Int, 10));
                    cmd.Parameters["@userid"].Value = userid;
                    cmd.Parameters.Add(new SqlParameter("@requestIndent", SqlDbType.VarChar, 50));
                    cmd.Parameters["@requestIndent"].Value = reqIndent;
                    cmd.Parameters.Add(new SqlParameter("@vcid", SqlDbType.VarChar, 10));
                    cmd.Parameters["@vcid"].Value = vcid;
                    cmd.Parameters.Add(new SqlParameter("@indentXML", SqlDbType.Text));
                    cmd.Parameters["@indentXML"].Value = indentXML;

                    result = Convert.ToString(cmd.ExecuteScalar());
                    return result;
                }
            }
        }
    }
}
