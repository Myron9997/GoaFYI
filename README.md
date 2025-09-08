# Wedding Portfolio - Goan Vendor Platform

A comprehensive platform for Goan wedding vendors to showcase their services and for couples to discover and book vendors.

## Features

- **Vendor Management**: Vendors can create profiles, manage packages, and handle bookings
- **User Discovery**: Couples can browse vendors by category, search, and save favorites
- **Booking System**: Direct messaging and booking requests between users and vendors
- **Admin Panel**: Manage featured vendors and platform content
- **PWA Support**: Progressive Web App with offline capabilities
- **Real-time Messaging**: Live chat between users and vendors
- **File Storage**: Image uploads for vendor portfolios

## Tech Stack

### Frontend
- React 18 with TypeScript
- Tailwind CSS for styling
- React Router for navigation
- PWA capabilities with Vite

### Backend
- **Supabase** (PostgreSQL database, authentication, real-time subscriptions, file storage)
- Row Level Security (RLS) for data protection
- Real-time subscriptions for live updates

## Project Structure

```
wedding-portfolio/
├── frontend/              # React frontend application
│   ├── src/
│   │   ├── services/      # Supabase service functions
│   │   ├── context/       # React context providers
│   │   ├── components/    # React components
│   │   └── pages/         # Page components
│   └── supabase.env.example
├── supabase-schema.sql    # Database schema for Supabase
├── SUPABASE_SETUP.md      # Detailed setup instructions
└── README.md
```

## Getting Started

### 1. Set up Supabase

Follow the detailed instructions in [SUPABASE_SETUP.md](./SUPABASE_SETUP.md) to:
- Create a Supabase project
- Set up the database schema
- Configure authentication and storage
- Get your API credentials

### 2. Install Dependencies

```bash
npm run install:all
```

### 3. Configure Environment Variables

Copy the example environment file and add your Supabase credentials:

```bash
cd frontend
cp supabase.env.example .env.local
```

Edit `.env.local` with your Supabase project URL and anon key.

### 4. Start Development Server

```bash
npm run dev
```

This will start the frontend development server on port 3000.

## Pages

- **Home** (`/`) - Vendor categories, featured vendors, and search
- **Vendor Profile** (`/vendor/:id`) - Detailed vendor view with packages
- **Vendor Signup** (`/signup`) - Vendor registration form
- **Vendor Login** (`/vendor-login`) - Vendor authentication
- **Viewer Login** (`/viewer-login`) - User authentication
- **Account** (`/account`) - User profile and vendor listings
- **Messages** (`/messages`) - Booking requests and communication
- **Saved** (`/saved`) - Saved vendor list
- **Admin** (`/admin`) - Admin panel for vendor management
- **Search** (`/search`) - Advanced vendor search

## Key Features

### Authentication
- Email/password authentication via Supabase Auth
- Role-based access (viewer, vendor, admin)
- Password reset functionality
- Secure session management

### Database
- PostgreSQL database with Row Level Security
- Real-time subscriptions for live updates
- Optimized queries with proper indexing
- Data relationships and constraints

### File Storage
- Vendor portfolio image uploads
- Automatic image optimization
- Secure file access with signed URLs
- Storage bucket organization

### Real-time Features
- Live messaging between users and vendors
- Real-time booking updates
- Instant notifications
- Live vendor availability

## Deployment

The application is designed to be deployed as a static site with Supabase as the backend:

1. **Frontend**: Deploy to Vercel, Netlify, or any static hosting service
2. **Backend**: Supabase handles all backend functionality
3. **Database**: Managed by Supabase
4. **Storage**: Supabase Storage for file uploads

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

MIT License - see LICENSE file for details

