using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using DataAcess_Layer;

namespace Business_Layer
{
   public class Leave_StatusBF
    {
        Leave_StatusDA objLvstsBF;

        public DataSet GetLvTypeBF()
        {
            objLvstsBF = new Leave_StatusDA();
            return objLvstsBF.GetLvTypeDA();

        }
        public DataSet GetLvdtlsBF(int empno,char lvType)
        {
            objLvstsBF = new Leave_StatusDA();
            return objLvstsBF.GetLvdtlsDA(empno,lvType);

        }
        public DataSet GetVarLvdtlsBF(int empno, int month, int year, char type)
        {
            objLvstsBF = new Leave_StatusDA();
            return objLvstsBF.GetVarLvdtlsDA(empno, month, year, type);

        }


    }
}
