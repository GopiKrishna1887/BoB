using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using DataAcess_Layer;
using System.Data;

namespace Business_Layer
{
    public class Login_BF
    {
        Login_DA objSQL = new Login_DA();

        public DataSet GetSessionDetails(string Empno, string reqQuery)
        {
            return objSQL.GetSessionDetails(Empno, reqQuery);
        }

        public DataSet GetSessionDetailsWebBridge(string Empno, string reqQuery)
        {
            return objSQL.GetSessionDetailsWebBridge(Empno, reqQuery);
        }

        public DataSet ValidateCompUsersBF(string Empno, string CompUser, string strpass)
        {
            return objSQL.ValidateCompUsers(Empno, CompUser, strpass);
        }

    }
}
