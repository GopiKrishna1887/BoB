using System.Data.SqlClient;
using System.Data; 
//using Microsoft.ApplicationBlocks.ExceptionManagement;
using System;
namespace DataAcess_Layer
{
    public class IndexDA
    {
        public SqlConnection connIndex;
        public SqlDataAdapter daIndex;
        public SqlCommand cmdIndex;

        public IndexDA()
        {
            daIndex = new SqlDataAdapter();
            connIndex = new SqlConnection(System.Configuration.ConfigurationSettings.AppSettings.Get("ConStr"));
        }


        public DataSet PasswordChk(string strUserId, string strFlg, string strXML, string strVert, string strDept, string strLoc)
        {
            DataSet dsTemp = new DataSet();
            string ErrorMessage = string.Empty;

            cmdIndex = new SqlCommand("SSO_Sp_PasswordAttempt_Test", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;

            cmdIndex.Parameters.Add("@UserId", SqlDbType.VarChar, 40);
            cmdIndex.Parameters["@UserId"].Value = strUserId;

            cmdIndex.Parameters.Add("@FLG", SqlDbType.VarChar, 20);
            cmdIndex.Parameters["@FLG"].Value = strFlg;

            cmdIndex.Parameters.Add("@Data", SqlDbType.Text);
            cmdIndex.Parameters["@Data"].Value = strXML;

            cmdIndex.Parameters.Add("@Vert", SqlDbType.VarChar, 20);
            cmdIndex.Parameters["@Vert"].Value = strVert;

            cmdIndex.Parameters.Add("@Dept", SqlDbType.VarChar, 20);
            cmdIndex.Parameters["@Dept"].Value = strDept;

            cmdIndex.Parameters.Add("@Loc", SqlDbType.VarChar, 20);
            cmdIndex.Parameters["@Loc"].Value = strLoc;

            daIndex.Fill(dsTemp);
            cmdIndex.Connection.Close();  

           return dsTemp;
        }

        public DataTable GetQuickLinksDA(string LoginType, string UserID)
        {
            string ErrorMessage = string.Empty;
            DataTable dtQuickLinks = new DataTable();
            cmdIndex = new SqlCommand("SSO_Sp_GetQuickLinks", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;

            cmdIndex.Parameters.Add("@LOGIN_TYPE", SqlDbType.VarChar);
            cmdIndex.Parameters["@LOGIN_TYPE"].Value = LoginType;

            cmdIndex.Parameters.Add("@USER_ID", SqlDbType.VarChar);
            cmdIndex.Parameters["@USER_ID"].Value = UserID;

            daIndex.Fill(dtQuickLinks);
                
            cmdIndex.Connection.Close();
            return dtQuickLinks;

        }

        public string CheckEmployeeAnswerStatusDA(string userId, string Mode)
        {
            string ErrorMessage = string.Empty;
           
            cmdIndex = new SqlCommand("SSO_Sp_CheckEmployeeAnswerStatus", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;

            cmdIndex.Parameters.Add("@EMPNO", SqlDbType.VarChar);
            cmdIndex.Parameters["@EMPNO"].Value = userId;
            cmdIndex.Parameters.Add("@MODE", SqlDbType.VarChar);
            cmdIndex.Parameters["@MODE"].Value = Mode;
            cmdIndex.Parameters.Add(new SqlParameter("@ERRINFO", SqlDbType.Char, 10));
            cmdIndex.Parameters["@ERRINFO"].Direction = ParameterDirection.Output;

            
            connIndex.Open();
            cmdIndex.ExecuteNonQuery();
            connIndex.Close();
            
            cmdIndex.Connection.Close();  
            return cmdIndex.Parameters["@ERRINFO"].Value.ToString();
        }

        public DataSet LoginCheckDA(string strXML, string strKey1, string strKey2, string strKey3, string strKey4, string strKey5, string strKey6, string strKey7, string strKey8, string strKey9,string strKey10, string strKeyCode)
        {
            DataSet dsTemp = new DataSet();
            string ErrorMessage = string.Empty;

            if (strKeyCode == "LOGIN" || strKeyCode == "CPWD")
            {
                daIndex.TableMappings.Add("Table", "LOCATION");
                daIndex.TableMappings.Add("Table1", "USERSTATUS");
                daIndex.TableMappings.Add("Table2", "USERHDR");
            }
            else if (strKeyCode == "USRACCESSDTLS")
            {
                daIndex.TableMappings.Add("Table", "APPDTL");
                daIndex.TableMappings.Add("Table1", "USERDTL");
            }
            else if (strKeyCode == "UPDATEPWD")
            {
                daIndex.TableMappings.Add("Table", "CPWDSTATUS");
            }
            else if (strKeyCode == "FPWD")
            {
                daIndex.TableMappings.Add("Table", "PWDDTLS");
            }

            cmdIndex = new SqlCommand("SSO_Sp_Login_Test", connIndex);

            cmdIndex.Parameters.Add("@TEMPDATA", SqlDbType.Text);
            cmdIndex.Parameters.Add("@KEY1", SqlDbType.VarChar, 100);
            cmdIndex.Parameters.Add("@KEY2", SqlDbType.VarChar, 100);
            cmdIndex.Parameters.Add("@KEY3", SqlDbType.VarChar, 100);
            cmdIndex.Parameters.Add("@KEY4", SqlDbType.VarChar, 20);
            cmdIndex.Parameters.Add("@KEY5", SqlDbType.VarChar, 20);
            cmdIndex.Parameters.Add("@KEY6", SqlDbType.VarChar, 20);
            cmdIndex.Parameters.Add("@KEY7", SqlDbType.VarChar, 20);
            cmdIndex.Parameters.Add("@KEY8", SqlDbType.VarChar, 20);
            cmdIndex.Parameters.Add("@KEY9", SqlDbType.VarChar, 20);
            cmdIndex.Parameters.Add("@KEY10", SqlDbType.VarChar, 500);
            cmdIndex.Parameters.Add("@KEY_CODE", SqlDbType.VarChar, 20);

            cmdIndex.Parameters["@TEMPDATA"].Value = strXML;
            cmdIndex.Parameters["@KEY1"].Value = strKey1;
            cmdIndex.Parameters["@KEY2"].Value = strKey2;
            cmdIndex.Parameters["@KEY3"].Value = strKey3;
            cmdIndex.Parameters["@KEY4"].Value = strKey4;
            cmdIndex.Parameters["@KEY5"].Value = strKey5;
            cmdIndex.Parameters["@KEY6"].Value = strKey6;
            cmdIndex.Parameters["@KEY7"].Value = strKey7;
            cmdIndex.Parameters["@KEY8"].Value = strKey8;
            cmdIndex.Parameters["@KEY9"].Value = strKey9;
            cmdIndex.Parameters["@KEY10"].Value = strKey10;
            cmdIndex.Parameters["@KEY_CODE"].Value = strKeyCode;

            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;

            daIndex.Fill(dsTemp);
            daIndex.TableMappings.Clear();

            cmdIndex.Connection.Close();
            
            return dsTemp;   
        }

        public DataTable GetKMSUserDtlsDA(string strUserId, string strFlg)
        {
            DataTable dtTemp = new DataTable();
            string str = string.Empty;
            cmdIndex = new SqlCommand("SSO_Sp_KMS", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;

            cmdIndex.Parameters.Add("@UserId", SqlDbType.VarChar, 20);
            cmdIndex.Parameters["@UserId"].Value = strUserId;

            cmdIndex.Parameters.Add("@FLG", SqlDbType.VarChar, 20);
            cmdIndex.Parameters["@FLG"].Value = strFlg;

            daIndex.Fill(dtTemp);  
            
            cmdIndex.Connection.Close();
            return dtTemp;
        }

        public DataTable OccasionDA(string SessionId,string Appreciation ,string Slogan,string Mode)
        {
            DataTable dtTemp = new DataTable();
            string str = string.Empty;
            cmdIndex = new SqlCommand("SSO_SP_SAMVEDANA", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;

            cmdIndex.Parameters.Add("@EMPNO", SqlDbType.VarChar, 15);
            cmdIndex.Parameters["@EMPNO"].Value = SessionId;

            cmdIndex.Parameters.Add("@APPRECIATION", SqlDbType.VarChar, 5000);
            cmdIndex.Parameters["@APPRECIATION"].Value = Appreciation;

            cmdIndex.Parameters.Add("@SLOGAN", SqlDbType.VarChar, 5000);
            cmdIndex.Parameters["@SLOGAN"].Value = Slogan;

            cmdIndex.Parameters.Add("@MODE", SqlDbType.VarChar, 10);
            cmdIndex.Parameters["@MODE"].Value = Mode;

         
            daIndex.Fill(dtTemp);

            cmdIndex.Connection.Close();
            return dtTemp;
        }

        // Added by B.V.S.N.Kiran on account of Webbridge Users and Privilages on 16Mar2011
        public DataSet GetWebBUserprvDA()
        {
            DataSet dsTemp = new DataSet();
            cmdIndex = new SqlCommand("SSO_SP_WEBBRIDGE_USERS", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;

            daIndex.TableMappings.Add("Table", "WBUSERPRV");
            daIndex.Fill(dsTemp);
            cmdIndex.Connection.Close();
            return dsTemp;
        }


        public DataTable UserSAPDtlsDA(string SessionId, string IsSAPUser, string SAPID, string Mode)
        {
            DataTable dtTemp = new DataTable();
            string str = string.Empty;
            cmdIndex = new SqlCommand("SSO_SP_TRANSACTION_USERSAPDTLS", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;

            cmdIndex.Parameters.Add("@EMPNO", SqlDbType.VarChar, 15);
            cmdIndex.Parameters["@EMPNO"].Value = SessionId;

            cmdIndex.Parameters.Add("@ISSAPUSER", SqlDbType.VarChar, 1);
            cmdIndex.Parameters["@ISSAPUSER"].Value = IsSAPUser;

            cmdIndex.Parameters.Add("@SAPID", SqlDbType.VarChar, 15);
            cmdIndex.Parameters["@SAPID"].Value = SAPID;

            cmdIndex.Parameters.Add("@MODE", SqlDbType.VarChar, 10);
            cmdIndex.Parameters["@MODE"].Value = Mode;


            daIndex.Fill(dtTemp);

            cmdIndex.Connection.Close();
            return dtTemp;
        }
        
        public DataSet SurveyDA(string SessionId)
        {
            //DataTable dtTemp = new DataTable();
            DataSet dsTemp = new DataSet();
            cmdIndex = new SqlCommand("SSO_SP_SURVEY_URL", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;

            cmdIndex.Parameters.Add("@EMPNO", SqlDbType.VarChar, 15);
            cmdIndex.Parameters["@EMPNO"].Value = SessionId;

            daIndex.Fill(dsTemp);

            cmdIndex.Connection.Close();
            return dsTemp;
        }

        public DataSet BusinessCardDA(string SessionId, string Mode, string strXML)
        {
            //DataTable dtTemp = new DataTable();
            DataSet dsTemp = new DataSet();
            cmdIndex = new SqlCommand("SSO_SP_BUSINESSCARD", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;

            cmdIndex.Parameters.Add("@EMPNO", SqlDbType.VarChar, 15);
            cmdIndex.Parameters["@EMPNO"].Value = SessionId;

            cmdIndex.Parameters.Add("@MODE", SqlDbType.VarChar, 15);
            cmdIndex.Parameters["@MODE"].Value = Mode;

            cmdIndex.Parameters.Add("@Data", SqlDbType.Text);
            cmdIndex.Parameters["@Data"].Value = strXML;

            if (Mode == "DISPLAY" || Mode == "STRUCTURE" || Mode == "ADDRESS")
            {
                daIndex.Fill(dsTemp);
            }
            else
            {
                connIndex.Open();
                cmdIndex.ExecuteNonQuery();
                connIndex.Close();
            }

            cmdIndex.Connection.Close();
            return dsTemp;
        }

        public DataTable GetBulletinBoardDA()
        {
            DataTable dtTemp = new DataTable();
            cmdIndex = new SqlCommand("SSO_Sp_GetBulletinBoard", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;
            daIndex.Fill(dtTemp);
            cmdIndex.Connection.Close();
            return dtTemp;
        }

        public DataTable GetIconLinksDA()
        {
            DataTable dtTemp = new DataTable();
            cmdIndex = new SqlCommand("SSO_SP_GETICONLINKS", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;
            daIndex.SelectCommand = cmdIndex;
            daIndex.Fill(dtTemp);
            cmdIndex.Connection.Close();
            return dtTemp;
        }

        public string GetEmpIDByCorpIDDA(string CorpID)
        {
            //string ErrorMessage = string.Empty;
            cmdIndex = new SqlCommand("SSO_SP_GETEMPID_BY_CORPID", connIndex);
            cmdIndex.CommandType = CommandType.StoredProcedure;

            cmdIndex.Parameters.Add("@CORPID", SqlDbType.VarChar);
            cmdIndex.Parameters["@CORPID"].Value = CorpID;
            cmdIndex.Parameters.Add(new SqlParameter("@EMPID", SqlDbType.Char, 10));
            cmdIndex.Parameters["@EMPID"].Direction = ParameterDirection.Output;

            connIndex.Open();
            cmdIndex.ExecuteNonQuery();
            connIndex.Close();

            cmdIndex.Connection.Close();
            return cmdIndex.Parameters["@EMPID"].Value.ToString();
        }

    }
}