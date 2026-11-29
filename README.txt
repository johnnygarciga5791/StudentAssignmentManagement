# Student Assignment & Grade Management System

**Live Application:**  
https://webstrarportal.fulton.asu.edu/sites/website74/Page0/Default.aspx

Starting the Application

1. Open the `StudentAssignmentManagement.sln` solution in Visual Studio.
2. Build the solution to ensure all projects and components compile successfully.
3. Set `Default.aspx` as the startup page for the Page0 project.
4. Run the application to view the welcome page in your browser.
5. Use the Member Login or Staff Login options to access the respective login pages and dashboards.

-- Project Contributions --

### Johnny Garciga

- GradeCalculator DLL Library:** Developed the class library containing methods for calculating weighted assignment averages, converting numerical grades into letter grades, calculating required scores, and generating SHA-256 password hashes. The DLL is located in the project's `bin` folder.
- GradeConverter User Control:** Developed the ASP.NET user control that converts numerical percentages into letter grades.
- GradeReportService:** Developed the WCF web service that generates grade reports using assignment scores and weights. The service is located in the `Services` folder.
- Member Authentication and Registration:** Developed the Member login and registration functionality, including credential validation, password hashing, XML-based account storage, and CAPTCHA verification.
- Member Dashboard:** Developed the Member dashboard and Member access control user control to restrict access to authenticated Members.
- Member Configuration and Data Storage:** Implemented Member authorization settings using `Web.config` and Member account storage using `Member.xml`.

### Kien Doan

- Global.asax:** Developed the application-level functionality for tracking the number of visitors who start a new session.
- Cookie Manager:** Developed the cookie functionality for saving and retrieving assignment preferences. The component is located in the `Services` folder.
- AssignmentProgressService:** Developed the ASP.NET web service for calculating remaining assignments, completion percentages, and upcoming assignment deadlines. The service is located in the `Services` folder.
- Staff Authentication and Dashboard:** Developed the Staff login functionality, Staff dashboard, role-based access control, and XML-based Staff account validation.
- Staff Configuration and Data Storage:** Implemented Staff authorization settings using `Web.config` and Staff account storage using `Staff.xml`.

Joint Contributions — Johnny Garciga and Kien Doan

- User Interface:** Designed and implemented the overall application interface, including the welcome page, navigation buttons, instructions, sample inputs, testing information, and application summary table.
- Service Directory:** Integrated the Service Directory to provide access to the project's services and their TryIt pages.
- Application Integration:** Integrated the individual components into the Student Assignment & Grade Management System and configured navigation between the main application, Member section, and Staff section.
- Documentation and Testing:** Provided application instructions, sample test cases, component descriptions, and TryIt links to demonstrate the functionality of the system.

## Application Structure

- **Page0:** Main application, welcome page, navigation, documentation, and component summary.
- **Page3:** Member login, registration, CAPTCHA, Member dashboard, and Member authorization components.
- **Page4:** Staff login, Staff dashboard, and Staff authorization components.

The application uses ASP.NET Web Forms, C#, XML-based account storage, session management, Forms Authentication, user controls, DLL libraries, and web services.
