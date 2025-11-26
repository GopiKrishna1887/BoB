using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using DataAcess_Layer;

namespace Business_Layer
{
    public class Leave_Onduty_DtlsBF
    {
        Leave_Onduty_DtlsDA objLvondtyBF;

        public DataSet GetLvTypeBF()
        {
            objLvondtyBF = new Leave_Onduty_DtlsDA();
            return objLvondtyBF.GetLvTypeDA();

        }

        public DataSet GetVarLvdtlsBF(int empno, int year, char type)
        {

            objLvondtyBF = new Leave_Onduty_DtlsDA();
            return objLvondtyBF.GetVarLvdtlsDA(empno, year, type);


        }








    }
}
