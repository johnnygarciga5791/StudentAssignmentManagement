using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentAssignmentManagement.Componets
{
    /// <summary>
    /// This user control is used to validate CAPTCHA input from the user. It provides a method to check if the entered CAPTCHA code matches the one stored in the session.
    /// </summary>
    public partial class UCImage : System.Web.UI.UserControl
    {
        public bool ValidateCaptcha()
        {
            string enteredCode = txtCaptcha.Text.Trim();
            string storedCode = Session["CaptchaCode"] as string;

            return !string.IsNullOrEmpty(storedCode) &&
                   string.Equals(enteredCode, storedCode,
                       StringComparison.OrdinalIgnoreCase);
        }
    }
}