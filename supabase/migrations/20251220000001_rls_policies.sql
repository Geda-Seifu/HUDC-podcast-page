-- 20251220000001_rls_policies.sql
-- Row Level Security: anonymous visitors may submit guests/projects and read
-- approved projects plus system_config; authenticated admins get full access.

-- Enable RLS
ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.guests ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.system_config ENABLE ROW LEVEL SECURITY;

-- Projects
DROP POLICY IF EXISTS "Public_View_Approved" ON public.projects;
CREATE POLICY "Public_View_Approved" ON public.projects FOR SELECT TO anon USING (is_approved = true);

DROP POLICY IF EXISTS "Public_Submit" ON public.projects;
CREATE POLICY "Public_Submit" ON public.projects FOR INSERT TO anon WITH CHECK (true);

DROP POLICY IF EXISTS "Admin_Full_Access" ON public.projects;
CREATE POLICY "Admin_Full_Access" ON public.projects FOR ALL TO authenticated USING (true) WITH CHECK (true);

-- Guests
DROP POLICY IF EXISTS "Public_Submit_Guest" ON public.guests;
CREATE POLICY "Public_Submit_Guest" ON public.guests FOR INSERT TO anon WITH CHECK (true);

DROP POLICY IF EXISTS "Admin_Full_Access_Guests" ON public.guests;
CREATE POLICY "Admin_Full_Access_Guests" ON public.guests FOR ALL TO authenticated USING (true) WITH CHECK (true);

-- System Config
DROP POLICY IF EXISTS "Public_Read_Config" ON public.system_config;
CREATE POLICY "Public_Read_Config" ON public.system_config FOR SELECT USING (true);

DROP POLICY IF EXISTS "Admin_Manage_Config" ON public.system_config;
CREATE POLICY "Admin_Manage_Config" ON public.system_config FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
