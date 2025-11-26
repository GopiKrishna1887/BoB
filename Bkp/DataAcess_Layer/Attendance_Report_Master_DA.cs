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
    public class Attendance_Report_Master_DA : IDisposable
    {
        #region PUBLIC DECLARATIONS
        public SqlDataAdapter daDbaseGateway;
        public SqlConnection connAttnRpt;
        public SqlCommand cmdAttnRpt;
        #endregion

        #region DECLARATIONS
        DataSet dsAttnRpt;
        #endregion

        //#region CREATING AN INSTANCE OF 'DATABASE GATEWAY' FOR ESTABLISHING CONNECTION WITH SQL SERVER 2005
        //Database_Gateway objGateway = new Database_Gateway();
        //#endregion

        public Attendance_Report_Master_DA()
        {
            daDbaseGateway = new SqlDataAdapter();
            connAttnRpt = new SqlConnection(ConfigurationSettings.AppSettings["ConStrForm16"]);
         
        }

        #region RETRIEVING ATTENDANCE REPORT
       public DataSet retvRecordsDA(string Mode, Int32 SessionId, string SelectedMonth, Int16 SelectedYear,Int32 EmpNo)
       {
           dsAttnRpt = new DataSet();
           cmdAttnRpt = new SqlCommand("HR_SP_ATTENDANCE_REPORT_RETRIEVE_MASTER", connAttnRpt);
           cmdAttnRpt.CommandTimeout = 180;
           cmdAttnRpt.CommandType = CommandType.StoredProcedure;
           cmdAttnRpt.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 50));
           cmdAttnRpt.Parameters["@Mode"].Value = Mode;
           cmdAttnRpt.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 7));
           cmdAttnRpt.Parameters["@SessionId"].Value = SessionId;
           cmdAttnRpt.Parameters.Add(new SqlParameter("@SelectedMonth", SqlDbType.VarChar, 30));
           cmdAttnRpt.Parameters["@SelectedMonth"].Value = SelectedMonth;
           cmdAttnRpt.Parameters.Add(new SqlParameter("@SelectedYear", SqlDbType.Int, 4));
           cmdAttnRpt.Parameters["@SelectedYear"].Value = SelectedYear;
           cmdAttnRpt.Parameters.Add(new SqlParameter("@EmpNo", SqlDbType.Int, 7));
           cmdAttnRpt.Parameters["@EmpNo"].Value = EmpNo;
           daDbaseGateway = new SqlDataAdapter();
           daDbaseGateway.SelectCommand = cmdAttnRpt;
           daDbaseGateway.Fill(dsAttnRpt);
           return dsAttnRpt;
       }
       #endregion

        #region DESIGLEVEL CHECK
       public DataSet desgCheckDA(string Mode, Int32 SessionId, string SelectedMonth, Int16 SelectedYear, Int32 EmpNo)
       {
           dsAttnRpt = new DataSet();
           cmdAttnRpt = new SqlCommand("HR_SP_ATTENDANCE_REPORT_RETRIEVE_MASTER", connAttnRpt);
           cmdAttnRpt.CommandTimeout = 180;
           cmdAttnRpt.CommandType = CommandType.StoredProcedure;
           cmdAttnRpt.Parameters.Add(new SqlParameter("@Mode", SqlDbType.VarChar, 50));
           cmdAttnRpt.Parameters["@Mode"].Value = Mode;
           cmdAttnRpt.Parameters.Add(new SqlParameter("@SessionId", SqlDbType.Int, 7));
           cmdAttnRpt.Parameters["@SessionId"].Value = SessionId;
           cmdAttnRpt.Parameters.Add(new SqlParameter("@SelectedMonth", SqlDbType.VarChar, 30));
           cmdAttnRpt.Parameters["@SelectedMonth"].Value = SelectedMonth;
           cmdAttnRpt.Parameters.Add(new SqlParameter("@SelectedYear", SqlDbType.Int, 4));
           cmdAttnRpt.Parameters["@SelectedYear"].Value = SelectedYear;
           cmdAttnRpt.Parameters.Add(new SqlParameter("@EmpNo", SqlDbType.Int, 7));
           cmdAttnRpt.Parameters["@EmpNo"].Value = EmpNo;
           daDbaseGateway = new SqlDataAdapter();
           daDbaseGateway.SelectCommand = cmdAttnRpt;
           daDbaseGateway.Fill(dsAttnRpt);
           return dsAttnRpt;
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
