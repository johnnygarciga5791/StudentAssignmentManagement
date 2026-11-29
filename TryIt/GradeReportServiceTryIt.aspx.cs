using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.ServiceModel;

namespace StudentAssignmentManagement
{
    public partial class GradeReportServiceTryIt : System.Web.UI.Page
    {
        /// <summary>
        /// this generates grade report based on the scores and weights provided by the user.
        /// It creates a WCF client to call the GenerateGradeReport method of the GradeReportService and displays the result on the web page.
        /// </summary>
        /// <param name="sender">The button that triggered the event</param>
        /// <param name="e">The event arguments</param>
        protected void btnGenerateReport_Click(object sender, EventArgs e)
        {

            try
            {
                List<decimal> scores =txtScores.Text.Split(',').Select(x => decimal.Parse(x.Trim())).ToList();
                List<decimal> weights = txtWeights.Text.Split(',').Select(x => decimal.Parse(x.Trim())).ToList();

                BasicHttpBinding binding = new BasicHttpBinding();
                binding.Security.Mode = BasicHttpSecurityMode.None; // Use HTTP for communication

                EndpointAddress address = new EndpointAddress("http://webstrarportal-env.eba-uzcvm8rb.us-west-2.elasticbeanstalk.com/sites/website74/Page1/GradeReportService.svc");
                ChannelFactory<IGradeReportService> factory = new ChannelFactory<IGradeReportService>(binding, address);

                IGradeReportService service = factory.CreateChannel();

                string report = service.GenerateGradeReport(scores, weights);

                lblReportResult.Text = report;

                ((IClientChannel)service).Close();
                factory.Close();
            }
            catch (Exception ex)
            {
                lblReportResult.Text = $"Error: {ex.Message}";
            }
        }   


    }
}