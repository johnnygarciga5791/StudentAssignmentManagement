using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentAssignmentManagement.Components
{
    /// <summary>
    /// This allows only members to access the page. If the user is not a member, they will be redirected to the login page.
    /// </summary>
    public partial class MemberAccessControl : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Member")
            {
                Response.Redirect("~/Member/MemberLogin.aspx");
            }
        }
    }
}