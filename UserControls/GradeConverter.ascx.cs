using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentAssignmentManagement
{
    /// <summary>
    /// provides a user control for converting a numeric grade percentage to a letter grade. This uses GradeCalculator DLL.
    /// </summary>
    public partial class GradeConverter : System.Web.UI.UserControl
    {
        protected void btnConvertGrade_Click(object sender, EventArgs e)
        {
            if (decimal.TryParse(txtGradePercentage.Text, out decimal percentage))
            {
                try
                {
                    GradeCalculator.GradeCalculator calculator = new GradeCalculator.GradeCalculator(); // Create an instance of the GradeCalculator class
                    string letterGrade = calculator.GetLetterGrade(percentage); // Call the GetLetterGrade method to convert the percentage to a letter grade
                    lblGradeResult.Text = $"The letter grade is: {letterGrade}"; // Display the result in the label
                }
                catch (Exception ex)
                {
                    lblGradeResult.Text = $"Error: {ex.Message}"; // Display any exceptions that occur during the conversion process
                }
            }
            else
            {
                lblGradeResult.Text = "Error: Invalid percentage format."; // Display an error message if the input is not a valid decimal number
            }
        }
    }
}