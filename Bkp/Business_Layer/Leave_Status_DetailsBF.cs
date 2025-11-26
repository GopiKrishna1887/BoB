using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using DataAcess_Layer;

namespace Business_Layer
{
    public class Leave_Status_DetailsBF
    {
        Leave_Status_DetailsDA objLvstsDtlsBF;

        public DataSet GetLvStsdtlBF(int empNo, int refNo)
        {
            objLvstsDtlsBF = new Leave_Status_DetailsDA();
            return objLvstsDtlsBF.GetLvStsdtlDA(empNo, refNo);


        }


    }
}
