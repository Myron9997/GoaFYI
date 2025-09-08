# Supabase Setup Guide

This guide will help you set up Supabase for your wedding vendor platform.

## 1. Create a Supabase Project

1. Go to [supabase.com](https://supabase.com) and sign up/login
2. Click "New Project"
3. Choose your organization
4. Enter project details:
   - **Name**: `wedding-vendor-platform`
   - **Database Password**: Choose a strong password
   - **Region**: Choose the closest region to your users
5. Click "Create new project"

## 2. Get Your Project Credentials

1. Go to your project dashboard
2. Click on "Settings" in the sidebar
3. Click on "API"
4. Copy the following values:
   - **Project URL** (looks like: `https://your-project-id.supabase.co`)
   - **anon public key** (starts with `eyJ...`)

## 3. Set Up Environment Variables

1. In your `frontend` folder, create a `.env.local` file:
   ```bash
   cp supabase.env.example .env.local
   ```

2. Edit `.env.local` and add your Supabase credentials:
   ```env
   VITE_SUPABASE_URL=https://your-project-id.supabase.co
   VITE_SUPABASE_ANON_KEY=your-anon-key-here
   ```

## 4. Set Up the Database

1. In your Supabase dashboard, go to the "SQL Editor"
2. Copy the contents of `supabase-schema.sql` from the project root
3. Paste it into the SQL Editor
4. Click "Run" to execute the schema

This will create:
- All necessary tables (users, vendors, bookings, messages)
- Row Level Security (RLS) policies
- Triggers for user signup
- Storage bucket for vendor images
- Indexes for better performance

## 5. Configure Authentication

1. Go to "Authentication" > "Settings" in your Supabase dashboard
2. Configure the following:

### Site URL
Set your site URL to `http://localhost:3000` for development

### Redirect URLs
Add these redirect URLs:
- `http://localhost:3000/**`
- `https://your-domain.com/**` (for production)

### Email Templates (Optional)
You can customize the email templates for:
- Confirm signup
- Reset password
- Magic link

## 6. Set Up Storage

1. Go to "Storage" in your Supabase dashboard
2. You should see a `vendor-images` bucket (created by the schema)
3. Configure the bucket settings:
   - **Public**: Yes (so images can be accessed directly)
   - **File size limit**: 10MB (or your preference)
   - **Allowed MIME types**: `image/*`

## 7. Test the Setup

1. Start your development server:
   ```bash
   npm run dev:frontend
   ```

2. Try to:
   - Sign up a new user
   - Sign in
   - Create a vendor profile
   - Upload an image

## 8. Production Deployment

When deploying to production:

1. Update your environment variables with production URLs
2. Update the Site URL and Redirect URLs in Supabase
3. Consider setting up:
   - Custom domain for your Supabase project
   - Email service provider (SendGrid, Mailgun, etc.)
   - Backup strategy

## 9. Database Management

### Viewing Data
- Use the Supabase dashboard "Table Editor" to view and edit data
- Use the "SQL Editor" for custom queries

### Backups
- Supabase automatically backs up your database
- You can also export data using the dashboard

### Monitoring
- Check the "Logs" section for any errors
- Monitor usage in the "Usage" section

## 10. Security Considerations

- The RLS policies are already set up to secure your data
- Never expose your service role key in the frontend
- Use the anon key for client-side operations
- Consider implementing additional security measures for production

## Troubleshooting

### Common Issues

1. **"Invalid API key" error**
   - Check that your environment variables are correct
   - Make sure you're using the anon key, not the service role key

2. **"Row Level Security" errors**
   - Check that RLS policies are properly set up
   - Ensure users are authenticated when required

3. **Image upload issues**
   - Check storage bucket permissions
   - Verify file size and type restrictions

4. **Authentication not working**
   - Check Site URL and Redirect URLs configuration
   - Verify email templates are set up correctly

### Getting Help

- Check the [Supabase Documentation](https://supabase.com/docs)
- Join the [Supabase Discord](https://discord.supabase.com)
- Check the project's GitHub issues

## Next Steps

After setting up Supabase:

1. Test all authentication flows
2. Test vendor profile creation and image uploads
3. Test booking and messaging functionality
4. Set up monitoring and alerts
5. Plan your production deployment strategy

