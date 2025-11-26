using System;
using System.Collections.Generic;
using System.Text;
using System.IO;
using System.Configuration;

namespace Common_methods
{
    public class ErrorLog
    {
        //Default constructor
        public ErrorLog()
        {
        }

        // *************************************************************
        //NAME:          WriteToErrorLog
        //PURPOSE:       Open or create an error log and submit error message
        //PARAMETERS:    msg - message to be written to error file
        //               stkTrace - stack trace from error message
        //               title - title of the error file entry
        //RETURNS:       Nothing
        //*************************************************************


        public void WriteToErrorLog(string msg, string stkTrace, string title)
        {

            if (!(System.IO.Directory.Exists(ConfigurationSettings.AppSettings["ErrorLogPath"] + "\\Errors\\")))
            {

                System.IO.Directory.CreateDirectory(ConfigurationSettings.AppSettings["ErrorLogPath"] + "\\Errors\\");

            }

            FileStream fs = new FileStream(ConfigurationSettings.AppSettings["ErrorLogPath"] + "\\Errors\\errlog_Mysite.txt", FileMode.OpenOrCreate, FileAccess.ReadWrite);

            StreamWriter s = new StreamWriter(fs);

            s.Close();

            fs.Close();

            FileStream fs1 = new FileStream(ConfigurationSettings.AppSettings["ErrorLogPath"] + "\\Errors\\errlog_Mysite.txt", FileMode.Append, FileAccess.Write);

            StreamWriter s1 = new StreamWriter(fs1);

            s1.WriteLine("Title: " + title);

            s1.WriteLine("Message: " + msg);

            s1.WriteLine("StackTrace: " + stkTrace);

            s1.WriteLine("Date/Time: " + DateTime.Now.ToString());

            s1.WriteLine("===========================================================================================" + "\n");

            s1.Close();

            fs1.Close();

        }        
    }
}

