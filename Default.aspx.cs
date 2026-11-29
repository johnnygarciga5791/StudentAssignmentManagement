using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentAssignmentManagement
{
    public partial class Default : System.Web.UI.Page
    {
        private const string MemberBaseUrl = "https://webstrarportal.fulton.asu.edu/sites/website74/Page3/Member";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if the user is already logged in and redirect them to the appropriate page based on their role

                if (Session["Username"] != null && Session["Role"] != null)
                {
                    lblWelcome.Text = "Welcome, " + Session["Username"].ToString();
                    lblRole.Text = "Role: " + Session["Role"].ToString();
                    pnlUserInfo.Visible = true;
                }
            }
        }

        protected void btnMemberPage_Click(object sender, EventArgs e)
        {
            if (Session["Role"] != null && Session["Role"].ToString() == "Member")
            {
                Response.Redirect("~/Member/Member.aspx");
            }
            else
            {
                Response.Redirect("~/Member/MemberLogin.aspx");
            }
        }

        protected void btnStaffPage_Click(object sender, EventArgs e)
        {
            if (Session["Role"] != null && Session["Role"].ToString() == "Staff")
            {
                Response.Redirect("~/Staff/Staff.aspx");
            }
            else
            {
                Response.Redirect("~/Staff/StaffLogin.aspx");
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Clear the session and redirect to the default page
            FormsAuthentication.SignOut();
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Default.aspx");
        }

        protected void btnSampleHash_Click(object sender, EventArgs e)
        {
            string password = txtSamplePassword.Text;

            if (string.IsNullOrWhiteSpace(password))
            {
                lblSampleHashResult.Text = "Please enter a password.";
                return;
            }

            try
            {
                string hashedPassword = GradeCalculator.GradeCalculator.HashPassword(password);
                lblSampleHashResult.Text = "SHA-256 Hash: " + hashedPassword;
            }
            catch (Exception ex)
            {
                lblSampleHashResult.Text = "Error: " + ex.Message;
            }
        }
    }
}