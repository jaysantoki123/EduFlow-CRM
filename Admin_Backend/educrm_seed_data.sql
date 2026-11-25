-- EduFlow CRM Realistic Seed Data for `educrm`
-- Safe to run on an existing `educrm` database (uses INSERT IGNORE)

USE `educrm`;

-- 1. Roles
INSERT IGNORE INTO `roles` (`id`, `role_name`) VALUES
(1, 'Admin'),
(2, 'Admission Manager'),
(3, 'Counselor');

-- 2. Users (Admin, Admission Managers, Counselors)
INSERT IGNORE INTO `users` (`id`, `role_id`, `name`, `email`, `phone`, `password`, `status`) VALUES
(1, 1, 'Admin User', 'admin@educrm.com', '+91 98765 43210', 'Admin@123', 'Active'),
(2, 2, 'Aarti Deshmukh', 'aarti.manager@educrm.com', '+91 98230 11223', 'Manager@123', 'Active'),
(3, 2, 'Vikram Malhotra', 'vikram.manager@educrm.com', '+91 98230 44556', 'Manager@123', 'Active'),
(4, 3, 'Sarah Patel', 'sarah.counselor@educrm.com', '+91 98111 22334', 'Counselor@123', 'Active'),
(5, 3, 'Rahul Gupta', 'rahul.counselor@educrm.com', '+91 98111 55667', 'Counselor@123', 'Active'),
(6, 3, 'Meera Patil', 'meera.counselor@educrm.com', '+91 98111 88990', 'Counselor@123', 'Active');

-- 3. Courses (10 realistic programs)
INSERT IGNORE INTO `courses` (`id`, `course_name`, `course_code`, `duration`, `description`, `status`) VALUES
(1, 'B.Tech Computer Science', 'CSE-BTECH-001', '4 Years', 'Undergraduate engineering program in Computer Science & Engineering.', 'Active'),
(2, 'MBA Finance', 'MBA-FIN-001', '2 Years', 'Postgraduate management program specializing in corporate finance and banking.', 'Active'),
(3, 'BCA', 'BCA-001', '3 Years', 'Bachelor of Computer Applications covering software development and databases.', 'Active'),
(4, 'MCA', 'MCA-001', '2 Years', 'Master of Computer Applications with cloud and enterprise architecture.', 'Active'),
(5, 'B.Sc Data Science', 'BSC-DS-001', '3 Years', 'Undergraduate program in statistics, machine learning, and data analytics.', 'Active'),
(6, 'BBA Marketing', 'BBA-MKT-001', '3 Years', 'Bachelor of Business Administration focused on digital marketing and branding.', 'Active'),
(7, 'M.Tech Artificial Intelligence', 'MTECH-AI-001', '2 Years', 'Postgraduate specialization in deep learning, NLP, and computer vision.', 'Active'),
(8, 'B.Com Accounting & Finance', 'BCOM-AF-001', '3 Years', 'Commerce degree with chartered accountancy and taxation modules.', 'Active'),
(9, 'B.Tech Mechanical Engineering', 'MECH-BTECH-001', '4 Years', 'Core mechanical engineering with CAD/CAM and robotics.', 'Active'),
(10, 'Diploma in Cloud Computing', 'DIP-CC-001', '1 Year', 'Intensive diploma in AWS, Azure, and DevOps practices.', 'Inactive');

-- 4. Inquiries (15 realistic student inquiries)
INSERT IGNORE INTO `inquiries` (`id`, `inquiry_no`, `first_name`, `last_name`, `email`, `phone`, `gender`, `city`, `previous_qualification`, `course_id`, `inquiry_source`, `priority`, `status`, `counselor_id`, `notes`) VALUES
(1, 'INQ-2026-001', 'Rajesh', 'Kumar', 'rajesh.kumar@example.com', '+91 98765 43210', 'Male', 'Pune', '12th Science (88%)', 1, 'Website', 'High', 'Converted', 4, 'Interested in B.Tech CSE scholarship.'),
(2, 'INQ-2026-002', 'Priya', 'Sharma', 'priya.sharma@example.com', '+91 98765 43211', 'Female', 'Mumbai', 'B.Com (79%)', 2, 'Referral', 'High', 'Qualified', 5, 'Looking for MBA Finance weekend batch.'),
(3, 'INQ-2026-003', 'Amit', 'Verma', 'amit.verma@example.com', '+91 98765 43212', 'Male', 'Delhi', '12th Commerce (82%)', 3, 'Social Media', 'Medium', 'Converted', 6, 'Strong interest in web & mobile development.'),
(4, 'INQ-2026-004', 'Sneha', 'Kapoor', 'sneha.kapoor@example.com', '+91 98765 43213', 'Female', 'Bengaluru', '12th Science (91%)', 5, 'Walk-in', 'High', 'Converted', 4, 'Visited campus with parents.'),
(5, 'INQ-2026-005', 'Rohan', 'Mehta', 'rohan.mehta@example.com', '+91 98765 43214', 'Male', 'Ahmedabad', 'BCA (76%)', 4, 'Website', 'Medium', 'Contacted', 5, 'Requested MCA syllabus brochure.'),
(6, 'INQ-2026-006', 'Ananya', 'Nair', 'ananya.nair@example.com', '+91 98765 43215', 'Female', 'Kochi', '12th Arts (84%)', 6, 'Education Fair', 'Medium', 'Qualified', 6, 'Interested in BBA Marketing.'),
(7, 'INQ-2026-007', 'Karan', 'Joshi', 'karan.joshi@example.com', '+91 98765 43216', 'Male', 'Jaipur', 'B.Tech IT (81%)', 7, 'Website', 'High', 'Converted', 4, 'Working professional seeking M.Tech AI.'),
(8, 'INQ-2026-008', 'Neha', 'Singh', 'neha.singh@example.com', '+91 98765 43217', 'Female', 'Lucknow', '12th Commerce (85%)', 8, 'Referral', 'Low', 'New', 5, 'Asked about hostel facility.'),
(9, 'INQ-2026-009', 'Siddharth', 'Rao', 'siddharth.rao@example.com', '+91 98765 43218', 'Male', 'Hyderabad', '12th Science (78%)', 9, 'Social Media', 'Medium', 'Pending', 6, 'Callback requested after 5 PM.'),
(10, 'INQ-2026-010', 'Pooja', 'Iyer', 'pooja.iyer@example.com', '+91 98765 43219', 'Female', 'Chennai', '12th Science (93%)', 1, 'Website', 'High', 'Converted', 4, 'Merit scholarship eligible.'),
(11, 'INQ-2026-011', 'Arjun', 'Bansal', 'arjun.bansal@example.com', '+91 98765 43220', 'Male', 'Chandigarh', 'BBA (74%)', 2, 'Walk-in', 'High', 'Converted', 5, 'Submitted entrance scorecard.'),
(12, 'INQ-2026-012', 'Divya', 'Kulkarni', 'divya.kulkarni@example.com', '+91 98765 43221', 'Female', 'Nagpur', '12th Science (80%)', 3, 'Education Fair', 'Medium', 'Converted', 6, 'Interested in BCA.'),
(13, 'INQ-2026-013', 'Manish', 'Tiwari', 'manish.tiwari@example.com', '+91 98765 43222', 'Male', 'Indore', 'B.Sc CS (77%)', 4, 'Website', 'Low', 'Contacted', 4, 'Sent fee structure on WhatsApp.'),
(14, 'INQ-2026-014', 'Kavya', 'Reddy', 'kavya.reddy@example.com', '+91 98765 43223', 'Female', 'Vijayawada', '12th Science (89%)', 5, 'Referral', 'High', 'Converted', 5, 'Ready for document verification.'),
(15, 'INQ-2026-015', 'Harsh', 'Vardhan', 'harsh.vardhan@example.com', '+91 98765 43224', 'Male', 'Surat', '12th Commerce (75%)', 6, 'Social Media', 'Low', 'New', 6, 'Initial inquiry received today.');

-- 5. Applications (15 realistic applications)
INSERT IGNORE INTO `applications` (`id`, `application_no`, `inquiry_id`, `course_id`, `counselor_id`, `application_date`, `status`, `remarks`) VALUES
(1, 'APP-2026-001', 1, 1, 4, '2026-11-01', 'Enrolled', 'All documents verified and fee paid.'),
(2, 'APP-2026-002', 2, 2, 5, '2026-11-02', 'Under Review', 'Awaiting graduation final marksheet.'),
(3, 'APP-2026-003', 3, 3, 6, '2026-11-03', 'Enrolled', 'Admission confirmed for Batch A.'),
(4, 'APP-2026-004', 4, 5, 4, '2026-11-04', 'Enrolled', 'Merit scholarship approved.'),
(5, 'APP-2026-005', 5, 4, 5, '2026-11-05', 'Submitted', 'Application submitted online.'),
(6, 'APP-2026-006', 6, 6, 6, '2026-11-06', 'Document Verification', 'ID proof and 12th marksheet uploaded.'),
(7, 'APP-2026-007', 7, 7, 4, '2026-11-07', 'Enrolled', 'Sponsored candidate enrolled.'),
(8, 'APP-2026-008', 8, 8, 5, '2026-11-08', 'Draft', 'Applicant filling personal details.'),
(9, 'APP-2026-009', 9, 9, 6, '2026-11-09', 'Under Review', 'Reviewing JEE scorecard.'),
(10, 'APP-2026-010', 10, 1, 4, '2026-11-10', 'Enrolled', 'Full tuition waiver granted.'),
(11, 'APP-2026-011', 11, 2, 5, '2026-11-11', 'Enrolled', 'CAT score verified.'),
(12, 'APP-2026-012', 12, 3, 6, '2026-11-12', 'Approved', 'Approved by Admission Manager.'),
(13, 'APP-2026-013', 13, 4, 4, '2026-11-13', 'Submitted', 'Pending counselor review.'),
(14, 'APP-2026-014', 14, 5, 5, '2026-11-14', 'Approved', 'Ready for fee payment.'),
(15, 'APP-2026-015', 15, 6, 6, '2026-11-15', 'Rejected', 'Minimum eligibility percentage not met.');

-- 6. Students (12 enrolled / active students)
INSERT IGNORE INTO `students` (`id`, `student_no`, `application_id`, `course_id`, `first_name`, `last_name`, `email`, `phone`, `gender`, `admission_date`, `batch_name`, `status`) VALUES
(1, 'STU-2026-101', 1, 1, 'Rajesh', 'Kumar', 'rajesh.kumar@example.com', '+91 98765 43210', 'Male', '2026-11-05', '2026-CSE-A', 'Active'),
(2, 'STU-2026-102', 3, 3, 'Amit', 'Verma', 'amit.verma@example.com', '+91 98765 43212', 'Male', '2026-11-06', '2026-BCA-A', 'Active'),
(3, 'STU-2026-103', 4, 5, 'Sneha', 'Kapoor', 'sneha.kapoor@example.com', '+91 98765 43213', 'Female', '2026-11-07', '2026-DS-A', 'Active'),
(4, 'STU-2026-104', 7, 7, 'Karan', 'Joshi', 'karan.joshi@example.com', '+91 98765 43216', 'Male', '2026-11-10', '2026-AI-A', 'Active'),
(5, 'STU-2026-105', 10, 1, 'Pooja', 'Iyer', 'pooja.iyer@example.com', '+91 98765 43219', 'Female', '2026-11-12', '2026-CSE-A', 'Active'),
(6, 'STU-2026-106', 11, 2, 'Arjun', 'Bansal', 'arjun.bansal@example.com', '+91 98765 43220', 'Male', '2026-11-14', '2026-MBA-A', 'Active'),
(7, 'STU-2026-107', 12, 3, 'Divya', 'Kulkarni', 'divya.kulkarni@example.com', '+91 98765 43221', 'Female', '2026-11-15', '2026-BCA-A', 'Active'),
(8, 'STU-2026-108', 14, 5, 'Kavya', 'Reddy', 'kavya.reddy@example.com', '+91 98765 43223', 'Female', '2026-11-16', '2026-DS-A', 'Active'),
(9, 'STU-2026-109', NULL, 2, 'Nikhil', 'Chauhan', 'nikhil.c@example.com', '+91 98765 55101', 'Male', '2026-10-15', '2026-MBA-A', 'Active'),
(10, 'STU-2026-110', NULL, 4, 'Ritu', 'Agarwal', 'ritu.a@example.com', '+91 98765 55102', 'Female', '2026-10-18', '2026-MCA-A', 'Active'),
(11, 'STU-2026-111', NULL, 8, 'Suresh', 'Menon', 'suresh.m@example.com', '+91 98765 55103', 'Male', '2025-07-01', '2025-BCOM-A', 'Graduated'),
(12, 'STU-2026-112', NULL, 9, 'Tanvi', 'Bhatt', 'tanvi.b@example.com', '+91 98765 55104', 'Female', '2026-09-10', '2026-MECH-A', 'Inactive');

-- 7. Counseling Sessions (12 sessions)
INSERT IGNORE INTO `counseling_sessions` (`id`, `session_no`, `inquiry_id`, `student_id`, `counselor_id`, `session_date`, `session_time`, `mode`, `agenda`, `outcome`, `status`) VALUES
(1, 'COU-2026-001', 1, 1, 4, '2026-11-18', '10:00:00', 'In Person', 'Course curriculum & scholarship discussion', 'Student enrolled in B.Tech CSE.', 'Completed'),
(2, 'COU-2026-002', 2, NULL, 5, '2026-11-24', '14:00:00', 'Zoom', 'MBA Finance career prospects', 'Requested fee installment plan.', 'Scheduled'),
(3, 'COU-2026-003', 3, 2, 6, '2026-11-19', '11:30:00', 'Online', 'BCA lab & placement overview', 'Confirmed admission.', 'Completed'),
(4, 'COU-2026-004', 4, 3, 4, '2026-11-20', '15:00:00', 'In Person', 'Campus tour & Data Science faculty meet', 'Enrolled with merit scholarship.', 'Completed'),
(5, 'COU-2026-005', 5, NULL, 5, '2026-11-25', '11:00:00', 'Phone', 'MCA eligibility check', 'Awaiting call.', 'Scheduled'),
(6, 'COU-2026-006', 6, NULL, 6, '2026-11-26', '16:00:00', 'Zoom', 'BBA Marketing specialization details', 'Scheduled with parents.', 'Scheduled'),
(7, 'COU-2026-007', 7, 4, 4, '2026-11-21', '17:30:00', 'Online', 'M.Tech AI weekend schedule', 'Enrolled.', 'Completed'),
(8, 'COU-2026-008', 8, NULL, 5, '2026-11-27', '12:00:00', 'Phone', 'B.Com fee & hostel info', 'Pending session.', 'Scheduled'),
(9, 'COU-2026-009', 9, NULL, 6, '2026-11-22', '10:30:00', 'In Person', 'Mechanical workshop visit', 'Student did not attend.', 'No Show'),
(10, 'COU-2026-010', 10, 5, 4, '2026-11-22', '13:00:00', 'In Person', 'Merit scholarship documentation', 'Completed & enrolled.', 'Completed'),
(11, 'COU-2026-011', 11, 6, 5, '2026-11-23', '15:30:00', 'Zoom', 'MBA interview preparation', 'Passed interview.', 'Completed'),
(12, 'COU-2026-012', 13, NULL, 4, '2026-11-28', '11:00:00', 'Online', 'MCA project & internship discussion', 'Scheduled.', 'Scheduled');

-- 8. Follow-ups (15 follow-ups)
INSERT IGNORE INTO `followups` (`id`, `inquiry_id`, `student_id`, `counselor_id`, `followup_type`, `subject`, `description`, `followup_date`, `priority`, `status`, `outcome`) VALUES
(1, 2, NULL, 5, 'Phone Call', 'MBA Finance', 'Follow up on graduation marksheet upload', '2026-11-25 15:00:00', 'High', 'Pending', NULL),
(2, 5, NULL, 5, 'Email', 'MCA Brochure', 'Send MCA fee structure and syllabus PDF', '2026-11-25 11:00:00', 'Medium', 'Completed', 'Brochure sent via email.'),
(3, 6, NULL, 6, 'WhatsApp', 'BBA Marketing', 'Remind about document verification slot', '2026-11-26 10:30:00', 'Medium', 'Pending', NULL),
(4, 8, NULL, 5, 'Phone Call', 'B.Com Hostel', 'Share hostel fee details with parent', '2026-11-26 14:00:00', 'Low', 'Pending', NULL),
(5, 9, NULL, 6, 'Phone Call', 'B.Tech Mechanical', 'Reschedule missed campus visit', '2026-11-25 17:00:00', 'High', 'Pending', NULL),
(6, 13, NULL, 4, 'WhatsApp', 'MCA Inquiry', 'Check if ready for online counseling', '2026-11-27 12:00:00', 'Medium', 'Pending', NULL),
(7, 15, NULL, 6, 'Email', 'BBA Eligibility', 'Inform about alternative diploma options', '2026-11-24 16:00:00', 'Low', 'Completed', 'Email sent.'),
(8, 1, 1, 4, 'Office Visit', 'Orientation', 'Collect original migration certificate', '2026-11-28 10:00:00', 'Medium', 'Pending', NULL),
(9, 3, 2, 6, 'Phone Call', 'ID Card', 'Confirm student ID card pickup', '2026-11-20 11:00:00', 'Low', 'Completed', 'Picked up.'),
(10, 4, 3, 4, 'Email', 'Scholarship', 'Send merit scholarship confirmation letter', '2026-11-21 09:30:00', 'High', 'Completed', 'Confirmed.'),
(11, 11, 6, 5, 'Meeting', 'MBA Batch', 'Batch orientation briefing', '2026-11-29 11:00:00', 'Medium', 'Pending', NULL),
(12, 12, 7, 6, 'Phone Call', 'Fee Receipt', 'Confirm second installment schedule', '2026-11-30 15:00:00', 'Medium', 'Pending', NULL),
(13, 14, 8, 5, 'WhatsApp', 'B.Sc Data Science', 'Remind to pay admission confirmation fee', '2026-11-25 16:30:00', 'High', 'Pending', NULL),
(14, 7, 4, 4, 'Email', 'M.Tech AI', 'Share LMS login credentials', '2026-11-22 10:00:00', 'Medium', 'Completed', 'Credentials delivered.'),
(15, 10, 5, 4, 'Phone Call', 'Hostel Allotment', 'Confirm room allotment for B.Tech CSE', '2026-11-27 13:00:00', 'Medium', 'Pending', NULL);

-- 9. Documents for Applications
INSERT IGNORE INTO `documents` (`id`, `application_id`, `document_name`, `file_path`, `verification_status`, `verified_by`, `remarks`) VALUES
(1, 1, '12th Marksheet', '/uploads/docs/app1_12th.pdf', 'Verified', 2, 'Verified against original.'),
(2, 1, 'Aadhaar ID Proof', '/uploads/docs/app1_id.pdf', 'Verified', 2, 'Clear scan.'),
(3, 2, 'Graduation Marksheet', '/uploads/docs/app2_grad.pdf', 'Pending', NULL, 'Awaiting final semester copy.'),
(4, 3, '12th Marksheet', '/uploads/docs/app3_12th.pdf', 'Verified', 3, 'Verified.'),
(5, 4, '12th Marksheet', '/uploads/docs/app4_12th.pdf', 'Verified', 2, '91% verified.'),
(6, 6, '12th Marksheet', '/uploads/docs/app6_12th.pdf', 'Pending', NULL, 'In verification queue.');
