using System;
using System.Collections.Generic;
using System.Text;
using System.Data.SqlClient;
using System.Data;

namespace DataAcess_Layer
{
    public class ApplicationDA
    {
        SqlConnection connApplication;
        SqlDataAdapter daApplication;
        SqlCommand cmdApplication;

        public ApplicationDA()
        {
            daApplication = new SqlDataAdapter();
            connApplication = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStr"));
        }

        public DataSet dataRetrieveDA(string strXML, string strKey1, string strKey2, string strKey3, string strKey4, string strKey5, string strKey6, string strKey7, string strKey8, string strKey9, string strKey10, string strKeyCode)
        {
            DataSet dsTemp = new DataSet();
            if (strKeyCode.Equals("CAT-TECH"))
            {
                daApplication.TableMappings.Add("Table", "CATEGORY");
                daApplication.TableMappings.Add("Table1", "TECHNOLOGY");
                daApplication.TableMappings.Add("Table2", "APPTABLE");
            }
            else if (strKeyCode == "ASSNAMELIST")
            {
                daApplication.TableMappings.Add("Table", "ASSNAMES");
            }
            else if (strKeyCode == "APPLIST")
            {
                daApplication.TableMappings.Add("Table", "APPLIST");
            }
            else if (strKeyCode == "Add" | strKeyCode == "Edit" | strKeyCode == "Delete")
            {
                daApplication.TableMappings.Add("Table", "APPMESG");
            }
            else if (strKeyCode == "APPDTLS")
            {
                daApplication.TableMappings.Add("Table", "APPDTLS");
            }


            cmdApplication = new SqlCommand("SSO_Sp_Applications", connApplication);

            cmdApplication.Parameters.Add("@TEMPDATA", SqlDbType.Text);
            cmdApplication.Parameters.Add("@KEY1", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY2", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY3", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY4", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY5", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY6", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY7", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY8", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY9", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY10", SqlDbType.VarChar, 500);
            cmdApplication.Parameters.Add("@KEY_CODE", SqlDbType.VarChar, 20);

            cmdApplication.Parameters["@TEMPDATA"].Value = strXML;
            cmdApplication.Parameters["@KEY1"].Value = strKey1;
            cmdApplication.Parameters["@KEY2"].Value = strKey2;
            cmdApplication.Parameters["@KEY3"].Value = strKey3;
            cmdApplication.Parameters["@KEY4"].Value = strKey4;
            cmdApplication.Parameters["@KEY5"].Value = strKey5;
            cmdApplication.Parameters["@KEY6"].Value = strKey6;
            cmdApplication.Parameters["@KEY7"].Value = strKey7;
            cmdApplication.Parameters["@KEY8"].Value = strKey8;
            cmdApplication.Parameters["@KEY9"].Value = strKey9;
            cmdApplication.Parameters["@KEY10"].Value = strKey10;
            cmdApplication.Parameters["@KEY_CODE"].Value = strKeyCode;


            cmdApplication.CommandType = CommandType.StoredProcedure;
            daApplication.SelectCommand = cmdApplication;

            daApplication.Fill(dsTemp);
            daApplication.TableMappings.Clear();
            cmdApplication.Connection.Close();
            return dsTemp;

        }

       
        public int InsertPrivDA(string strXML, string Userid, string Adminid, string Appcount)
        {

            cmdApplication = new SqlCommand("SSO_sp_LoginPrivilages", connApplication);
            cmdApplication.CommandType = CommandType.StoredProcedure;

            cmdApplication.Parameters.Add(new SqlParameter("@INFOXML", SqlDbType.VarChar));
            cmdApplication.Parameters["@INFOXML"].Value = strXML;

            cmdApplication.Parameters.Add(new SqlParameter("@USERID", SqlDbType.VarChar));
            cmdApplication.Parameters["@USERID"].Value = Userid;

            cmdApplication.Parameters.Add(new SqlParameter("@ADMINID", SqlDbType.VarChar));
            cmdApplication.Parameters["@ADMINID"].Value = Adminid;

            cmdApplication.Parameters.Add(new SqlParameter("@APPCOUNT", SqlDbType.VarChar));
            cmdApplication.Parameters["@APPCOUNT"].Value = Appcount;

            cmdApplication.Connection.Open();
            int result = cmdApplication.ExecuteNonQuery();
            cmdApplication.Connection.Close();

            return result;
            
        }

        public DataSet GetPrivDA(string strXML, string strKey1, string strKey2, string strKey3, string strKey4, string strKey5, string strKey6, string strKey7, string strKey8, string strKey9, string strKey10, string strKeyCode)
        {
            DataSet dsTemp = new DataSet();
            cmdApplication = new SqlCommand("SSO_Sp_Login_Test_test2", connApplication);
            cmdApplication.CommandType = CommandType.StoredProcedure;
            

            cmdApplication.Parameters.Add("@TEMPDATA", SqlDbType.Text);
            cmdApplication.Parameters.Add("@KEY1", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY2", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY3", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY4", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY5", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY6", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY7", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY8", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY9", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY10", SqlDbType.VarChar, 500);
            cmdApplication.Parameters.Add("@KEY_CODE", SqlDbType.VarChar, 20);

            cmdApplication.Parameters["@TEMPDATA"].Value = strXML;
            cmdApplication.Parameters["@KEY1"].Value = strKey1;
            cmdApplication.Parameters["@KEY2"].Value = strKey2;
            cmdApplication.Parameters["@KEY3"].Value = strKey3;
            cmdApplication.Parameters["@KEY4"].Value = strKey4;
            cmdApplication.Parameters["@KEY5"].Value = strKey5;
            cmdApplication.Parameters["@KEY6"].Value = strKey6;
            cmdApplication.Parameters["@KEY7"].Value = strKey7;
            cmdApplication.Parameters["@KEY8"].Value = strKey8;
            cmdApplication.Parameters["@KEY9"].Value = strKey9;
            cmdApplication.Parameters["@KEY10"].Value = strKey10;
            cmdApplication.Parameters["@KEY_CODE"].Value = strKeyCode;

            daApplication.TableMappings.Clear();
            daApplication.TableMappings.Add("Table", "EMPNAME");
            //daApplication.TableMappings.Add("Table1", "ACTIVE");
            daApplication.TableMappings.Add("Table1", "SERVICES");
            daApplication.TableMappings.Add("Table2", "SUBSERVICES");            
            daApplication.TableMappings.Add("Table3", "ELIGIBLESUBSERV");
            daApplication.TableMappings.Add("Table4", "ELIGIBLESERV");
            
            //daApplication.TableMappings.Add("Table3", "EmpDetails");
            

            daApplication.SelectCommand = cmdApplication;
            daApplication.Fill(dsTemp);
            
            cmdApplication.Connection.Close();
            return dsTemp;

        }

        

        public DataSet associatesDA(string strXML, string strKey1, string strKey2, string strKey3, string strKey4, string strKey5, string strKey6, string strKey7, string strKey8, string strKey9, string strKey10, string strKeyCode)
        {
            DataSet dsTemp = new DataSet();

            if (strKeyCode.Equals("ONLOAD"))
            {
                // 
                daApplication.TableMappings.Add("Table", "GLBASSMSTR");
                daApplication.TableMappings.Add("Table1", "ASSSYSDTLS");
                daApplication.TableMappings.Add("Table2", "COMPANYMSTR");
                daApplication.TableMappings.Add("Table3", "TERRITORYMSTR");
                daApplication.TableMappings.Add("Table4", "LOCATIONMAST");
                daApplication.TableMappings.Add("Table5", "OTBSGROUPS");
                daApplication.TableMappings.Add("Table6", "EPROCGROUPS");
                daApplication.TableMappings.Add("Table7", "SOPGROUPS");
                daApplication.TableMappings.Add("Table8", "QMFGGROUPS");
                daApplication.TableMappings.Add("Table9", "SFSGROUPS");
                daApplication.TableMappings.Add("Table10", "BOMBGROUPS");
                daApplication.TableMappings.Add("Table11", "VERTICALS");
                daApplication.TableMappings.Add("Table12", "DEPTS");
                daApplication.TableMappings.Add("Table13", "HELPDESKUNITS");
                daApplication.TableMappings.Add("Table14", "BBGROUP");
                daApplication.TableMappings.Add("Table15", "BBDIVISION");

                daApplication.TableMappings.Add("Table16", "BBSITE");
            }
            else if (strKeyCode == "EMPDTLS" | strKeyCode == "ONEEMPDTLS")
            {
                daApplication.TableMappings.Add("Table", "EMPHDR");
                daApplication.TableMappings.Add("Table1", "EMPDTL");
            }
            else if (strKeyCode == "EMPLIST")
            {
                daApplication.TableMappings.Add("Table", "ASSLIST");
            }
            else if (strKeyCode == "EMPADDUPDATE")
            {
                daApplication.TableMappings.Add("Table", "ASSMESG");
            }
            // 

            cmdApplication = new SqlCommand("SSO_Sp_Associates", connApplication);

            cmdApplication.Parameters.Add("@TEMPDATA", SqlDbType.Text);
            cmdApplication.Parameters.Add("@KEY1", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY2", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY3", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY4", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY5", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY6", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY7", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY8", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY9", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY10", SqlDbType.VarChar, 500);
            cmdApplication.Parameters.Add("@KEY_CODE", SqlDbType.VarChar, 20);

            cmdApplication.Parameters["@TEMPDATA"].Value = strXML;
            cmdApplication.Parameters["@KEY1"].Value = strKey1;
            cmdApplication.Parameters["@KEY2"].Value = strKey2;
            cmdApplication.Parameters["@KEY3"].Value = strKey3;
            cmdApplication.Parameters["@KEY4"].Value = strKey4;
            cmdApplication.Parameters["@KEY5"].Value = strKey5;
            cmdApplication.Parameters["@KEY6"].Value = strKey6;
            cmdApplication.Parameters["@KEY7"].Value = strKey7;
            cmdApplication.Parameters["@KEY8"].Value = strKey8;
            cmdApplication.Parameters["@KEY9"].Value = strKey9;
            cmdApplication.Parameters["@KEY10"].Value = strKey10;
            cmdApplication.Parameters["@KEY_CODE"].Value = strKeyCode;


            cmdApplication.CommandType = CommandType.StoredProcedure;
            daApplication.SelectCommand = cmdApplication;
            cmdApplication.CommandTimeout = 300;


            daApplication.Fill(dsTemp);
            daApplication.TableMappings.Clear();
            cmdApplication.Connection.Close();
            return dsTemp;
        }

        //public string appTagDA(string strUser, string strApp)
        //{
        //    cmdApplication = new SqlCommand("SSO_Sp_App_Tag", connApplication);
        //    cmdApplication.CommandType = CommandType.StoredProcedure;

        //    cmdApplication.Parameters.Add("@USERID", SqlDbType.VarChar, 20);
        //    cmdApplication.Parameters.Add("@APP_CODE", SqlDbType.VarChar, 20);

        //    cmdApplication.Parameters["@USERID"].Value = strUser;
        //    cmdApplication.Parameters["@APP_CODE"].Value = strApp;

        //    SqlParameter ErrInfo = new SqlParameter();
        //    ErrInfo.SqlDbType = SqlDbType.VarChar;
        //    ErrInfo.Size = 100;
        //    ErrInfo.Direction = ParameterDirection.Output;
        //    ErrInfo.ParameterName = "@ErrInfo";
        //    cmdApplication.Parameters.Add(ErrInfo);

        //    cmdApplication.Connection.Open();
        //    cmdApplication.ExecuteNonQuery();
        //    cmdApplication.Connection.Close();
        //    return cmdApplication.Parameters["@ErrInfo"].Value.ToString();

        //}

        public DataSet GetassociatesDA(string strXML, string strKey1, string strKey2, string strKey3, string strKey4, string strKey5, string strKey6, string strKey7, string strKey8, string strKey9, string strKey10, string strKeyCode)
        {
            DataSet dsTemp = new DataSet();

            if (strKeyCode.Equals("ONLOAD"))
            {

                daApplication.TableMappings.Add("Table", "GLBASSMSTR");
                daApplication.TableMappings.Add("Table1", "ASSSYSDTLS");
                daApplication.TableMappings.Add("Table2", "COMPANYMSTR");
                daApplication.TableMappings.Add("Table3", "TERRITORYMSTR");
                daApplication.TableMappings.Add("Table4", "LOCATIONMAST");
                daApplication.TableMappings.Add("Table5", "OTBSGROUPS");
                daApplication.TableMappings.Add("Table6", "EPROCGROUPS");
                daApplication.TableMappings.Add("Table7", "SOPGROUPS");
                daApplication.TableMappings.Add("Table8", "QMFGGROUPS");
                daApplication.TableMappings.Add("Table9", "SFSGROUPS");
                daApplication.TableMappings.Add("Table10", "BOMBGROUPS");
                daApplication.TableMappings.Add("Table11", "VERTICALS");
                daApplication.TableMappings.Add("Table12", "DEPTS");
                daApplication.TableMappings.Add("Table13", "HELPDESKUNITS");
                daApplication.TableMappings.Add("Table14", "BBGROUP");
                daApplication.TableMappings.Add("Table15", "BBDIVISION");

                daApplication.TableMappings.Add("Table16", "BBSITE");
            }
            else if (strKeyCode == "EMPDTLS" | strKeyCode == "ONEEMPDTLS")
            {
                daApplication.TableMappings.Add("Table", "EMPHDR");
                daApplication.TableMappings.Add("Table1", "EMPDTL");
            }
            else if (strKeyCode == "EMPLIST")
            {
                daApplication.TableMappings.Add("Table", "ASSLIST");
            }
            else if (strKeyCode == "EMPADDUPDATE")
            {
                daApplication.TableMappings.Add("Table", "ASSMESG");
            }


            cmdApplication = new SqlCommand("SSO_Sp_GetAssociatesList", connApplication);

            cmdApplication.Parameters.Add("@TEMPDATA", SqlDbType.Text);
            cmdApplication.Parameters.Add("@KEY1", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY2", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY3", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY4", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY5", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY6", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY7", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY8", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY9", SqlDbType.VarChar, 20);
            cmdApplication.Parameters.Add("@KEY10", SqlDbType.VarChar, 500);
            cmdApplication.Parameters.Add("@KEY_CODE", SqlDbType.VarChar, 20);

            cmdApplication.Parameters["@TEMPDATA"].Value = strXML;
            cmdApplication.Parameters["@KEY1"].Value = strKey1;
            cmdApplication.Parameters["@KEY2"].Value = strKey2;
            cmdApplication.Parameters["@KEY3"].Value = strKey3;
            cmdApplication.Parameters["@KEY4"].Value = strKey4;
            cmdApplication.Parameters["@KEY5"].Value = strKey5;
            cmdApplication.Parameters["@KEY6"].Value = strKey6;
            cmdApplication.Parameters["@KEY7"].Value = strKey7;
            cmdApplication.Parameters["@KEY8"].Value = strKey8;
            cmdApplication.Parameters["@KEY9"].Value = strKey9;
            cmdApplication.Parameters["@KEY10"].Value = strKey10;
            cmdApplication.Parameters["@KEY_CODE"].Value = strKeyCode;


            cmdApplication.CommandType = CommandType.StoredProcedure;
            daApplication.SelectCommand = cmdApplication;


            daApplication.Fill(dsTemp);
            daApplication.TableMappings.Clear();

            return dsTemp;
        }

        public DataSet LoadAssociateDropDownDA(string KeyCode, string DDLName,string Key1,string Key2,string Key3)
        {
            DataSet dsTemp = new DataSet();
            if (DDLName.Equals("STATIC"))
            {
                // 
                daApplication.TableMappings.Add("Table", "GLBASSMSTR");
                daApplication.TableMappings.Add("Table1", "ASSSYSDTLS");
                daApplication.TableMappings.Add("Table2", "COMPANYMSTR");
                daApplication.TableMappings.Add("Table3", "TERRITORYMSTR");
                daApplication.TableMappings.Add("Table4", "LOCATIONMAST");
                daApplication.TableMappings.Add("Table5", "VERTICALS");
                daApplication.TableMappings.Add("Table6", "DEPTS");
            }
            else if (KeyCode == "EMPDTLS" || KeyCode == "ONEEMPDTLS")
            {
                daApplication.TableMappings.Add("Table", "EMPHDR");
            }
            cmdApplication = new SqlCommand("SSO_Sp_LoadAssociateDropDown", connApplication);
            cmdApplication.Parameters.Add("@KEY_CODE", SqlDbType.VarChar, 10);
            cmdApplication.Parameters.Add("@DDNAME", SqlDbType.VarChar, 10);
            cmdApplication.Parameters.Add("@KEY1", SqlDbType.VarChar, 10);
            cmdApplication.Parameters.Add("@KEY2", SqlDbType.VarChar, 10);
            cmdApplication.Parameters.Add("@KEY3", SqlDbType.VarChar, 10);

            cmdApplication.Parameters["@KEY_CODE"].Value = KeyCode;
            cmdApplication.Parameters["@DDNAME"].Value = DDLName;
            cmdApplication.Parameters["@KEY1"].Value = Key1;
            cmdApplication.Parameters["@KEY2"].Value = Key2;
            cmdApplication.Parameters["@KEY3"].Value = Key3;

            cmdApplication.CommandType = CommandType.StoredProcedure;
            daApplication.SelectCommand = cmdApplication;

            daApplication.Fill(dsTemp);
            daApplication.TableMappings.Clear();

            return dsTemp;


        }
    }
}
