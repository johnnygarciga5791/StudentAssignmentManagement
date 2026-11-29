using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.Text;

namespace StudentAssignmentManagement
{
    // NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service1" in code, svc and config file together.
    // NOTE: In order to launch WCF Test Client for testing this service, please select Service1.svc or Service1.svc.cs at the Solution Explorer and start debugging.
    public class GradeReportService : IGradeReportService
    {
        /// <summary>
        /// This service method generates a grade report based on the provided assignment scores
        /// and their corresponding weights. It calculates the average score and determines the letter grade based on the calculated average.
        /// </summary>
        /// <param name="scores"></param>
        /// <param name="weights"></param>
        /// <returns></returns>
        public string GenerateGradeReport(List<decimal> scores, List<decimal> weights)
        {
            try
            {
                GradeCalculator.GradeCalculator gradeCalculator = new GradeCalculator.GradeCalculator();

                decimal average = gradeCalculator.CalculateAverage(scores, weights);
                string letterGrade = gradeCalculator.GetLetterGrade(average);

                return $"Average: {average}, Letter Grade: {letterGrade}";

            }
            catch (Exception ex)
            {
                return $"Error: {ex.Message}";
            }
        }
    }
}
