-- Check what tables exist and their data
-- Check if users table has data
SELECT COUNT(*) as user_count FROM public.users;

-- Check if the current user exists in users table
SELECT * FROM public.users WHERE id = auth.uid();

-- Check auth.users table (this is where Supabase stores auth data)
SELECT id, email, raw_user_meta_data FROM auth.users LIMIT 5;

-- Check if the handle_new_user trigger is working
SELECT * FROM public.users ORDER BY created_at DESC LIMIT 5;
