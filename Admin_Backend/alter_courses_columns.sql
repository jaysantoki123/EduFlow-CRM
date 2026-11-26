USE `educrm`;

ALTER TABLE `courses`
  ADD COLUMN `department` VARCHAR(80) NULL AFTER `course_code`,
  ADD COLUMN `level` VARCHAR(50) NULL AFTER `department`,
  ADD COLUMN `mode` VARCHAR(50) NULL AFTER `level`,
  ADD COLUMN `total_semesters` INT NULL AFTER `duration`,
  ADD COLUMN `total_seats` INT NULL AFTER `total_semesters`,
  ADD COLUMN `tuition_fee` DECIMAL(12,2) NULL AFTER `total_seats`,
  ADD COLUMN `registration_fee` DECIMAL(12,2) NULL AFTER `tuition_fee`,
  ADD COLUMN `other_charges` DECIMAL(12,2) NULL AFTER `registration_fee`,
  ADD COLUMN `scholarship_types` VARCHAR(150) NULL AFTER `other_charges`,
  ADD COLUMN `min_qualification` VARCHAR(80) NULL AFTER `scholarship_types`,
  ADD COLUMN `min_percentage` DECIMAL(5,2) NULL AFTER `min_qualification`,
  ADD COLUMN `entrance_exam` VARCHAR(80) NULL AFTER `min_percentage`,
  ADD COLUMN `accreditation` VARCHAR(120) NULL AFTER `entrance_exam`,
  ADD COLUMN `highlights` TEXT NULL AFTER `accreditation`;
