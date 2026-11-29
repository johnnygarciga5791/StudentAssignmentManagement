using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;

namespace GradeCalculator
{
    public class GradeCalculator
    {
        /// <summary>
        /// This section of the code is responsible for calculating the weighted average of a list of scores based on their corresponding weights. It takes two lists as input:
        /// one for scores and one for weights. The method first checks for null values and ensures that both lists have the same number of elements. It then calculates the total weighted score and the sum of weights,
        /// ensuring that the weights sum to 100. If any validation fails, appropriate exceptions are thrown. Finally, it returns the calculated weighted average.
        /// </summary>
        /// <param name="scores"></param>
        /// <param name="weights"></param>
        /// <returns></returns>
        /// <exception cref="ArgumentNullException"></exception>
        /// <exception cref="ArgumentException"></exception>
        public decimal CalculateAverage(List<decimal> scores, List<decimal> weights)
        {
            if (scores == null || weights == null)
                throw new ArgumentNullException("Scores and weights cannot be null");

            if (scores.Count != weights.Count)
                throw new ArgumentException("Scores and weights must have the same number of elements");

            decimal total = 0;
            decimal weightSum = 0;

            if (scores.Count == 0)
                throw new ArgumentException("Scores and weights lists cannot be empty");

            for (int i = 0; i < scores.Count; i++)
            {
                if (scores[i] < 0 || weights[i] < 0 || scores[i] > 100 || weights[i] > 100)
                    throw new ArgumentException("Scores and weights must be between 0 and 100");

                total += scores[i] * weights[i];
                weightSum += weights[i];


            }

            if (weightSum != 100)
            {
                throw new ArgumentException("Weight sum must equal 100");
            }

            return total / weightSum;
        }
        /// <summary>
        /// This part lets you get the letter grade based on the percentage score.
        /// It takes a decimal percentage as input and checks if it is within the valid range of 0 to 100. 
        /// If the percentage is out of range, it throws an ArgumentOutOfRangeException.
        /// </summary>
        /// <param name="percentage"></param>
        /// <returns></returns>
        /// <exception cref="ArgumentOutOfRangeException"></exception>
        public string GetLetterGrade(decimal percentage)
        {
            if (percentage < 0 || percentage > 100)
                throw new ArgumentOutOfRangeException("Percentage must be between 0 and 100");
            percentage = Math.Round(percentage, 1);

            if (percentage >= 96.5m)
                return "A+";
            else if (percentage >= 92.5m)
                return "A";
            else if (percentage >= 89.5m)
                return "A-";
            else if (percentage >= 86.5m)
                return "B+";
            else if (percentage >= 82.5m)
                return "B";
            else if (percentage >= 79.5m)
                return "B-";
            else if (percentage >= 75.5m)
                return "C+";
            else if (percentage >= 69.5m)
                return "C";
            else if (percentage >= 59.4m)
                return "D";
            else
                return "E";
        }
        /// <summary>
        /// This final part here calculates the required score needed on remaining assessments to achieve a desired final grade.
        /// </summary>
        /// <param name="currentPts"></param>
        /// <param name="remainingWeight"></param>
        /// <param name="desiredGrade"></param>
        /// <returns></returns>
        /// <exception cref="ArgumentOutOfRangeException"></exception>
        public decimal CalcRequiredScore(decimal currentPts, decimal remainingWeight, decimal desiredGrade)
        {
            if (remainingWeight <= 0 || remainingWeight > 100)
                throw new ArgumentOutOfRangeException("Remaining weight must be between 0 and 100");
            if (desiredGrade < 0 || desiredGrade > 100)
                throw new ArgumentOutOfRangeException("Desired grade must be between 0 and 100");
            if (currentPts < 0 || currentPts > 100)
                throw new ArgumentOutOfRangeException("Current points must be between 0 and 100");
            decimal requiredScore = (desiredGrade - currentPts * (1 - remainingWeight / 100)) / (remainingWeight / 100);
            if (requiredScore < 0)
                return 0; // No additional points needed
            else if (requiredScore > 100)
                return -1; // Impossible to achieve desired grade
            else
                return requiredScore;
        }
        /// <summary>
        /// This Lets a password to be created
        /// </summary>
        /// <param name="password"></param>
        /// <returns></returns>
        public static string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = Encoding.UTF8.GetBytes(password);
                byte[] hash = sha256.ComputeHash(bytes);
                return Convert.ToBase64String(hash);
            }
        }
    }
}
