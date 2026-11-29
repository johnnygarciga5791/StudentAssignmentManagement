
using System;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Xml.Linq;
using System.Web.Security;

namespace StudentAssignmentManagement
{
    public partial class StaffLogin : System.Web.UI.Page
    {
        /// <summary>
        /// This displays the Staff login page.
        /// </summary>
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblLoginTitle.Text = "Staff Login";
                lblRoleDescription.Text = "Log in using your assigned Staff account credentials.";

                pnlRegister.Visible = false;
            }
        }

        /// <summary>
        /// This handles Staff login by validating credentials against the XML file.
        /// If the credentials are valid, it sets the session variables
        /// and redirects the user to the Staff page.
        /// </summary>
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblLoginMessage.Text = "Please enter both username and password.";
                return;
            }

            string filePath = Server.MapPath("~/Member/App_Data/Member.xml");

            XDocument doc = XDocument.Load(filePath);

            string hashedPassword = GradeCalculator.GradeCalculator.HashPassword(password);

            XElement account = doc.Root.Elements("Account")
                .FirstOrDefault(a =>
                    (string)a.Element("Username") == username &&
                    (string)a.Element("Password") == hashedPassword &&
                    (string)a.Element("Role") == "Staff");

            if (account == null)
            {
                lblLoginMessage.Text = "Invalid username or password.";
                return;
            }

            FormsAuthentication.SetAuthCookie(username, false);

            Session["Username"] = username;
            Session["Role"] = "Staff";

            Response.Redirect("~/Default.aspx");
        }

        /// <summary>
        /// This returns the user to the Default page.
        /// </summary>
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Default.aspx");
        }
    }
}
