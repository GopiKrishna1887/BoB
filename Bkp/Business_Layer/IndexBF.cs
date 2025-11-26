using DataAcess_Layer;
//using Microsoft.ApplicationBlocks.ExceptionManagement;
using System.Data;
using System;

namespace Business_Layer
{
    public class IndexBF
    {
        IndexDA objDA = new IndexDA();
        
        public DataSet LoginCheckBF(string strXML, string strKey1, string strKey2, string strKey3, string strKey4, string strKey5, string strKey6, string strKey7, string strKey8, string strKey9,string strKey10, string strKeyCode)
        {
            return objDA.LoginCheckDA(strXML, strKey1, strKey2, strKey3, strKey4, strKey5, strKey6, strKey7, strKey8, strKey9,strKey10, strKeyCode);
         }
        public DataSet PasswordChk(string strUserId, string strFlg, string strXML, string strVert, string strDept, string strLoc)
        {
            return objDA.PasswordChk(strUserId, strFlg, strXML, strVert, strDept, strLoc);
        }
        public string CheckEmployeeAnswerStatusBF(string userId, string Mode)
        {
            return objDA.CheckEmployeeAnswerStatusDA(userId, Mode);
        }
        public DataTable GetKMSUserDtlsBF(string strUserId, string strFlg)
        {
           return objDA.GetKMSUserDtlsDA(strUserId, strFlg);   
        }
        public DataTable GetQuickLinksBF(string LoginType, string UserID)
        {
           return objDA.GetQuickLinksDA(LoginType, UserID);
        }
        public DataTable GetBulletinBoardBF()
        {
            return objDA.GetBulletinBoardDA();
        }
        public DataTable GetIconLinksBF()
        {
            return objDA.GetIconLinksDA();
        }
        public DataTable OcassionBF(string SessionId, string Appreciation, string Slogan, string Mode)
        {
            return objDA.OccasionDA(SessionId, Appreciation, Slogan, Mode);
        }
        public DataTable UserSAPDtlsBF(string SessionId, string IsSAPUser, string SAPID, string Mode)
        {
            return objDA.UserSAPDtlsDA(SessionId, IsSAPUser, SAPID, Mode);
        }
        public DataSet SurveyBF(string SessionId)
        {
            return objDA.SurveyDA(SessionId);
        }
        public DataSet BusinessCardBF(string SessionId, string Mode, string strXML)
        {
            return objDA.BusinessCardDA(SessionId, Mode, strXML);
        }
        // Added by B.V.S.N.Kiran on account of Webbridge Users and Privilages  on 16Mar2011
        public DataSet GetWebBUserprvBF()
        {
            return objDA.GetWebBUserprvDA();
        }
        public string GetEmpIDByCorpIDBF(string CorpID)
        {
            return objDA.GetEmpIDByCorpIDDA(CorpID);
        }
    }
}