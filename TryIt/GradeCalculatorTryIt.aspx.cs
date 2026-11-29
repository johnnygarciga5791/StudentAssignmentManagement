using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentAssignmentManagement
{
    public partial class GradeCalculatorTryIt : System.Web.UI.Page
    {
        /// <summary>
        /// This method handles the click event for the "Calculate Average" button. It retrieves the scores and weights entered by the user,
        /// parses them into decimal values, and then calculates the weighted average using the GradeCalculator class.
        /// The result is displayed on the page. If there are any errors during parsing or calculation, an error message is displayed instead.
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void btnCalculateAverage_Click(object sender, EventArgs e)
        {

            string[] scoreStrings = txtScores.Text.Split(',');
            string[] weightStrings = txtWeights.Text.Split(',');

            List<decimal> scores = new List<decimal>();
            List<decimal> weights = new List<decimal>();

            try
            {
                foreach (string s in scoreStrings)
                {
                    if (decimal.TryParse(s.Trim(), out decimal score))
                    {
                        scores.Add(score);
                    }
                    else
                    {
                        throw new FormatException($"Invalid score format: '{s}'");
                    }
                }

                foreach (string w in weightStrings)
                {
                    if (decimal.TryParse(w.Trim(), out decimal weight))
                    {
                        weights.Add(weight);
                    }
                    else
                    {
                        throw new FormatException($"Invalid weight format: '{w}'");
                    }
                }
                GradeCalculator.GradeCalculator calculator = new GradeCalculator.GradeCalculator();
                decimal result = calculator.CalculateAverage(scores, weights);
                lblAverageResult.Text = $"The weighted average is: {result}";
            }
            catch (Exception ex)
            {
                lblAverageResult.Text = $"Error: {ex.Message}";
                return;
            }
        }
        /// <summary>
        /// This method handles the click event for the "Get Letter Grade" button. It retrieves the percentage entered by the user,
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void btnGetLetterGrade_Click(object sender, EventArgs e)
        {
            if (decimal.TryParse(txtPercentage.Text, out decimal percentage))
            {
                try
                {
                    GradeCalculator.GradeCalculator calculator = new GradeCalculator.GradeCalculator();
                    string letterGrade = calculator.GetLetterGrade(percentage);
                    lblLetterGradeResult.Text = $"The letter grade is: {letterGrade}";
                }
                catch (Exception ex)
                {
                    lblLetterGradeResult.Text = $"Error: {ex.Message}";
                }
            }
            else
            {
                lblLetterGradeResult.Text = "Error: Invalid percentage format.";
            }
        }
        /// <summary>
        /// This method handles the click event for the "Calculate Required Score" button. It retrieves the desired average, remaining weight, and current score entered by the user,
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void btnCalculateRequiredScore_Click(object sender, EventArgs e)
        {
            if (decimal.TryParse(txtDesiredGrade.Text, out decimal desiredAverage) &&
                decimal.TryParse(txtRemainingWeight.Text, out decimal weight) &&
                decimal.TryParse(txtCurrentPts.Text, out decimal currentScore))
            {
                try
                {
                    GradeCalculator.GradeCalculator calculator = new GradeCalculator.GradeCalculator();
                    decimal requiredScore = calculator.CalcRequiredScore(currentScore, weight, desiredAverage);
                    if (requiredScore == -1)
                    {
                        lblRequiredScoreResult.Text = "Your desired final grade is not achievable with the remaining coursework.";
                    }
                    else if (requiredScore == 0)
                    {
                        lblRequiredScoreResult.Text = "You have already achieved your desired final grade.";
                    }
                    else
                    {
                        lblRequiredScoreResult.Text = $"The required score is: {requiredScore:F2}%";
                    }
                }
                catch (Exception ex)
                {
                    lblRequiredScoreResult.Text = $"Error: {ex.Message}";
                }
            }
            else
            {
                lblRequiredScoreResult.Text = "Error: Invalid input format.";
            }
        }
    }
}