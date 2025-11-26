using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using DataAcess_Layer;

namespace Business_Layer
{
    public class SAF_Med_LTA_Prefer_BF
    {
        SAF_Med_LTA_Prefer_DA MedLTAObj;

        public DataSet GetAscSalDtlsBF(string AscID)
        {
            MedLTAObj = new SAF_Med_LTA_Prefer_DA();
            return MedLTAObj.GetAscSalDtlsDA(AscID);
        }


        public string UpdateSalBrkUpDtlsBF(string AscID, string salBrkUpDtls)
        {
            MedLTAObj = new SAF_Med_LTA_Prefer_DA();
            return MedLTAObj.UpdateSalBrkUpDtlsDA(AscID, salBrkUpDtls);
        }

    }
}
