using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security;
using System.Web.Security;

namespace StudentAssignmentManagement
{
    public partial class Staff : System.Web.UI.Page
    {
        /// <summary>
        /// This allows only users with the "Staff" role to access the page.
        /// If the user is not logged in or does not have the "Staff" role, they are redirected to the login page with the appropriate role query string parameter.
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if the user is logged in
            if (Session["Username"] == null || Session["Role"] == null)
            {
                Response.Redirect("~/Staff/StaffLogin.aspx");
                return;
            }

            // Check if the user has the Staff role
            if (Session["Role"].ToString() != "Staff")
            {
                Response.Redirect("~/Default.aspx");
                return;
            }
        }
        /// <summary>
        /// This alowes staff to log out
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Default.aspx");
        }
    }
}