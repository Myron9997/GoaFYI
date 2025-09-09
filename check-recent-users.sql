-- Check recent users in auth.users table
SELECT 
    id, 
    email, 
    created_at,
    raw_user_meta_data->>'role' as role,
    raw_user_meta_data->>'full_name' as full_name
FROM auth.users 
ORDER BY created_at DESC 
LIMIT 5;

-- Check if users table has any data
SELECT COUNT(*) as total_users FROM public.users;

-- Check recent users in public.users table
SELECT id, email, role, full_name, created_at 
FROM public.users 
ORDER BY created_at DESC 
LIMIT 5;



