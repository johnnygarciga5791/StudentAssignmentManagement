using System;
using System.Web.Services;
using FindNearestDeadline;

namespace AssignmentProgressService
{
    /// <summary>
    /// Made by Kien Trung Doan
    /// Summary description for AssignmentProgressService
    /// </summary>
    [WebService(Namespace = "https://github.com/jgarciga/StudentAssignmentManagement/AssignmentProgressService")] // Updated namespace to reflect the GitHub repository and service name - Shared with my team
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    // [System.Web.Script.Services.ScriptService]
    public class AssignmentProgressService : System.Web.Services.WebService
    {

        /// <summary>
        /// Report back the remaining progress for a given total and completed progress.
        /// </summary>
        /// <param name="total">int: The total progress</param>
        /// <param name="completed">int: The completed progress</param>
        /// <returns>string: The remaining progress or an error message</returns>
        [WebMethod]
        public string RemainingProgress(int total, int completed)
        {
            try
            {
                return ProgressTools.Remaining(total, completed).ToString();
            }
            catch (ArgumentException ex)
            {
                return "Error: " + ex.Message; // Return the error message to the client
            }
        }


        /// <summary>
        /// Display the completion percentage.
        /// </summary>
        /// <param name="total">int: The total progress</param>
        /// <param name="completed">int: The completed progress</param>
        /// <returns>string: The completion percentage or an error message</returns>
        [WebMethod]
        public string CompletionPercentage(int total, int completed)
        {
            try
            {
                return ProgressTools.CompletionPercentage(total, completed).ToString("F1");
            }
            catch (ArgumentException ex)
            {
                // Log the error or handle it as needed
                return "Error: " + ex.Message; // Indicate an error occurred
            }
        }



        /// <summary>
        /// Returns the next due date from a list of due dates, given the current time.
        /// </summary>
        /// <param name="dueDates">string: A comma-separated list of due dates in yyyy-MM-dd format</param>
        /// <param name="currentTime">string: The current time in yyyy-MM-dd HH:mm:ss format</param>
        /// <returns>string: The next due date or an error message</returns>
        [WebMethod]
        public string NextDueDate(string dueDates, string currentTime)
        {
            // Parse today value.
            DateTime today;
            if (!DateTime.TryParse(currentTime, out today))
            {
                return "Error: Invalid current time format";
            }

            // If its null or empty, return no upcoming due dates.
            if (string.IsNullOrWhiteSpace(dueDates)) return "Error: due dates are required.";

            // Parse the comma-separated due dates into a DateTime array.
            string[] parts = dueDates.Split(',');
            DateTime[] dueDateArray = new DateTime[parts.Length];
            for (int i = 0; i < parts.Length; i++)
            {
                if (!DateTime.TryParse(parts[i].Trim(), out dueDateArray[i]))
                {
                    return "Error: Invalid due date '" + parts[i].Trim() + "'.";
                }
            }

            // Ask the Dynamic Linked Library to find the next due date.
            DateTime? next = ProgressTools.NextDue(dueDateArray, today);
            return next.HasValue ? next.Value.ToString("yyyy-MM-dd") : "No upcoming due dates.";
        }
    }
}
