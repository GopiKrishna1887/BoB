using System;
using System.Collections.Generic;
using System.Text;
using DataAcess_Layer;
using System.Data;

namespace Business_Layer
{
    public class ApplicationBF
    {

        ApplicationDA objDA = new ApplicationDA();

        public DataSet dataRetrieveBF(string strXML, string strKey1, string strKey2, string strKey3, string strKey4, string strKey5, string strKey6, string strKey7, string strKey8, string strKey9, string strKey10, string strKeyCode)
        {
            return objDA.dataRetrieveDA(strXML, strKey1, strKey2, strKey3, strKey4, strKey5, strKey6, strKey7, strKey8, strKey9, strKey10, strKeyCode);
        }

        public DataSet associatesBF(string strXML, string strKey1, string strKey2, string strKey3, string strKey4, string strKey5, string strKey6, string strKey7, string strKey8, string strKey9, string strKey10, string strKeyCode)
        {

            return objDA.associatesDA(strXML, strKey1, strKey2, strKey3, strKey4, strKey5, strKey6, strKey7, strKey8, strKey9, strKey10, strKeyCode);
        }

        //public string appTagBF(string strUser, string strApp)
        //{
        //    return objDA.appTagDA(strUser, strApp);
        //}

        public DataSet GetassociatesBF(string strXML, string strKey1, string strKey2, string strKey3, string strKey4, string strKey5, string strKey6, string strKey7, string strKey8, string strKey9, string strKey10, string strKeyCode)
        {

            return objDA.GetassociatesDA(strXML, strKey1, strKey2, strKey3, strKey4, strKey5, strKey6, strKey7, strKey8, strKey9, strKey10, strKeyCode);
        }
        public DataSet LoadAssociateDropDownBF(string KeyCode, string DDLName, string Key1, string Key2, string Key3)
        {
            return objDA.LoadAssociateDropDownDA(KeyCode, DDLName, Key1, Key2, Key3);
        }

        public DataSet GetPrivBF(string strXML, string strKey1, string strKey2, string strKey3, string strKey4, string strKey5, string strKey6, string strKey7, string strKey8, string strKey9, string strKey10, string strKeyCode)
        {
            return objDA.GetPrivDA(strXML, strKey1, strKey2, strKey3, strKey4, strKey5, strKey6, strKey7, strKey8, strKey9, strKey10, strKeyCode);
        }

        public int InsertPrivBF(string strXML, string Userid, string AdminID, string Appcount)
        {
            return objDA.InsertPrivDA(strXML, Userid, AdminID, Appcount);
        }

    }
}
