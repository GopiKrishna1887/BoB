using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using DataAcess_Layer;

namespace Business_Layer
{
    public class WD_BF_mBA
    {
        WD_mBA objDAmBA;

        public DataSet GetWorkersmBAComponentsBF(string AscID)
        {
            objDAmBA = new WD_mBA();
            return objDAmBA.GetWorkersmBAComponents(AscID);
        }

        public DataSet GetWorkersmBAHistoryBF(string AscID)
        {
            objDAmBA = new WD_mBA();
            return objDAmBA.GetWorkersmBAHistory(AscID);
        }

        public string SetWorkersmBAComponents(string AscID, string salBrkUpDtls)
        {
            objDAmBA = new WD_mBA();
            return objDAmBA.SetWorkersmBAComponents(AscID, salBrkUpDtls);
        }
    }
}
