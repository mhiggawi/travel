# Travel Discount Coupon Platform

A full-stack travel affiliate platform where users can browse travel packages, get exclusive discount coupons, and be redirected to travel agencies for booking. Built with Next.js and Django.

## 🚀 Features

### Frontend (Next.js)
- **Modern UI**: Mobile-first responsive design with Tailwind CSS
- **Server-Side Rendering**: Optimized for SEO with Next.js SSR
- **Package Discovery**:
  - Advanced search and filtering
  - Browse by destination, package type, and price range
  - Featured and hot deals sections
- **Coupon System**:
  - Interactive modal with auto-copy functionality
  - Automatic redirect to booking page
  - Real-time coupon validation
- **Image Optimization**: Lazy-loaded images with Next.js Image component

### Backend (Django)
- **Robust API**: Django REST Framework with filtering and pagination
- **Database Models**:
  - Packages with pricing and details
  - Package images with CDN support
  - Coupons with validation logic
  - Tracking logs for analytics
- **Admin Panel**:
  - Comprehensive package management
  - Inline editing for images and coupons
  - Analytics dashboard with key metrics
  - Bulk operations support
- **Image Processing**: Automatic optimization on upload
- **Tracking System**: IP-based click tracking for affiliate metrics

## 🛠️ Tech Stack

| Component | Technology | Purpose |
|-----------|-----------|----------|
| Frontend | Next.js 14 + TypeScript | SSR, routing, UI |
| Styling | Tailwind CSS | Responsive design |
| Backend | Django 5.0 | API, admin, business logic |
| API | Django REST Framework | RESTful endpoints |
| Database | PostgreSQL | Data persistence |
| Image Processing | Pillow | Optimization |
| Icons | React Icons | UI icons |

## 📦 Project Structure

```
traveling/
├── frontend/                 # Next.js application
│   ├── app/                 # App router pages
│   │   ├── page.tsx         # Home page
│   │   ├── packages/        # Package listing & details
│   │   └── layout.tsx       # Root layout
│   ├── components/          # React components
│   │   ├── Navbar.tsx
│   │   ├── Footer.tsx
│   │   ├── PackageCard.tsx
│   │   ├── SearchBar.tsx
│   │   └── CouponModal.tsx
│   ├── lib/                 # Utilities
│   │   └── api.ts           # API client
│   └── package.json
│
└── backend/                 # Django application
    ├── travel_platform/     # Project settings
    │   ├── settings.py
    │   └── urls.py
    └── packages/            # Main app
        ├── models.py        # Database models
        ├── serializers.py   # DRF serializers
        ├── views.py         # API views
        ├── admin.py         # Admin configuration
        ├── admin_dashboard.py  # Analytics dashboard
        ├── image_optimization.py  # Image processing
        ├── signals.py       # Auto-optimization
        └── management/      # Custom commands
            └── commands/
                └── optimize_images.py
```

## 🚀 Getting Started

### Prerequisites
- Node.js 18+ and npm
- Python 3.11+
- PostgreSQL 14+

### Backend Setup

1. **Create and activate virtual environment**
```bash
cd backend
python -m venv venv

# Windows
venv\Scripts\activate

# Linux/Mac
source venv/bin/activate
```

2. **Install dependencies**
```bash
pip install -r requirements.txt
```

3. **Configure environment**
```bash
# Copy example environment file
copy .env.example .env

# Edit .env with your settings:
# - SECRET_KEY
# - Database credentials
# - ALLOWED_HOSTS
```

4. **Set up database**
```bash
# Create PostgreSQL database
createdb travel_coupon_db

# Run migrations
python manage.py makemigrations
python manage.py migrate
```

5. **Create admin user**
```bash
python manage.py createsuperuser
```

6. **Run development server**
```bash
python manage.py runserver
```

Backend will be available at: `http://localhost:8000`
Admin panel at: `http://localhost:8000/admin`
Analytics dashboard at: `http://localhost:8000/admin/analytics/`

### Frontend Setup

1. **Install dependencies**
```bash
cd frontend
npm install
```

2. **Configure environment**
```bash
# Create .env.local file (already created)
# Verify API URL is correct:
NEXT_PUBLIC_API_URL=http://localhost:8000/api
```

3. **Run development server**
```bash
npm run dev
```

Frontend will be available at: `http://localhost:3000`

## 📊 Admin Panel Features

### Package Management
- Create/edit packages with rich details
- Inline image management with preview
- Inline coupon generation and management
- Automatic price calculations
- Status management (draft/published/archived)

### Analytics Dashboard
Access at `/admin/analytics/`

Features:
- **Key Metrics**: Total packages, clicks, active coupons
- **Top Performers**: Best packages and coupons by clicks
- **Destination Stats**: Performance by location
- **Recent Activity**: Real-time click tracking
- **Time Filters**: 7, 30, 60, 90-day views

### Coupon Management
- Auto-generate unique codes
- Set validity periods
- Usage limits and tracking
- Visual status indicators
- Bulk operations

## 🎯 Key Features Explained

### 1. Coupon Click Tracking
When a user clicks "Get Coupon & Book Now":
1. Modal opens with coupon code
2. Code is auto-copied to clipboard
3. Backend tracks: package, coupon, IP, timestamp
4. Automatic redirect to booking URL (5-second countdown)
5. User can manually navigate or close modal

### 2. Image Optimization
- Automatic optimization on upload
- Converts to JPEG, resizes to max dimensions
- Configurable quality settings
- Management command for bulk optimization:
  ```bash
  python manage.py optimize_images
  ```

### 3. Search & Filtering
Frontend supports:
- Text search (name, destination, description)
- Package type filter
- Price range filter
- Date range filter
- Sorting (newest, price, etc.)

### 4. CDN Ready
The platform is prepared for CDN integration:
- `image_url` field for CDN URLs
- Helper functions in `image_optimization.py`
- Next.js Image component with remote patterns

## 🔒 Security Features

- CORS configuration for API
- CSRF protection enabled
- Password hashing for admin users
- Read-only tracking logs (no manual editing)
- IP address tracking for analytics
- Environment-based configuration

## 📈 Scaling Recommendations

### For Production:

1. **Frontend**
   - Deploy on Vercel/Netlify
   - Enable Next.js Image Optimization
   - Configure CDN (Cloudflare)
   - Add analytics (Google Analytics)

2. **Backend**
   - Deploy on AWS/GCP/DigitalOcean
   - Use production WSGI server (Gunicorn)
   - Configure PostgreSQL with replication
   - Set up Redis for caching
   - Enable CDN for media files

3. **Database**
   - Add indexes for frequently queried fields
   - Set up regular backups
   - Monitor query performance

4. **Monitoring**
   - Set up error tracking (Sentry)
   - Add performance monitoring
   - Configure uptime monitoring

## 🎨 Customization

### Branding
- Update colors in `frontend/tailwind.config.js`
- Modify logo and site name in `frontend/components/Navbar.tsx`
- Edit footer content in `frontend/components/Footer.tsx`

### Package Types
Add/modify in `backend/packages/models.py`:
```python
PACKAGE_TYPE_CHOICES = [
    ('custom_type', 'Custom Type'),
    # ... add more
]
```

### Admin Site Branding
Edit in `backend/packages/admin.py`:
```python
admin.site.site_header = 'Your Brand Name'
admin.site.site_title = 'Your Admin Title'
```

## 🐛 Troubleshooting

### Common Issues

**Images not displaying:**
- Check media folder permissions
- Verify `MEDIA_URL` and `MEDIA_ROOT` settings
- Ensure PIL/Pillow is installed correctly

**API connection errors:**
- Verify backend is running on port 8000
- Check CORS settings in Django
- Confirm `NEXT_PUBLIC_API_URL` in frontend `.env.local`

**Database errors:**
- Ensure PostgreSQL is running
- Check database credentials in `.env`
- Run migrations: `python manage.py migrate`

## 📝 API Endpoints

### Packages
- `GET /api/packages/` - List all packages (with filters)
- `GET /api/packages/{id}/` - Get package details
- `GET /api/packages/featured/` - Get featured packages
- `POST /api/packages/{id}/track_click/` - Track coupon click

### Coupons
- `GET /api/coupons/` - List coupons
- `POST /api/coupons/validate/` - Validate coupon code

### Analytics
- `GET /api/analytics/summary/` - Get analytics summary
- `GET /api/analytics/recent_clicks/` - Get recent clicks

## 🤝 Contributing

This is a private project. For feature requests or bug reports, contact the development team.

## 📄 License

Proprietary - All rights reserved

## 👥 Support

For technical support:
- Email: support@traveldeals.com
- Documentation: [Internal Wiki]

---

**Built with ❤️ using Next.js and Django**
