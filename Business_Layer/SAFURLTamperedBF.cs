using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using DataAcess_Layer;

namespace Business_Layer
{
    public class SAFURLTamperedBF
    {
        public DataTable InsertURLTamprdDtlsBF(string mode,string ascID,  string URLBrowsed)
        {
            SAFURLTamperedDA ObjURLTamprd = new SAFURLTamperedDA();
            return ObjURLTamprd.InsertURLTamprdDtlsDA(mode,ascID,  URLBrowsed);
        }
    }
}
