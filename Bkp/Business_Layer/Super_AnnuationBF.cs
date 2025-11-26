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
   public class Super_AnnuationBF
    {
        public Super_AnnuationDA objPFDetailsDA = new Super_AnnuationDA();
        public DataSet GetEMPPFDetailsBF(string strEmpNo)
        {
            return objPFDetailsDA.GETEMPPFDetailsDA(strEmpNo);
        }

    }
}
