INSERT IGNORE INTO `counseling_sessions` (`id`, `session_no`, `inquiry_id`, `student_id`, `counselor_id`, `session_date`, `session_time`, `mode`, `agenda`, `outcome`, `status`) VALUES
(1, 'COU-2026-001', 16, 1, 4, '2026-11-18', '10:00:00', 'In Person', 'Course curriculum & scholarship discussion', 'Student enrolled in B.Tech CSE.', 'Completed'),
(2, 'COU-2026-002', 17, 2, 5, '2026-11-24', '14:00:00', 'Zoom', 'MBA Finance career prospects', 'Requested fee installment plan.', 'Completed'),
(3, 'COU-2026-003', NULL, 3, 6, '2026-11-19', '11:30:00', 'Online', 'BCA lab & placement overview', 'Confirmed admission.', 'Completed'),
(4, 'COU-2026-004', NULL, 4, 4, '2026-11-20', '15:00:00', 'In Person', 'Campus tour & Data Science faculty meet', 'Enrolled with merit scholarship.', 'Completed'),
(5, 'COU-2026-005', 16, NULL, 5, '2026-11-25', '11:00:00', 'Phone', 'MCA eligibility check', 'Awaiting call.', 'Completed'),
(6, 'COU-2026-006', 17, NULL, 6, '2026-11-26', '16:00:00', 'Zoom', 'BBA Marketing specialization details', 'Scheduled with parents.', 'Completed'),
(7, 'COU-2026-007', NULL, 5, 4, '2026-11-28', '11:00:00', 'Online', 'MCA project & internship discussion', 'Scheduled.', 'Completed'),
(8, 'COU-2026-008', 16, NULL, 4, '2026-11-29', '10:30:00', 'In Person', 'Document verification & admission finalization', 'Discussion ongoing.', 'Scheduled'),
(9, 'COU-2026-009', 17, NULL, 5, '2026-11-29', '14:00:00', 'Online', 'Fee structure & scholarship review', 'Scheduled.', 'Scheduled'),
(10, 'COU-2026-010', NULL, 6, 6, '2026-11-30', '10:00:00', 'In Person', 'Campus hostel allocation meet', 'Awaiting student.', 'Scheduled'),
(11, 'COU-2026-011', 16, NULL, 4, '2026-12-02', '11:30:00', 'Zoom', 'Parent counseling on specialization selection', 'Scheduled.', 'Scheduled'),
(12, 'COU-2026-012', 17, NULL, 5, '2026-12-04', '15:00:00', 'Phone', 'Course enrollment confirmation call', 'Scheduled.', 'Scheduled');

INSERT IGNORE INTO `followups` (`id`, `inquiry_id`, `student_id`, `counselor_id`, `followup_type`, `subject`, `description`, `followup_date`, `priority`, `status`, `outcome`) VALUES
(1, 16, 1, 4, 'Phone Call', 'Document Submission', 'Follow up on graduation marksheet submission', '2026-11-22 10:00:00', 'High', 'Completed', 'Document received.'),
(2, 17, 2, 5, 'Email', 'MBA Syllabus & Brochure', 'Send MBA syllabus PDF and fee structure', '2026-11-24 11:30:00', 'Medium', 'Completed', 'Brochure emailed.'),
(3, NULL, 3, 6, 'WhatsApp', 'BCA Verification', 'Remind about document verification slot', '2026-11-26 14:00:00', 'Medium', 'Completed', 'Student acknowledged.'),
(4, 16, NULL, 4, 'Phone Call', 'Campus Visit Confirmation', 'Confirm student arrival for counseling session', '2026-11-28 16:00:00', 'High', 'Completed', 'Confirmed for Nov 29.'),
(5, 17, NULL, 5, 'WhatsApp', 'Fee Installment Reminder', 'Follow up on first installment payment link', '2026-11-29 11:00:00', 'High', 'Pending', 'Awaiting transaction.'),
(6, NULL, 4, 6, 'Phone Call', 'Parent Interaction', 'Follow up with father regarding hostel accommodation', '2026-11-29 15:30:00', 'Medium', 'Pending', NULL),
(7, 16, NULL, 4, 'Office Visit', 'ID Card Verification', 'In-person check of identity credentials', '2026-11-30 09:30:00', 'Medium', 'Pending', NULL),
(8, 17, NULL, 5, 'Email', 'Scholarship Award Letter', 'Send officially approved merit scholarship letter', '2026-12-01 12:00:00', 'Medium', 'Pending', NULL),
(9, NULL, 5, 6, 'Phone Call', 'Batch Timing Selection', 'Call student to finalize morning vs evening batch preference', '2026-12-03 14:30:00', 'Low', 'Pending', NULL);
