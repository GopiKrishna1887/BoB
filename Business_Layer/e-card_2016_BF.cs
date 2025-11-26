using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using System.Data.SqlClient;
using DataAcess_Layer;

namespace Business_Layer
{
   public  class e_card_2016_BF
    {
        #region CREATING AN INSTANCE OF DA CLASS
        e_card_2016_DA objLvApplication;

        #endregion


        #region RETRIEVING Mediclaim Ecard Data
        public DataSet getEmpMedData(string userid, string requestQuery)
        {
            objLvApplication = new e_card_2016_DA();
            return objLvApplication.getEmpMedData(userid, requestQuery);
        }
        #endregion
        

        #region Updating MEDICAL_INSURANCE Accessed Date
        public string updateMedAccessData(string userid, string requestQuery)
        {
            objLvApplication = new e_card_2016_DA();
            return objLvApplication.updateMedAccessData(userid, requestQuery);
        }
        #endregion

    }
}
