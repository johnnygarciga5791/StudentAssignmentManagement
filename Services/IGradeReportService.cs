using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.Text;

namespace StudentAssignmentManagement
{
    [ServiceContract]
    public interface IGradeReportService
    {
        /// <summary>
        ///  generates garde report using assignmeny scoires & weights
        /// </summary>
        /// <param name="scores"></param>
        /// <param name="weights"></param>
        /// <returns></returns>
        [OperationContract]
        string GenerateGradeReport(List<decimal> scores, List<decimal> weights);
    }
}
