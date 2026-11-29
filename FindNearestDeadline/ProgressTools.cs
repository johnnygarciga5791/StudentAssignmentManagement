using System;
using System.Linq;


namespace FindNearestDeadline
{
    /// <summary>
    /// Helper for calculating progress-related metrics such as remaining progress and completion percentage.
    /// </summary>
    public static class ProgressTools
    {
        /// <summary>
        /// Calculates the remaining progress.
        /// </summary>
        /// <param name="total">int: The total progress.</param>
        /// <param name="completed">int: The completed progress.</param>
        /// <returns>int: The remaining progress.</returns>
        public static int Remaining(int total, int completed)
        {
            CheckProgress(total, completed); // Validate the input values.
            // Calculate the remaining progress
            return total - completed;
        }


        /// <summary>
        /// Calculates the completion percentage.
        /// </summary>
        /// <param name="total">int: The total progress.</param>
        /// <param name="completed">int: The completed progress.</param>
        /// <returns>double: The completion percentage.</returns>
        public static double CompletionPercentage(int total, int completed)
        {
            CheckProgress(total, completed); // Validate the input values.
            if (total == 0)
            {
                return 0; // avoid division by zero; if total is 0, we consider completion percentage as 0.
            }
            return (double)completed / total * 100;
        }


        /// <summary>
        /// Finds the nearest upcoming due date (today counts as upcoming).
        /// </summary>
        /// <param name="dueDates">DateTime[]: due dates for the assignments.</param>
        /// <param name="currentTime">DateTime: The date to compare againsts.</param>
        /// <returns>DateTime?: the earliest date on or after today, null if none</returns>
        public static DateTime? NextDue(DateTime[] dueDates, DateTime currentTime)
        {
            // Validate input
            if (dueDates == null || dueDates.Length == 0) return null; 

            // Filter out past due dates and find next due date.
            var upcomingDate = dueDates.Where(d => d.Date >= currentTime.Date);
            return upcomingDate.Any() ? upcomingDate.Min() : (DateTime?)null; // Return the earliest future due date or null if none exist.
        }

        /// <summary>
        /// Throws if progress values are invalid.
        /// </summary>
        /// <param name="total">int: total number of assignments</param>
        /// <param name="completed">int: completed number of assignments</param>
        private static void CheckProgress(int total, int completed)
        {
            // Check if completed progress exceeds total progress.
            if (total < 0 || completed < 0 || completed > total)
            {
                throw new ArgumentException("Invalid progress values. Total and completed must be non-negative, can't exceed total.");
            }
        }

        
        
    }    
}

