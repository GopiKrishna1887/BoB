using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DataAcess_Layer;
using System.Data;

namespace Business_Layer
{
    public class BLVCpreview
    {
        DALVCPreview objSQL = new DALVCPreview();

        public DataSet GetOfcAddress(int userid, string reqIndent, string vcid)
        {
            return objSQL.GetOfcAddress(userid, reqIndent, vcid);
        }

        public DataSet GetCardPreviewDetails(int userid, string reqIndent, string vcid)
        {
            return objSQL.GetCardPreviewDetails(userid, reqIndent, vcid);
        }
    }
}
