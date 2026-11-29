using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentAssignmentManagement
{
    public partial class TryLocal : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Show the counter that Global.asax is maintaining
            lblVisitors.Text = "Visitors since app start: " + Application["VisitorCount"] ;
        }

        protected void BtnSave_Click(object sender, EventArgs e)
        {
            // Create the cookie
            HttpCookie c = new HttpCookie("AssignmentPrefs");

            // Set the cookie values
            c["CTotal"] = Server.HtmlEncode(txtCTotal.Text);
            c["CDone"] = Server.HtmlEncode(txtCDone.Text);
            c.Expires = DateTime.Now.AddDays(7); // Set the cookie to expire in 7 days

            // Add the cookie to the response
            Response.Cookies.Add(c);
            lblCookie.Text = "Cookie saved!";
        }

        protected void BtnRead_Click(object sender, EventArgs e)
        {
            // Retrieve the cookie
            HttpCookie c = Request.Cookies["AssignmentPrefs"];
            lblCookie.Text = c == null ? "No cookie found."
                : "Saved Total: " + Server.HtmlDecode(c["CTotal"]) + ", Completed: " + Server.HtmlDecode(c["CDone"]);
        }
    }
}