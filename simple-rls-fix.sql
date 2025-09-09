-- Simple fix: Just make sure users can read their own data
-- Drop and recreate the main policy
DROP POLICY IF EXISTS "Users can view their own profile" ON public.users;

CREATE POLICY "Users can view their own profile" ON public.users
    FOR SELECT USING (auth.uid() = id);

-- Test if this works by checking the current user
SELECT auth.uid() as current_user_id;



