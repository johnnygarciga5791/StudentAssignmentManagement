
using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.Web;
using System.Web.SessionState;

namespace StudentAssignmentManagement.Componets
{
    /// <summary>
    /// This aspx page generates a CAPTCHA image for user verification. It creates a random string of characters,
    /// stores it in the session, and renders it as an image to be displayed on the web page.
    /// The CAPTCHA helps prevent automated bots from submitting forms by requiring users to enter the displayed code.
    /// </summary>
    public class CaptchaImage : IHttpHandler, IRequiresSessionState
    {
        public void ProcessRequest(HttpContext context)
        {
            const string characters = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";

            Random random = new Random();
            string captchaCode = "";

            for (int i = 0; i < 6; i++)
            {
                captchaCode += characters[random.Next(characters.Length)];
            }

            context.Session["CaptchaCode"] = captchaCode;

            using (Bitmap bitmap = new Bitmap(180, 55))
            using (Graphics graphics = Graphics.FromImage(bitmap))
            using (Font font = new Font("Arial", 24, FontStyle.Bold))
            {
                graphics.Clear(Color.White);
                graphics.DrawString(captchaCode, font, Brushes.DarkBlue, 10, 8);

                context.Response.ContentType = "image/png";
                context.Response.Cache.SetCacheability(HttpCacheability.NoCache);

                bitmap.Save(context.Response.OutputStream, ImageFormat.Png);
            }
        }

        public bool IsReusable
        {
            get { return false; }
        }
    }
}
