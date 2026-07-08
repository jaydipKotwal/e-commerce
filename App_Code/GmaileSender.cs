using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Net;
using System.Net.Mail;
/// <summary>
/// Summary description for GmaileSender
/// </summary>
public class GmaileSender
{
    public GmaileSender()
    {
        //
        // TODO: Add constructor logic here
        //
    }

    public static bool sendMail(string to, string subjct, string message)
    {

        try
        {
            string gmailAccount = "jaydipkotwal2001@gmail.com";
            string password = "eaeukqmshuhwtmeo";
            NetworkCredential loginInfo = new NetworkCredential(gmailAccount, password);
            MailMessage msg = new MailMessage();
            msg.From = new MailAddress(gmailAccount, "Eccmerce Website Email");
            msg.To.Add(new MailAddress(to));
            msg.Subject = subjct;
            msg.Body = message;
            msg.IsBodyHtml = true;
            SmtpClient client = new SmtpClient("smtp.gmail.com", 587);
            client.EnableSsl = true;
            client.UseDefaultCredentials = false;
            client.Credentials = loginInfo;
            client.Send(msg);
            return true;

        }
        catch (Exception ex)
        {
            return false;
        }

    }
}