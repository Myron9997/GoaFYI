-- Fix RLS policy to allow users to read their own data
-- Drop the existing policy
DROP POLICY IF EXISTS "Users can view their own profile" ON public.users;

-- Create a new policy that allows users to read their own data
CREATE POLICY "Users can view their own profile" ON public.users
    FOR SELECT USING (auth.uid() = id);

-- Also allow users to check if their email exists (for signup validation)
CREATE POLICY "Allow email existence check" ON public.users
    FOR SELECT USING (true);

-- Make sure the policy is enabled
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;



