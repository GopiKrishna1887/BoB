#region NAMESPACES
using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
#endregion

namespace DataAcess_Layer
{
    public class Leave_Application_Approval_DA : IDisposable
    {
        #region PUBLIC DECLARATIONS
        public SqlDataAdapter daDbaseGateway;
        public SqlConnection connLeaveApproval;
        public SqlCommand cmdLeaveApproval;
        #endregion

        #region DECLARATIONS
        DataTable dtLeaveApproval;
        DataSet dsLeaveApproval;
        #endregion

        //#region CREATING AN INSTANCE OF 'DATABASE GATEWAY' FOR ESTABLISHING CONNECTION WITH SQL SERVER 2005
        //Database_Gateway objGateway = new Database_Gateway();
        //#endregion

        public Leave_Application_Approval_DA()
        {
            daDbaseGateway = new SqlDataAdapter();
            connLeaveApproval = new SqlConnection(ConfigurationSettings.AppSettings["ConStrForm16"]);
            
        }


        #region RETRIEVAL OF RECORDS
        public DataSet getGridValsDA(string Mode, Int32 SessionId, Int32 RefNo, string LeaveCode,
                                       Int16 LeaveYear, string LeaveDate, string DetailXml,
                                       string LvStartDate, Int32 Empno, string Remarks,
                                       Int32 FrwdAuthority)
        {
            dsLeaveApproval = new DataSet();
            cmdLeaveApproval = new SqlCommand("HR_SP_LEAVE_APPLICATION_APPROVAL", connLeaveApproval);
            cmdLeaveApproval.CommandTimeout = 180;
            cmdLeaveApproval.CommandType = CommandType.StoredProcedure;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 30));
            cmdLeaveApproval.Parameters["@Mode"].Value = Mode;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 7));
            cmdLeaveApproval.Parameters["@SessionId"].Value = SessionId;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@RefNo", SqlDbType.Int, 7));
            cmdLeaveApproval.Parameters["@RefNo"].Value = RefNo;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@LeaveCode", SqlDbType.Char, 3));
            cmdLeaveApproval.Parameters["@LeaveCode"].Value = LeaveCode;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@LeaveYear", SqlDbType.Int, 4));
            cmdLeaveApproval.Parameters["@LeaveYear"].Value = LeaveYear;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@LeaveDate", SqlDbType.VarChar, 10));
            cmdLeaveApproval.Parameters["@LeaveDate"].Value = LeaveDate;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@DetailXml", SqlDbType.Text));
            cmdLeaveApproval.Parameters["@DetailXml"].Value = DetailXml;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@LvStartDate", SqlDbType.VarChar, 10));
            cmdLeaveApproval.Parameters["@LvStartDate"].Value = LvStartDate;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@Empno", SqlDbType.Int, 7));
            cmdLeaveApproval.Parameters["@Empno"].Value = Empno;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@Remarks", SqlDbType.VarChar, 1000));
            cmdLeaveApproval.Parameters["@Remarks"].Value = Remarks;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@FrwdAuthority", SqlDbType.Int, 7));
            cmdLeaveApproval.Parameters["@FrwdAuthority"].Value = FrwdAuthority;
            daDbaseGateway = new SqlDataAdapter();
            daDbaseGateway.SelectCommand = cmdLeaveApproval;
            daDbaseGateway.Fill(dsLeaveApproval);
            return dsLeaveApproval;
        }
        #endregion

        #region DIRECT APPROVAL/REJECTION/FORWARD OF 'LEAVE APPLICATION'
        public string ProcessLeaveDA(string Mode, Int32 SessionId, Int32 RefNo, string LeaveCode,
                                      Int16 LeaveYear, string LeaveDate, string DetailXml,
                                      string LvStartDate, Int32 Empno, string Remarks,
                                      Int32? FrwdAuthority)
        {
            cmdLeaveApproval = new SqlCommand("HR_SP_LEAVE_APPLICATION_APPROVAL", connLeaveApproval);
            cmdLeaveApproval.CommandTimeout = 180;
            cmdLeaveApproval.CommandType = CommandType.StoredProcedure;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 30));
            cmdLeaveApproval.Parameters["@Mode"].Value = Mode;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 7));
            cmdLeaveApproval.Parameters["@SessionId"].Value = SessionId;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@RefNo", SqlDbType.Int, 7));
            cmdLeaveApproval.Parameters["@RefNo"].Value = RefNo;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@LeaveCode", SqlDbType.Char, 3));
            cmdLeaveApproval.Parameters["@LeaveCode"].Value = LeaveCode;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@LeaveYear", SqlDbType.Int, 4));
            cmdLeaveApproval.Parameters["@LeaveYear"].Value = LeaveYear;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@LeaveDate", SqlDbType.VarChar, 10));
            cmdLeaveApproval.Parameters["@LeaveDate"].Value = LeaveDate;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@DetailXml", SqlDbType.Text));
            cmdLeaveApproval.Parameters["@DetailXml"].Value = DetailXml;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@LvStartDate", SqlDbType.VarChar, 10));
            cmdLeaveApproval.Parameters["@LvStartDate"].Value = LvStartDate;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@Empno", SqlDbType.Int, 7));
            cmdLeaveApproval.Parameters["@Empno"].Value = Empno;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@Remarks", SqlDbType.VarChar, 1000));
            cmdLeaveApproval.Parameters["@Remarks"].Value = Remarks;
            cmdLeaveApproval.Parameters.Add(new SqlParameter("@FrwdAuthority", SqlDbType.Int,7));
            cmdLeaveApproval.Parameters["@FrwdAuthority"].Value = FrwdAuthority;
            cmdLeaveApproval.Connection.Open();
            cmdLeaveApproval.ExecuteNonQuery();
            return cmdLeaveApproval.ToString();
        }

        #endregion

       #region RETRIEVAL OF DUMMY RECORDS FOR SENDING XML
       public DataTable getDummyDA(string Mode, Int32 SessionId, Int32 RefNo, string LeaveCode,
                                   Int16 LeaveYear, string LeaveDate, string DetailXml,
                                   string LvStartDate, Int32 Empno, string Remarks,
                                   Int32 FrwdAuthority)
       {
           dtLeaveApproval = new DataTable();
           cmdLeaveApproval = new SqlCommand("HR_SP_LEAVE_APPLICATION_APPROVAL", connLeaveApproval);
           cmdLeaveApproval.CommandTimeout = 180;
           cmdLeaveApproval.CommandType = CommandType.StoredProcedure;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 30));
           cmdLeaveApproval.Parameters["@Mode"].Value = Mode;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 7));
           cmdLeaveApproval.Parameters["@SessionId"].Value = SessionId;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@RefNo", SqlDbType.Int, 7));
           cmdLeaveApproval.Parameters["@RefNo"].Value = RefNo;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@LeaveCode", SqlDbType.Char, 3));
           cmdLeaveApproval.Parameters["@LeaveCode"].Value = LeaveCode;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@LeaveYear", SqlDbType.Int, 4));
           cmdLeaveApproval.Parameters["@LeaveYear"].Value = LeaveYear;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@LeaveDate", SqlDbType.VarChar, 10));
           cmdLeaveApproval.Parameters["@LeaveDate"].Value = LeaveDate;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@DetailXml", SqlDbType.Text));
           cmdLeaveApproval.Parameters["@DetailXml"].Value = DetailXml;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@LvStartDate", SqlDbType.VarChar, 10));
           cmdLeaveApproval.Parameters["@LvStartDate"].Value = LvStartDate;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@Empno", SqlDbType.Int, 7));
           cmdLeaveApproval.Parameters["@Empno"].Value = Empno;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@Remarks", SqlDbType.VarChar, 1000));
           cmdLeaveApproval.Parameters["@Remarks"].Value = Remarks;
           cmdLeaveApproval.Parameters.Add(new SqlParameter("@FrwdAuthority", SqlDbType.Int, 7));
           cmdLeaveApproval.Parameters["@FrwdAuthority"].Value = FrwdAuthority;
           daDbaseGateway = new SqlDataAdapter();
           daDbaseGateway.SelectCommand = cmdLeaveApproval;
           daDbaseGateway.Fill(dtLeaveApproval);
           return dtLeaveApproval;
       }
       #endregion

       /// <summary>
       ///     Dispose of this object's resources.
       /// </summary>
       public void Dispose()
       {
           Dispose(true);
           GC.SuppressFinalize(true); // as a service to those who might inherit from us
       }

       /// <summary>
       ///		Free the instance variables of this object.
       /// </summary>
       protected virtual void Dispose(bool disposing)
       {
           if (!disposing)
               return; // we're being collected, so let the GC take care of this object

           if (daDbaseGateway != null)
           {
               if (daDbaseGateway.SelectCommand != null)
               {
                   if (daDbaseGateway.SelectCommand.Connection != null)
                       daDbaseGateway.SelectCommand.Connection.Dispose();
                   daDbaseGateway.SelectCommand.Dispose();
               }
               daDbaseGateway.Dispose();
               daDbaseGateway = null;
           }
       }
    }
}
