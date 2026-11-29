using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using System.Web.Security;

namespace StudentAssignmentManagement
{
    public partial class Login : System.Web.UI.Page
    {
        /// <summary>
        /// This identifies the role of the user (Member or Staff) based on the query string parameter and updates the login page accordingly.
        ///     If the role is not specified or invalid, it redirects to the default page.
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if the user is already logged in and redirect them to the appropriate page based on their role
            

            // If the user is not logged in, proceed with the login page logic
            // If the user is not logged in, proceed with the login page logic
            if (!IsPostBack)
            {
                string role = Request.QueryString["role"];

                if (role == "Member")
                {
                    lblLoginTitle.Text = "Member Login";
                    lblRoleDescription.Text = "Log in or register to access the application as a Member.";
                }
                else if (role == "Staff")
                {
                    lblLoginTitle.Text = "Staff Login";
                    lblRoleDescription.Text = "Log in using your assigned Staff account credentials.";
                }
                else
                {
                    Response.Redirect("Default.aspx");
                }

                if (role == "Member")
                {
                    pnlRegister.Visible = true;
                    lnkRegister.NavigateUrl = "Register.aspx?role=Member";
                }
                else if (role == "Staff")
                {
                    pnlRegister.Visible = false;
                }
            }
            if (Request.QueryString["registered"] == "true")
            {
                lblLoginMessage.Text = "Registration successful! Please log in.";
            }
        }
        /// <summary>
        /// this handles the login button click event, validating the user's credentials against the stored accounts in the XML file.
        /// If the credentials are valid, it sets the session variables and redirects the user to the appropriate page based on their role.
        /// If invalid, it displays an error message.
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;
            string role = Request.QueryString["role"];

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblLoginMessage.Text = "Please enter both username and password.";
                return;
            }
            string filePath = Server.MapPath("~/Member/App_Data/Member.xml");
            XDocument doc = XDocument.Load(filePath);

            string hashedPassword = GradeCalculator.GradeCalculator.HashPassword(password);

            XElement account = doc.Root.Elements("Account")
                .FirstOrDefault(a => (string)a.Element("Username") == username && (string)a.Element("Password") == hashedPassword && (string)a.Element("Role") == role);

            if (account == null)
            {
                lblLoginMessage.Text = "Invalid username, password, or role.";
                return;
            }

            FormsAuthentication.SetAuthCookie(username, false); // Set the authentication cookie for the user

            Session["Username"] = username;
            Session["Role"] = role;

            Response.Redirect("Default.aspx");
        }
    }
}