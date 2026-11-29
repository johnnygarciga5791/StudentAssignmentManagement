using System;
using System.Collections.Generic;
using System.Diagnostics.Eventing.Reader;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Xml.Linq;

namespace StudentAssignmentManagement
{
    public partial class MemberRegister : System.Web.UI.Page
    {
        /// <summary>
        /// This identifies the role of the user (Member or Staff) based on the query string parameter and updates the registration page accordingly.
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lnkBackToLogin.NavigateUrl = "MemberLogin.aspx";
            }
        }
        /// <summary>
        /// This handles the registration process when the user clicks the Register button.
        /// It validates the input fields, checks for existing usernames, hashes the password,
        /// and saves the new account to the XML file.
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;
            string role = "Member"; // Set the role to "Member" for registration

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password) || string.IsNullOrEmpty(confirmPassword))
            {
                lblRegisterMessage.Text = "Please fill in all fields.";
                return;
            }

            if (password != confirmPassword)
            {
                lblRegisterMessage.Text = "Passwords do not match.";
                return;
            }

            if (role != "Member")
            {
                lblRegisterMessage.Text = "Only members can register.";
                return;
            }

            if (!ucCaptcha.ValidateCaptcha())
            {
                lblRegisterMessage.Text = "Invalid CAPTCHA. Please try again.";
                return;
            }

            string filePath = Server.MapPath("~/Member/App_Data/Member.xml");

            XDocument doc = XDocument.Load(filePath);

            bool userExists = doc.Descendants("Account")
                .Any(a => (string)a.Element("Username") == username);

            if (userExists)
            {
                lblRegisterMessage.Text = "Username already exists. Please choose a different username.";
                return;
            }

            string hashedPassword = GradeCalculator.GradeCalculator.HashPassword(password);

            XElement newAccount = new XElement("Account",
                new XElement("Username", username),
                new XElement("Password", hashedPassword),
                new XElement("Role", role)
            );  

            doc.Root.Add(newAccount);
            doc.Save(filePath);

            Response.Redirect($"MemberLogin.aspx?registered=true");
        }
    }
}