using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentAssignmentManagement
{
    public partial class TryIt : System.Web.UI.Page
    {
        private void CallRemaining(Func<StudentGradeWeb.ProgressSvc.AssignmentProgressServiceSoapClient, string> action)
        {
            var client = new StudentGradeWeb.ProgressSvc.AssignmentProgressServiceSoapClient(); // Create a new instance of the web service client
            try { lblRemaining.Text = "Remaining Assignments: " + action(client); client.Close() ; } // Call the action and display the result, then close the client
            catch (Exception ex) { lblRemaining.Text = "Error: " + ex.Message; client.Abort(); } // Handle any exceptions and abort the client      
        }

        private void CallProgression(Func<StudentGradeWeb.ProgressSvc.AssignmentProgressServiceSoapClient, string> action)
        {
            var client = new StudentGradeWeb.ProgressSvc.AssignmentProgressServiceSoapClient(); // Create a new instance of the web service client
            try { lblProgression.Text = "Completion Percentage: " + action(client) + "%"; client.Close(); } // Call the action and display the result, then close the client
            catch (Exception ex) { lblProgression.Text = "Error: " + ex.Message; client.Abort(); } // Handle any exceptions and abort the client      
        }

        private void CallNextDue(Func<StudentGradeWeb.ProgressSvc.AssignmentProgressServiceSoapClient, string> action)
        {
            var client = new StudentGradeWeb.ProgressSvc.AssignmentProgressServiceSoapClient(); // Create a new instance of the web service client
            try { lblNearestDueDate.Text = "Next Due Dates (comma-seperated): " + action(client); client.Close(); } // Call the action and display the result, then close the client
            catch (Exception ex) { lblNearestDueDate.Text = "Error: " + ex.Message; client.Abort(); } // Handle any exceptions and abort the client      
        }

        protected void BtnCalc1_Click(object sender, EventArgs e)
        {
            CallRemaining(client => client.RemainingProgress(int.Parse(txtTotal1.Text), int.Parse(txtDone1.Text))); // Call the CalculateRemaining method of the web service with the input values
        }

        protected void BtnCalc2_Click(object sender, EventArgs e)
        {
            CallProgression(client => client.CompletionPercentage(int.Parse(txtTotal2.Text), int.Parse(txtDone2.Text))); // Call the CalculateProgression method of the web service with the input values
        }

        protected void BtnCalc3_Click(object sender, EventArgs e)
        {
            CallNextDue(client => client.NextDueDate(txtDueDate.Text, txtCurrentDate.Text)); // Call the GetNextDueDate method of the web service
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtCurrentDate.Text = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"); // Set the current date and time in the text box
            }
        }
    }
}