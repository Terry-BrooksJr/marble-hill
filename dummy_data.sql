-- ============================================================================
-- Marble Hill Association - Dummy Data SQL Script
-- PostgreSQL Compatible Format
-- ============================================================================
-- This script populates the database with realistic sample data for:
-- 1. EligibilityRequirements
-- 2. Resource
-- 3. ResourceCategory
-- 4. ResourceCategory-Resource junction table
-- ============================================================================

-- Clear existing data (optional - uncomment if needed)
-- TRUNCATE TABLE resource_finder_resourcecategory_resources CASCADE;
-- TRUNCATE TABLE resource_finder_resourcecategory CASCADE;
-- TRUNCATE TABLE resource_finder_resource CASCADE;
-- TRUNCATE TABLE resource_finder_eligibilityrequirements CASCADE;

-- ============================================================================
-- ELIGIBILITY REQUIREMENTS
-- ============================================================================

INSERT INTO resource_finder_eligibilityrequirements (
    id, name, age_min, age_max, income_limit_min, income_limit_max,
    education_level, employment_status, family_size_min, family_size_max,
    location, additional_criteria
) VALUES
(1, 'Low Income Family Housing', 18, NULL, 0, 45000.00, 'Any', 'Any', 2, NULL, '10463', 'Must be Bronx resident for at least 6 months'),
(2, 'Senior Citizen Services', 62, NULL, 0, 35000.00, 'Any', 'Any', 1, NULL, '10463', 'Must provide proof of age and residence'),
(3, 'Youth Employment Program', 16, 24, 0, 25000.00, 'High School or pursuing', 'Unemployed or Part-Time', 1, NULL, '10463', 'Must be actively seeking employment'),
(4, 'Emergency Food Assistance', NULL, NULL, 0, 50000.00, 'Any', 'Any', 1, NULL, '10463', 'No additional requirements'),
(5, 'Job Training - General', 18, 65, 0, 40000.00, 'Any', 'Unemployed or Underemployed', 1, NULL, '10463', 'Must commit to 12-week program'),
(6, 'Healthcare - Uninsured', 18, NULL, 0, 30000.00, 'Any', 'Any', 1, NULL, '10463', 'Must not have health insurance'),
(7, 'Child Care Assistance', 18, NULL, 0, 55000.00, 'Any', 'Employed Full-Time', 2, NULL, '10463', 'Must have children under age 12'),
(8, 'Adult Education', 18, NULL, 0, NULL, 'Less than High School', 'Any', 1, NULL, '10463', 'Must be committed to completing GED'),
(9, 'Veterans Services', 18, NULL, 0, NULL, 'Any', 'Any', 1, NULL, '10463', 'Must provide proof of military service'),
(10, 'Single Parent Support', 18, NULL, 0, 48000.00, 'Any', 'Any', 2, NULL, '10463', 'Must be single parent with custody'),
(11, 'Disability Services', 18, NULL, 0, NULL, 'Any', 'Disabled', 1, NULL, '10463', 'Must provide disability documentation'),
(12, 'Legal Aid Services', 18, NULL, 0, 35000.00, 'Any', 'Any', 1, NULL, '10463', 'Civil matters only, no criminal cases');

-- ============================================================================
-- RESOURCES
-- ============================================================================

INSERT INTO resource_finder_resource (
    id, name, description, street_address, street_address2, city, state,
    zip_code, phone_number, email, website, contact_person,
    monday_hours, tuesday_hours, wednesday_hours, thursday_hours,
    friday_hours, saturday_hours, sunday_hours, eligibility_requirements_id
) VALUES
(1, 'Marble Hill Family Housing Services',
    'Provides affordable housing assistance, rental subsidies, and housing counseling for low-income families in the Bronx. We work with landlords and tenants to ensure stable housing solutions.',
    '5600 Broadway', 'Suite 200', 'Bronx', 'NY', '10463',
    '(718) 555-1234', 'housing@marblehill.org', 'https://marblehill.org/housing', 'Maria Rodriguez',
    '9:00 AM - 5:00 PM', '9:00 AM - 5:00 PM', '9:00 AM - 7:00 PM',
    '9:00 AM - 5:00 PM', '9:00 AM - 4:00 PM', '10:00 AM - 2:00 PM', 'Closed', 1),

(2, 'Bronx Senior Citizen Center',
    'Comprehensive services for seniors including meals, social activities, health screenings, and benefits counseling. Transportation assistance available.',
    '5555 Riverdale Avenue', NULL, 'Bronx', 'NY', '10463',
    '(718) 555-2345', 'seniors@bronxseniors.org', 'https://bronxseniors.org', 'Eleanor Thompson',
    '8:00 AM - 4:00 PM', '8:00 AM - 4:00 PM', '8:00 AM - 4:00 PM',
    '8:00 AM - 4:00 PM', '8:00 AM - 4:00 PM', 'Closed', 'Closed', 2),

(3, 'Pathways Youth Employment Program',
    'Job training, resume building, interview preparation, and job placement services for youth ages 16-24. Paid internship opportunities available.',
    '6000 Broadway', 'Floor 3', 'Bronx', 'NY', '10463',
    '(718) 555-3456', 'youth@pathwaysbronx.org', 'https://pathwaysbronx.org', 'James Wilson',
    '10:00 AM - 6:00 PM', '10:00 AM - 6:00 PM', '10:00 AM - 6:00 PM',
    '10:00 AM - 8:00 PM', '10:00 AM - 6:00 PM', '9:00 AM - 1:00 PM', 'Closed', 3),

(4, 'Marble Hill Food Pantry',
    'Emergency food assistance providing fresh produce, canned goods, and basic necessities. No appointment needed. Serves all Bronx residents in need.',
    '5700 Broadway', NULL, 'Bronx', 'NY', '10463',
    '(718) 555-4567', 'food@marblehillpantry.org', 'https://marblehillpantry.org', 'Sarah Johnson',
    '9:00 AM - 12:00 PM', '9:00 AM - 12:00 PM', 'Closed',
    '2:00 PM - 6:00 PM', '9:00 AM - 12:00 PM', '9:00 AM - 3:00 PM', 'Closed', 4),

(5, 'Bronx Workforce Development Center',
    'Free job training programs in healthcare, IT, construction, and hospitality. Includes certification preparation and job placement assistance.',
    '6200 Broadway', 'Suite 100', 'Bronx', 'NY', '10463',
    '(718) 555-5678', 'training@bronxworkforce.org', 'https://bronxworkforce.org', 'Michael Chen',
    '8:30 AM - 5:30 PM', '8:30 AM - 5:30 PM', '8:30 AM - 7:00 PM',
    '8:30 AM - 5:30 PM', '8:30 AM - 5:30 PM', 'By Appointment', 'Closed', 5),

(6, 'Community Health Clinic of Marble Hill',
    'Free and low-cost healthcare services for uninsured residents. Services include primary care, dental, mental health, and prescription assistance.',
    '5800 Riverdale Avenue', NULL, 'Bronx', 'NY', '10463',
    '(718) 555-6789', 'clinic@mhclinic.org', 'https://mhclinic.org', 'Dr. Patricia Adams',
    '8:00 AM - 8:00 PM', '8:00 AM - 8:00 PM', '8:00 AM - 8:00 PM',
    '8:00 AM - 8:00 PM', '8:00 AM - 6:00 PM', '9:00 AM - 2:00 PM', 'Closed', 6),

(7, 'Little Learners Child Care Center',
    'Subsidized child care for working families. Licensed facility with certified teachers. Offers before/after school care and summer programs.',
    '5900 Broadway', NULL, 'Bronx', 'NY', '10463',
    '(718) 555-7890', 'info@littlelearnersbx.org', 'https://littlelearnersbx.org', 'Linda Martinez',
    '6:30 AM - 6:30 PM', '6:30 AM - 6:30 PM', '6:30 AM - 6:30 PM',
    '6:30 AM - 6:30 PM', '6:30 AM - 6:30 PM', 'Closed', 'Closed', 7),

(8, 'Bronx Adult Learning Center',
    'Free GED preparation classes, ESL programs, and adult basic education. Computer literacy and citizenship classes also available.',
    '6100 Broadway', 'Floor 2', 'Bronx', 'NY', '10463',
    '(718) 555-8901', 'learn@bronxedu.org', 'https://bronxedu.org', 'Robert Jackson',
    '9:00 AM - 9:00 PM', '9:00 AM - 9:00 PM', '9:00 AM - 9:00 PM',
    '9:00 AM - 9:00 PM', '9:00 AM - 5:00 PM', 'Closed', 'Closed', 8),

(9, 'Veterans Resource Center - Bronx',
    'Comprehensive services for veterans including benefits assistance, job placement, mental health counseling, and housing support. All veterans welcome.',
    '6300 Riverdale Avenue', 'Suite 50', 'Bronx', 'NY', '10463',
    '(718) 555-9012', 'veterans@bronxvrc.org', 'https://bronxvrc.org', 'Col. David Brown (Ret.)',
    '8:00 AM - 6:00 PM', '8:00 AM - 6:00 PM', '8:00 AM - 6:00 PM',
    '8:00 AM - 6:00 PM', '8:00 AM - 4:00 PM', '10:00 AM - 2:00 PM', 'Closed', 9),

(10, 'Single Parents Support Network',
    'Support groups, counseling, financial literacy workshops, and resource referrals for single parents. Child care provided during sessions.',
    '5650 Broadway', 'Suite 300', 'Bronx', 'NY', '10463',
    '(718) 555-0123', 'support@spsn-bronx.org', 'https://spsn-bronx.org', 'Angela Davis',
    '10:00 AM - 7:00 PM', '10:00 AM - 7:00 PM', '10:00 AM - 7:00 PM',
    '10:00 AM - 7:00 PM', '10:00 AM - 5:00 PM', '9:00 AM - 1:00 PM', 'Closed', 10),

(11, 'Bronx Disability Rights Center',
    'Advocacy, benefits counseling, accessibility assistance, and employment support for individuals with disabilities. ADA compliance assistance available.',
    '6400 Broadway', NULL, 'Bronx', 'NY', '10463',
    '(718) 555-1357', 'rights@bronxdrc.org', 'https://bronxdrc.org', 'Thomas Anderson',
    '9:00 AM - 5:00 PM', '9:00 AM - 5:00 PM', '9:00 AM - 5:00 PM',
    '9:00 AM - 5:00 PM', '9:00 AM - 5:00 PM', 'By Appointment', 'Closed', 11),

(12, 'Legal Aid Society - Marble Hill Office',
    'Free legal services for low-income residents in housing, family, and benefits matters. Walk-ins welcome on Wednesdays. Call for appointments.',
    '5750 Riverdale Avenue', 'Floor 4', 'Bronx', 'NY', '10463',
    '(718) 555-2468', 'legal@legalaidmh.org', 'https://legalaidmh.org', 'Attorney Jennifer Lee',
    '9:00 AM - 5:00 PM', '9:00 AM - 5:00 PM', '9:00 AM - 7:00 PM',
    '9:00 AM - 5:00 PM', '9:00 AM - 4:00 PM', 'Closed', 'Closed', 12),

(13, 'Meals on Wheels - Marble Hill',
    'Home-delivered meals for seniors and individuals with disabilities. Nutritious meals delivered Monday-Friday. Weekend meal packages available.',
    '5850 Broadway', NULL, 'Bronx', 'NY', '10463',
    '(718) 555-3579', 'meals@mowmh.org', 'https://mowmh.org', 'Catherine Williams',
    '7:00 AM - 2:00 PM', '7:00 AM - 2:00 PM', '7:00 AM - 2:00 PM',
    '7:00 AM - 2:00 PM', '7:00 AM - 2:00 PM', 'Closed', 'Closed', 2),

(14, 'Community Food Bank of Riverdale',
    'Large-scale food distribution center. Weekly distribution on Thursdays. Mobile food pantry serves various neighborhood locations.',
    '6500 Riverdale Avenue', NULL, 'Bronx', 'NY', '10463',
    '(718) 555-4680', 'foodbank@riverdalehelps.org', 'https://riverdalehelps.org', 'Marcus Green',
    '10:00 AM - 2:00 PM', '10:00 AM - 2:00 PM', 'Closed',
    '10:00 AM - 6:00 PM', '10:00 AM - 2:00 PM', '9:00 AM - 4:00 PM', 'Closed', 4),

(15, 'Bronx Tech Training Institute',
    'Technology training programs including coding bootcamps, IT certifications, and digital literacy. Job placement assistance with tech companies.',
    '6600 Broadway', 'Suite 500', 'Bronx', 'NY', '10463',
    '(718) 555-5791', 'tech@bronxtech.org', 'https://bronxtech.org', 'Kevin Park',
    '9:00 AM - 9:00 PM', '9:00 AM - 9:00 PM', '9:00 AM - 9:00 PM',
    '9:00 AM - 9:00 PM', '9:00 AM - 6:00 PM', '10:00 AM - 4:00 PM', 'Closed', 5);

-- ============================================================================
-- RESOURCE CATEGORIES
-- ============================================================================

INSERT INTO resource_finder_resourcecategory (id, name) VALUES
(1, 'Housing Assistance'),
(2, 'Food & Nutrition'),
(3, 'Employment & Job Training'),
(4, 'Healthcare Services'),
(5, 'Child Care & Education'),
(6, 'Senior Services'),
(7, 'Legal Services'),
(8, 'Veterans Services'),
(9, 'Disability Services'),
(10, 'Family Support'),
(11, 'Adult Education'),
(12, 'Financial Assistance');

-- ============================================================================
-- RESOURCE CATEGORY RELATIONSHIPS (Many-to-Many Junction Table)
-- ============================================================================

INSERT INTO resource_finder_resourcecategory_resources (id, resourcecategory_id, resource_id) VALUES
-- Marble Hill Family Housing Services
(1, 1, 1),   -- Housing Assistance
(2, 12, 1),  -- Financial Assistance

-- Bronx Senior Citizen Center
(3, 6, 2),   -- Senior Services
(4, 2, 2),   -- Food & Nutrition
(5, 4, 2),   -- Healthcare Services

-- Pathways Youth Employment Program
(6, 3, 3),   -- Employment & Job Training
(7, 10, 3),  -- Family Support

-- Marble Hill Food Pantry
(8, 2, 4),   -- Food & Nutrition

-- Bronx Workforce Development Center
(9, 3, 5),   -- Employment & Job Training
(10, 11, 5), -- Adult Education

-- Community Health Clinic
(11, 4, 6),  -- Healthcare Services

-- Little Learners Child Care Center
(12, 5, 7),  -- Child Care & Education
(13, 10, 7), -- Family Support

-- Bronx Adult Learning Center
(14, 11, 8), -- Adult Education
(15, 3, 8),  -- Employment & Job Training

-- Veterans Resource Center
(16, 8, 9),  -- Veterans Services
(17, 3, 9),  -- Employment & Job Training
(18, 4, 9),  -- Healthcare Services
(19, 1, 9),  -- Housing Assistance

-- Single Parents Support Network
(20, 10, 10), -- Family Support
(21, 12, 10), -- Financial Assistance

-- Bronx Disability Rights Center
(22, 9, 11),  -- Disability Services
(23, 7, 11),  -- Legal Services
(24, 3, 11),  -- Employment & Job Training

-- Legal Aid Society
(25, 7, 12),  -- Legal Services
(26, 1, 12),  -- Housing Assistance

-- Meals on Wheels
(27, 2, 13),  -- Food & Nutrition
(28, 6, 13),  -- Senior Services
(29, 9, 13),  -- Disability Services

-- Community Food Bank
(30, 2, 14),  -- Food & Nutrition
(31, 12, 14), -- Financial Assistance

-- Bronx Tech Training Institute
(32, 3, 15),  -- Employment & Job Training
(33, 11, 15); -- Adult Education

-- ============================================================================
-- RESET SEQUENCES (Important for PostgreSQL)
-- ============================================================================
-- These ensure that new records will have correct auto-increment IDs

SELECT setval('resource_finder_eligibilityrequirements_id_seq',
    (SELECT MAX(id) FROM resource_finder_eligibilityrequirements));

SELECT setval('resource_finder_resource_id_seq',
    (SELECT MAX(id) FROM resource_finder_resource));

SELECT setval('resource_finder_resourcecategory_id_seq',
    (SELECT MAX(id) FROM resource_finder_resourcecategory));

SELECT setval('resource_finder_resourcecategory_resources_id_seq',
    (SELECT MAX(id) FROM resource_finder_resourcecategory_resources));

-- ============================================================================
-- VERIFICATION QUERIES
-- ============================================================================
-- Uncomment these to verify the data was inserted correctly

-- SELECT COUNT(*) as eligibility_count FROM resource_finder_eligibilityrequirements;
-- SELECT COUNT(*) as resource_count FROM resource_finder_resource;
-- SELECT COUNT(*) as category_count FROM resource_finder_resourcecategory;
-- SELECT COUNT(*) as relationship_count FROM resource_finder_resourcecategory_resources;

-- View resources with their categories
/*
SELECT
    r.name as resource_name,
    string_agg(rc.name, ', ') as categories
FROM resource_finder_resource r
LEFT JOIN resource_finder_resourcecategory_resources rcr ON r.id = rcr.resource_id
LEFT JOIN resource_finder_resourcecategory rc ON rcr.resourcecategory_id = rc.id
GROUP BY r.id, r.name
ORDER BY r.name;
*/

-- View resources with their eligibility requirements
/*
SELECT
    r.name as resource_name,
    er.name as eligibility_name,
    er.age_min,
    er.age_max,
    er.income_limit_max
FROM resource_finder_resource r
JOIN resource_finder_eligibilityrequirements er ON r.eligibility_requirements_id = er.id
ORDER BY r.name;
*/
