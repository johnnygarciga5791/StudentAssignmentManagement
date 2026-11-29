using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Optimization;
using System.Web.Routing;
using System.Web.Security;
using System.Web.SessionState;

namespace StudentGradeWeb
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            // Code that runs on application startup
            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);

            // Adding a Cookie tracker
            Application["VisitorCount"] = 0;

        }

        void Session_Start(object sender, EventArgs e)
        {
            // Code that runs when a new session is started
            Session["Started"] = DateTime.Now; // Store the session start time in the session state
            Application.Lock(); // Lock the application state to prevent race conditions
            Application["VisitorCount"] = (int)Application["VisitorCount"] + 1; // Increment the visitor count
            Application.UnLock(); // Unlock the application state
        }
    }
}