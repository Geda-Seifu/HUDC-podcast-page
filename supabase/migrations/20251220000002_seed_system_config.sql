-- 20251220000002_seed_system_config.sql
-- Seeds the config rows that drive the public forms and the admin
-- Config Panel ("Master Toggle Board"). The guest/project forms render
-- nothing without these rows. Fresh-project insert; safe to run once.

INSERT INTO public.system_config (id, label, is_enabled, value, category) VALUES
-- Form-level toggles (controls whether the entire form is shown)
('guest_form',                  'Guest Suggestion Form',   true, 'optional', 'status'),
('project_form',                'Project Showcase Form',   true, 'optional', 'status'),

-- Guest form fields
('field_guest_name',            'Guest Full Name',         true, 'required', 'guest_form'),
('field_guest_role',            'Professional Role',       true, 'required', 'guest_form'),
('field_guest_rationale',       'Rationale / Why Guest',   true, 'required', 'guest_form'),
('field_guest_telegram',        'Telegram Handle',         true, 'optional', 'guest_form'),
('field_guest_phone',           'Phone Number',            true, 'optional', 'guest_form'),
('field_guest_linkedin',        'LinkedIn Profile',        true, 'optional', 'guest_form'),
('field_guest_twitter',         'Twitter / X Handle',      true, 'optional', 'guest_form'),
('field_guest_discord',         'Discord Handle',          true, 'optional', 'guest_form'),
('field_guest_portfolio',       'Portfolio Website',       true, 'optional', 'guest_form'),
('field_guest_availability',    'Meeting Availability',    true, 'optional', 'guest_form'),
('field_guest_topics',          'Suggested Topics',        true, 'optional', 'guest_form'),

-- Project form fields
('field_project_title',         'Project Title',           true, 'required', 'projects_form'),
('field_project_author',        'Author Name',             true, 'required', 'projects_form'),
('field_project_description',   'Description',             true, 'required', 'projects_form'),
('field_project_github',        'Source Code URL',         true, 'optional', 'projects_form'),
('field_project_demo',          'Live Demo URL',           true, 'optional', 'projects_form'),
('field_project_tech_stack',    'Tech Stack',              true, 'optional', 'projects_form'),
('field_project_type',          'Project Category',        true, 'optional', 'projects_form'),
('field_project_screenshots',   'Screenshots',             true, 'optional', 'projects_form'),
('field_project_video',         'Walkthrough Video',       true, 'optional', 'projects_form'),
('field_project_twitter',       'X / Twitter Link',        true, 'optional', 'projects_form'),
('field_project_discord',       'Discord Handle',          true, 'optional', 'projects_form');
