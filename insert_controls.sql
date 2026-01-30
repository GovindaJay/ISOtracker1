-- SQL script to create control_status table and insert all controls from controls.ts
-- This will create the table structure and populate it with all control data

-- Create the control_status table
CREATE TABLE IF NOT EXISTS control_status (
    id SERIAL PRIMARY KEY,
    slug VARCHAR(255) UNIQUE NOT NULL,
    title VARCHAR(500),
    drata_control_no VARCHAR(255),
    description TEXT,
    additional_info TEXT,
    current_status TEXT,
    next_steps TEXT,
    readiness INTEGER DEFAULT 1,
    updated_at TIMESTAMP DEFAULT NOW(),
    updated_by UUID
);

-- Create index on slug for faster lookups
CREATE INDEX IF NOT EXISTS idx_control_status_slug ON control_status(slug);

-- Insert all controls into the table
INSERT INTO control_status (slug, title, drata_control_no, description, additional_info, current_status, next_steps, readiness, updated_at) VALUES
-- Network & System Security Controls
('automatic-security-updates', 'Automatic Security Updates', NULL, NULL, '', '', '', 1, NOW()),
('test-data', 'Test Data', NULL, NULL, '', '', '', 1, NOW()),
('baseline-configuration-hardening', 'Baseline Configuration and Hardening Standards', NULL, NULL, '', '', '', 1, NOW()),
('automated-security-updates', 'Automated Security Updates', NULL, NULL, '', '', '', 1, NOW()),
('testing-of-changes', 'Testing of Changes', NULL, NULL, '', '', '', 1, NOW()),
('change-releases-approved', 'Change Releases Approved', NULL, NULL, '', '', '', 1, NOW()),
('asset-management-policy', 'Asset Management Policy', NULL, NULL, '', '', '', 1, NOW()),
('network-diagram', 'Network Diagram', NULL, NULL, '', '', '', 1, NOW()),
('cloud-resources-availability', 'Cloud Resources Availability', NULL, NULL, '', '', '', 1, NOW()),
('production-components-change-control', 'Production Components Change Control Procedures', NULL, NULL, '', '', '', 1, NOW()),
('software-development-policies', 'Software Development Policies', NULL, NULL, '', '', '', 1, NOW()),
('need-to-know-principle', 'Need-to-Know Principle', NULL, NULL, '', '', '', 1, NOW()),
('periodic-security-training', 'Periodic Security Training', NULL, NULL, '', '', '', 1, NOW()),
('version-control-system', 'Version Control System', NULL, NULL, '', '', '', 1, NOW()),
('audit-logging', 'Audit Logging', NULL, NULL, '', '', '', 1, NOW()),
('audit-trail-invalid-access-attempts', 'Audit Trail for Invalid Access Attempts', NULL, NULL, '', '', '', 1, NOW()),
('audit-trail-system-level-object-changes', 'Audit Trail of System-Level Object Changes', NULL, NULL, '', '', '', 1, NOW()),
('clock-synchronization', 'Clock Synchronization', NULL, NULL, '', '', '', 1, NOW()),
('time-related-system-parameters', 'Time-related System Parameters', NULL, NULL, '', '', '', 1, NOW()),
('time-server-peering', 'Time Server Peering', NULL, NULL, '', '', '', 1, NOW()),
('system-time-source', 'System Time Source', NULL, NULL, '', '', '', 1, NOW()),
('policies-procedures-logging', 'Policies and Procedures for Logging', NULL, NULL, '', '', '', 1, NOW()),
('change-detection-mechanism', 'Change Detection Mechanism', NULL, NULL, '', '', '', 1, NOW()),
('change-review-process', 'Change Review Process', NULL, NULL, '', '', '', 1, NOW()),
('automated-updates-devices', 'Automated Updates on Devices', NULL, NULL, '', '', '', 1, NOW()),
('change-management-policy', 'Change Management Policy', NULL, NULL, '', '', '', 1, NOW()),
('network-security-policy', 'Network Security Policy', NULL, NULL, '', '', '', 1, NOW()),
('redundancy-processing', 'Redundancy of Processing', NULL, NULL, '', '', '', 1, NOW()),
('separate-environments', 'Separate Environments', NULL, NULL, '', '', '', 1, NOW()),
('software-third-party-libraries-inventory', 'Software and Third Party Libraries Inventory', NULL, NULL, '', '', '', 1, NOW()),
('access-remote-server-admin-ports', 'Access to Remote Server Administration Ports Restricted', NULL, NULL, '', '', '', 1, NOW()),
('logging-monitoring-policy', 'Logging and Monitoring Policy', NULL, NULL, '', '', '', 1, NOW()),
('segmentation-networks', 'Segmentation of Networks', NULL, NULL, '', '', '', 1, NOW()),
('restricted-public-access', 'Restricted Public Access', NULL, NULL, '', '', '', 1, NOW()),
('critical-change-management', 'Critical Change Management', NULL, NULL, '', '', '', 1, NOW()),
('control-audit-activities', 'Control of Audit Activities', NULL, NULL, '', '', '', 1, NOW()),
('secure-login-procedures', 'Secure Login Procedures', NULL, NULL, '', '', '', 1, NOW()),
('cloud-storage-lifecycle', 'Cloud Storage Lifecycle', NULL, NULL, '', '', '', 1, NOW()),
('supported-system-components', 'Supported System Components', NULL, NULL, '', '', '', 1, NOW()),
('logging-system', 'Logging System', NULL, NULL, '', '', '', 1, NOW()),
('network-security-controls', 'Network Security Controls', NULL, NULL, '', '', '', 1, NOW()),
('system-monitoring', 'System Monitoring', NULL, NULL, '', '', '', 1, NOW()),
('threat-detection-system', 'Threat Detection System', NULL, NULL, '', '', '', 1, NOW()),
('web-application-firewall', 'Web Application Firewall', NULL, NULL, '', '', '', 1, NOW()),
('intrusion-detection-prevention', 'Intrusion Detection/Prevention System', NULL, NULL, '', '', '', 1, NOW()),
('autoscaling', 'Autoscaling', NULL, NULL, '', '', '', 1, NOW()),

-- Access Control & Identity Management Controls
('periodic-access-reviews', 'Periodic Access Reviews', NULL, NULL, '', '', '', 1, NOW()),
('audit-logs-data-points', 'Audit Logs Data Points', NULL, NULL, '', '', '', 1, NOW()),
('audit-trail-privileged-access', 'Audit Trail for Privileged Access', NULL, NULL, '', '', '', 1, NOW()),
('audit-trail-files-protected', 'Audit Trail Files Protected', NULL, NULL, '', '', '', 1, NOW()),
('shared-account-management', 'Shared Account Management', NULL, NULL, '', '', '', 1, NOW()),
('utility-programs-management', 'Management of Utility Programs', NULL, NULL, '', '', '', 1, NOW()),
('mobile-device-management', 'Mobile Device Management Software', NULL, NULL, '', '', '', 1, NOW()),
('privileged-access-restricted', 'Privileged Access Restricted', NULL, NULL, '', '', '', 1, NOW()),
('production-changes-restricted', 'Production Changes Restricted', NULL, NULL, '', '', '', 1, NOW()),
('session-termination', 'Session Termination', NULL, NULL, '', '', '', 1, NOW()),
('password-policy-configuration', 'Password Policy and Configuration', NULL, NULL, '', '', '', 1, NOW()),
('access-provisioning', 'Access Provisioning', NULL, NULL, '', '', '', 1, NOW()),
('unique-user-ids', 'Unique User IDs', NULL, NULL, '', '', '', 1, NOW()),
('principle-least-privilege', 'Principle of Least Privilege', NULL, NULL, '', '', '', 1, NOW()),
('root-infrastructure-monitored', 'Root Infrastructure Account Monitored', NULL, NULL, '', '', '', 1, NOW()),

-- Authentication & Cryptography Controls
('encryption-policy', 'Encryption Policy', NULL, NULL, '', '', '', 1, NOW()),
('key-storage-locations-limited', 'Key Storage Locations Limited', NULL, NULL, '', '', '', 1, NOW()),
('strong-key-generation', 'Strong Key Generation Policies and Procedures', NULL, NULL, '', '', '', 1, NOW()),
('key-and-certificate-validation', 'Key and Certificate Validation', NULL, NULL, '', '', '', 1, NOW()),
('auth-best-practices-communication', 'Communication of Authentication Best Practices', NULL, NULL, '', '', '', 1, NOW()),
('audit-trail-iam-changes', 'Audit Trail for Identification and Authentication Mechanism Changes', NULL, NULL, '', '', '', 1, NOW()),
('hard-disk-encryption', 'Hard-Disk Encryption', NULL, NULL, '', '', '', 1, NOW()),
('encryption-at-rest', 'Encryption at Rest', NULL, NULL, '', '', '', 1, NOW()),
('encryption-in-transit', 'Encryption in Transit', NULL, NULL, '', '', '', 1, NOW()),
('obscured-auth-feedback', 'Obscured Authentication Feedback', NULL, NULL, '', '', '', 1, NOW()),
('secure-development-process', 'Secure Development Process', NULL, NULL, '', '', '', 1, NOW()),
('multi-factor-authentication', 'Multi-Factor Authentication', NULL, NULL, '', '', '', 1, NOW()),
('system-accounts-credentials', 'Credentials for System Accounts Not Hard-Coded', NULL, NULL, '', '', '', 1, NOW()),
('cryptographic-key-rotation', 'Cryptographic Key Rotation', NULL, NULL, '', '', '', 1, NOW()),
('encrypted-remote-production-access', 'Encrypted Remote Production Access', NULL, NULL, '', '', '', 1, NOW()),

-- Backup & Recovery Controls
('backup-policy', 'Backup Policy', NULL, NULL, '', '', '', 1, NOW()),
('data-backups', 'Data Backups', NULL, NULL, '', '', '', 1, NOW()),
('storage-bucket-versioning', 'Storage Bucket Versioning', NULL, NULL, '', '', '', 1, NOW()),

-- Data Protection & Privacy Controls
('customer-data-deletion', 'Customer Data Deletion Upon Termination', NULL, NULL, '', '', '', 1, NOW()),
('disposal-sensitive-data-paper', 'Disposal of Sensitive Data on Paper', NULL, NULL, '', '', '', 1, NOW()),
('disposal-sensitive-data-hardware', 'Disposal of Sensitive Data on Hardware', NULL, NULL, '', '', '', 1, NOW()),
('information-disposal-procedures', 'Procedures for Information Disposal', NULL, NULL, '', '', '', 1, NOW()),
('data-de-identification', 'Data De-identification', NULL, NULL, '', '', '', 1, NOW()),
('data-secure-disposal', 'Data Secure Disposal', NULL, NULL, '', '', '', 1, NOW()),
('load-balancer', 'Load Balancer', NULL, NULL, '', '', '', 1, NOW()),

-- GRC Controls
('risk-assessment-policy', 'Risk Assessment Policy', NULL, NULL, '', '', '', 1, NOW()),
('periodic-risk-assessment', 'Periodic Risk Assessment', NULL, NULL, '', '', '', 1, NOW()),
('management-system-scope', 'Management System Scope', NULL, NULL, '', '', '', 1, NOW()),
('statement-of-applicability', 'Statement of Applicability', NULL, NULL, '', '', '', 1, NOW()),
('risk-treatment-plan', 'Risk Treatment Plan', NULL, NULL, '', '', '', 1, NOW()),
('management-system-objectives', 'Management System Objectives', NULL, NULL, '', '', '', 1, NOW()),
('measurement-monitoring-plan', 'Measurement and Monitoring Plan', NULL, NULL, '', '', '', 1, NOW()),
('record-management-control', 'Record Management and Control', NULL, NULL, '', '', '', 1, NOW()),
('competence-records', 'Competence Records', NULL, NULL, '', '', '', 1, NOW()),
('expectations-interested-parties', 'Expectations of Interested Parties', NULL, NULL, '', '', '', 1, NOW()),

-- Malware & Vulnerability Management Controls
('data-classification-policy', 'Data Classification Policy', NULL, NULL, '', '', '', 1, NOW()),
('vulnerability-scans', 'Vulnerability Scans', NULL, NULL, '', '', '', 1, NOW()),
('penetration-tests', 'Penetration Tests', NULL, NULL, '', '', '', 1, NOW()),
('antimalware-capabilities-updates', 'Anti-Malware Capabilities and Automatic Updates', NULL, NULL, '', '', '', 1, NOW()),
('antimalware-tools-behavior', 'Anti-Malware Tools Behavior', NULL, NULL, '', '', '', 1, NOW()),
('secure-code-development-training', 'Secure Code Development Training', NULL, NULL, '', '', '', 1, NOW()),
('antimalware-software-devices', 'Antimalware Software on Devices', NULL, NULL, '', '', '', 1, NOW()),
('static-application-security-testing', 'Static Application Security Testing', NULL, NULL, '', '', '', 1, NOW()),
('web-filtering', 'Web Filtering', NULL, NULL, '', '', '', 1, NOW()),
('software-composition-analysis', 'Software Composition Analysis', NULL, NULL, '', '', '', 1, NOW()),

-- Monitoring & Logging Controls
('data-loss-prevention', 'Data Loss Prevention (DLP) Mechanisms', NULL, NULL, '', '', '', 1, NOW()),
('vulnerability-management-policy', 'Vulnerability Management Policy', NULL, NULL, '', '', '', 1, NOW()),
('limited-access-audit-trails', 'Limited Access to Audit Trails', NULL, NULL, '', '', '', 1, NOW()),
('audit-log-retention-period', 'Audit Log Retention Period', NULL, NULL, '', '', '', 1, NOW()),
('restrictions-software-installation', 'Restrictions on Software Installation and Execution', NULL, NULL, '', '', '', 1, NOW()),
('automated-audit-log-reviews', 'Automated Mechanisms for Audit Log Reviews', NULL, NULL, '', '', '', 1, NOW()),
('monitoring-processing-capacity', 'Monitoring Processing Capacity and Usage', NULL, NULL, '', '', '', 1, NOW()),
('backup-monitoring', 'Backup Monitoring', NULL, NULL, '', '', '', 1, NOW()),

-- Organizational Controls
('access-control-policy', 'Access Control Policy', NULL, NULL, '', '', '', 1, NOW()),
('data-retention-policy', 'Data Retention Policy', NULL, NULL, '', '', '', 1, NOW()),
('clean-desk-clear-screen', 'Clean Desk and Clear Screen Policies and Procedures', NULL, NULL, '', '', '', 1, NOW()),
('notice-acknowledgement-privacy', 'Notice and Acknowledgement of Privacy Practices', NULL, NULL, '', '', '', 1, NOW()),
('periodic-review-privacy-policy', 'Periodic Review of Privacy Policy', NULL, NULL, '', '', '', 1, NOW()),
('information-security-policies', 'Information Security Policies', NULL, NULL, '', '', '', 1, NOW()),
('privacy-security-third-party', 'Privacy and Security Requirements in Third-Party Agreements', NULL, NULL, '', '', '', 1, NOW()),
('notification-incidents-breaches', 'Notification of Incidents or Breaches', NULL, NULL, '', '', '', 1, NOW()),
('organizational-chart', 'Organizational Chart', NULL, NULL, '', '', '', 1, NOW()),
('incident-response-test', 'Incident Response Test', NULL, NULL, '', '', '', 1, NOW()),
('incident-response-plan', 'Incident Response Plan', NULL, NULL, '', '', '', 1, NOW()),
('continuous-control-monitoring', 'Continuous Control Monitoring', NULL, NULL, '', '', '', 1, NOW()),
('legal-requirements', 'Legal Requirements', NULL, NULL, '', '', '', 1, NOW()),
('management-system-review', 'Management System Management Review', NULL, NULL, '', '', '', 1, NOW()),
('periodic-independent-assessments', 'Periodic Independent Assessments', NULL, NULL, '', '', '', 1, NOW()),
('business-continuity-plan', 'Business Continuity Plan', NULL, NULL, '', '', '', 1, NOW()),
('business-impact-analysis', 'Business Impact Analysis', NULL, NULL, '', '', '', 1, NOW()),
('vendor-management-policy', 'Vendor Management Policy', NULL, NULL, '', '', '', 1, NOW()),
('documented-operating-procedures', 'Documented Operating Procedures', NULL, NULL, '', '', '', 1, NOW()),
('employment-terms-conditions', 'Employment Terms & Conditions', NULL, NULL, '', '', '', 1, NOW()),
('communications-plan', 'Communications Plan', NULL, NULL, '', '', '', 1, NOW()),
('secure-information-transfer', 'Secure Information Transfer', NULL, NULL, '', '', '', 1, NOW()),
('management-system-plan', 'Management System Plan', NULL, NULL, '', '', '', 1, NOW()),
('threat-intelligence', 'Threat Intelligence', NULL, NULL, '', '', '', 1, NOW()),
('communication-advisories-groups', 'Communication with Advisories and Special Interest Groups', NULL, NULL, '', '', '', 1, NOW()),
('asset-inventory', 'Asset Inventory', NULL, NULL, '', '', '', 1, NOW()),
('vendor-default-accounts', 'Vendor Default Accounts Disabled, Removed or Changed', NULL, NULL, '', '', '', 1, NOW()),
('disaster-recovery-plan', 'Disaster Recovery Plan', NULL, NULL, '', '', '', 1, NOW()),
('bcp-dr-tests', 'BCP/DR Tests', NULL, NULL, '', '', '', 1, NOW()),
('security-events-tracked', 'Security Events Tracked and Evaluated', NULL, NULL, '', '', '', 1, NOW()),
('incident-response-team', 'Incident Response Team', NULL, NULL, '', '', '', 1, NOW()),
('incident-response-lessons-learned', 'Incident Response Lessons Learned Documented', NULL, NULL, '', '', '', 1, NOW()),
('security-policies', 'Security Policies', NULL, NULL, '', '', '', 1, NOW()),
('periodic-policy-reviews', 'Periodic Policy Reviews', NULL, NULL, '', '', '', 1, NOW()),
('password-history-enforcement', 'Password History Enforcement', NULL, NULL, '', '', '', 1, NOW()),
('unique-first-time-passwords', 'Unique First-time Passwords With One-Time Use', NULL, NULL, '', '', '', 1, NOW()),
('acceptable-use-policy', 'Acceptable Use Policy', NULL, NULL, '', '', '', 1, NOW()),
('defined-roles-responsibilities', 'Defined Roles and Responsibilities', NULL, NULL, '', '', '', 1, NOW()),
('data-protection-policy', 'Data Protection Policy', NULL, NULL, '', '', '', 1, NOW()),
('job-descriptions', 'Job Descriptions', NULL, NULL, '', '', '', 1, NOW()),
('password-manager', 'Password Manager', NULL, NULL, '', '', '', 1, NOW()),
('vendor-due-diligence', 'Vendor Due Diligence', NULL, NULL, '', '', '', 1, NOW()),
('designated-data-protection-officer', 'Designated Data Protection Officer', NULL, NULL, '', '', '', 1, NOW()),
('vendor-register-agreements', 'Vendor Register and Agreements', NULL, NULL, '', '', '', 1, NOW()),
('management-nonconformities', 'Management of Nonconformities', NULL, NULL, '', '', '', 1, NOW()),
('information-labeling', 'Information Labeling', NULL, NULL, '', '', '', 1, NOW()),
('vendor-compliance-monitoring', 'Vendor Compliance Monitoring', NULL, NULL, '', '', '', 1, NOW()),
('public-privacy-policy', 'Public Privacy Policy', NULL, NULL, '', '', '', 1, NOW()),
('email-protection-mechanisms', 'Email Protection Mechanisms', NULL, NULL, '', '', '', 1, NOW()),
('return-of-assets', 'Return of Assets', NULL, NULL, '', '', '', 1, NOW()),
('on-call-team', 'On-Call Team', NULL, NULL, '', '', '', 1, NOW()),
('access-deprovisioning', 'Access Deprovisioning', NULL, NULL, '', '', '', 1, NOW()),
('root-access-control', 'Root Access Control', NULL, NULL, '', '', '', 1, NOW()),
('contact-with-authorities', 'Contact with Authorities', NULL, NULL, '', '', '', 1, NOW()),
('segregation-of-duties', 'Segregation of Duties', NULL, NULL, '', '', '', 1, NOW()),
('managing-changes-supplier-services', 'Managing Changes to Supplier Services', NULL, NULL, '', '', '', 1, NOW()),
('protection-intellectual-property', 'Requirements for Protection of Intellectual Property Rights', NULL, NULL, '', '', '', 1, NOW()),
('cloud-deletion-protection', 'Cloud Deletion Protection', NULL, NULL, '', '', '', 1, NOW()),
('cloud-resource-tagging', 'Cloud Resource Tagging', NULL, NULL, '', '', '', 1, NOW()),
('credentials-rotation', 'Credentials Rotation', NULL, NULL, '', '', '', 1, NOW()),
('internal-communication-channels', 'Internal Communication Channels', NULL, NULL, '', '', '', 1, NOW()),

-- People Controls
('personnel-non-disclosure-agreements', 'Personnel Non-Disclosure Agreements (NDA)', NULL, NULL, '', '', '', 1, NOW()),
('background-checks', 'Background Checks', NULL, NULL, '', '', '', 1, NOW()),
('code-of-conduct', 'Code of Conduct', NULL, NULL, '', '', '', 1, NOW()),
('formal-screening-process', 'Formal Screening Process', NULL, NULL, '', '', '', 1, NOW()),
('screen-lockout', 'Screen Lockout', NULL, NULL, '', '', '', 1, NOW()),
('multiple-methods-security-awareness', 'Multiple Methods for Security Awareness', NULL, NULL, '', '', '', 1, NOW()),
('disciplinary-process', 'Disciplinary Process', NULL, NULL, '', '', '', 1, NOW()),
('phishing-simulations', 'Phishing Simulations', NULL, NULL, '', '', '', 1, NOW()),

-- Physical Controls
('secure-storage-mechanisms', 'Secure Storage Mechanisms', NULL, NULL, '', '', '', 1, NOW()),
('removable-media-device-encryption', 'Removable Media Device Encryption', NULL, NULL, '', '', '', 1, NOW()),
('entry-controls-in-place', 'Entry Controls in Place', NULL, NULL, '', '', '', 1, NOW()),
('secure-physical-access-control', 'Secure Physical Access Control Mechanisms', NULL, NULL, '', '', '', 1, NOW()),
('restricted-physical-access-network', 'Restricted Physical Access to Network Components', NULL, NULL, '', '', '', 1, NOW()),
('visitors-authorized-escorted', 'Visitors Authorized and Escorted', NULL, NULL, '', '', '', 1, NOW()),
('personnel-visitor-badges', 'Personnel and Visitor Badges', NULL, NULL, '', '', '', 1, NOW()),
('visitor-log', 'Visitor Log', NULL, NULL, '', '', '', 1, NOW()),
('media-physically-secured', 'Media Physically Secured', NULL, NULL, '', '', '', 1, NOW()),
('media-classification', 'Media Classification', NULL, NULL, '', '', '', 1, NOW()),
('media-transported-securely', 'Media Transported Securely', NULL, NULL, '', '', '', 1, NOW()),
('management-approval-media-transport', 'Management Approval for Media Transport', NULL, NULL, '', '', '', 1, NOW()),
('media-inventory-logs', 'Media Inventory Logs', NULL, NULL, '', '', '', 1, NOW()),
('media-destruction', 'Media Destruction', NULL, NULL, '', '', '', 1, NOW()),
('fire-detection-suppression', 'Fire Detection and Suppression', NULL, NULL, '', '', '', 1, NOW()),
('temperature-monitoring-systems', 'Temperature Monitoring Systems', NULL, NULL, '', '', '', 1, NOW()),
('uninterruptible-power-supply', 'Uninterruptible Power Supply', NULL, NULL, '', '', '', 1, NOW()),
('media-sanitization', 'Media Sanitization', NULL, NULL, '', '', '', 1, NOW()),
('unencrypted-portable-storage', 'Use of Unencrypted Portable Storage', NULL, NULL, '', '', '', 1, NOW()),
('leak-detection-system', 'Leak Detection System', NULL, NULL, '', '', '', 1, NOW()),
('physical-security-policy', 'Physical Security Policy', NULL, NULL, '', '', '', 1, NOW())
ON CONFLICT (slug) DO NOTHING;

-- Note: This script will:
-- 1. Create the 'control_status' table if it doesn't exist
-- 2. Create an index on the 'slug' column for faster lookups
-- 3. Insert all controls with default values
-- 4. Use ON CONFLICT (slug) DO NOTHING to avoid duplicates
-- 
-- Table structure:
-- - id: Auto-incrementing primary key
-- - slug: Unique identifier for each control (matches the ID from controls.ts)
-- - title: Human-readable name of the control
-- - drata_control_no: Drata control number (editable by users)
-- - description: Control description (editable by users)
-- - additional_info: Additional information (editable by users)
-- - current_status: Current implementation status (editable by users)
-- - next_steps: Next steps to take (editable by users)
-- - readiness: Readiness level 1-3 (editable by users)
-- - updated_at: Timestamp of last update
-- - updated_by: UUID of user who last updated the record
