# Quick Setup Guide

This guide will help you get the Travel Coupon Platform running in under 10 minutes.

## Prerequisites Check

Run these commands to verify you have the required software:

```bash
# Check Node.js (need 18+)
node --version

# Check Python (need 3.11+)
python --version

# Check PostgreSQL
psql --version
```

## Step-by-Step Setup

### 1. Database Setup (2 minutes)

```bash
# Create database
createdb travel_coupon_db

# Or using psql:
psql -U postgres
CREATE DATABASE travel_coupon_db;
\q
```

### 2. Backend Setup (3 minutes)

```bash
# Navigate to backend
cd backend

# Create virtual environment
python -m venv venv

# Activate it
# Windows:
venv\Scripts\activate
# Mac/Linux:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Copy environment file
copy .env.example .env  # Windows
# cp .env.example .env  # Mac/Linux

# Edit .env file with your database password
# Minimum required:
# SECRET_KEY=your-secret-key-here
# DB_PASSWORD=your-postgres-password
```

**Configure `.env`:**
```env
SECRET_KEY=django-insecure-change-this-to-something-random-and-secret
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

DB_NAME=travel_coupon_db
DB_USER=postgres
DB_PASSWORD=your_password_here
DB_HOST=localhost
DB_PORT=5432
```

```bash
# Run migrations
python manage.py migrate

# Create admin user (follow prompts)
python manage.py createsuperuser

# Start server
python manage.py runserver
```

✅ Backend running at `http://localhost:8000`

### 3. Frontend Setup (2 minutes)

Open a **new terminal**:

```bash
# Navigate to frontend
cd frontend

# Install dependencies
npm install

# Start development server
npm run dev
```

✅ Frontend running at `http://localhost:3000`

## Verify Setup

1. **Frontend**: Open `http://localhost:3000` in your browser
   - You should see the homepage
   - It may show "No featured packages" (this is normal)

2. **Admin Panel**: Open `http://localhost:8000/admin`
   - Login with your superuser credentials
   - You should see the admin dashboard

3. **API**: Open `http://localhost:8000/api/packages/`
   - You should see an empty list: `{"count":0,"next":null,"previous":null,"results":[]}`

## Add Sample Data

### Option 1: Through Admin Panel

1. Go to `http://localhost:8000/admin`
2. Click "Packages" → "Add Package"
3. Fill in the form:
   - Name: "Romantic Honeymoon in Bali"
   - Destination: "Bali, Indonesia"
   - Package Type: "Honeymoon"
   - Original Price: 2500
   - Discount Value: 500
   - Duration Days: 7
   - Booking URL: `https://example.com/book/bali`
   - Publish Status: "Published"
4. Scroll down to "Package Images" and add at least one image
5. Scroll down to "Coupons" and add a coupon:
   - Coupon Code: "BALI500"
   - Discount Type: "Fixed Amount"
   - Discount Value: 500
   - Valid Until: (future date)
   - Is Active: ✓
6. Click "Save"

### Option 2: Using Django Shell

```bash
cd backend
python manage.py shell
```

```python
from packages.models import Package, Coupon
from datetime import datetime, timedelta
from django.utils import timezone

# Create a package
package = Package.objects.create(
    name="Romantic Honeymoon in Bali",
    destination="Bali, Indonesia",
    description="Experience paradise with your loved one",
    package_type="honeymoon",
    original_price=2500,
    discount_value=500,
    duration_days=7,
    booking_url="https://example.com/book/bali",
    publish_status="published",
    itinerary="Day 1: Arrival\nDay 2: Beach\nDay 3-6: Activities\nDay 7: Departure",
    inclusions="Hotels, Flights, Breakfast",
    exclusions="Lunch, Dinner, Personal expenses"
)

# Create a coupon
coupon = Coupon.objects.create(
    package=package,
    coupon_code="BALI500",
    discount_type="fixed",
    discount_value=500,
    valid_until=timezone.now() + timedelta(days=30),
    is_active=True
)

print("Package created:", package.name)
print("Coupon created:", coupon.coupon_code)
```

## Test the Flow

1. **Browse Packages**:
   - Go to `http://localhost:3000`
   - You should see your package on the homepage

2. **View Package Details**:
   - Click on the package card
   - You should see full details

3. **Get Coupon**:
   - Click "Get Coupon & Book Now"
   - Modal should appear with the coupon code
   - Code should be auto-copied
   - After 5 seconds, it should try to open the booking URL

4. **Check Analytics**:
   - Go to `http://localhost:8000/admin/analytics/`
   - You should see your click tracked

## Common Issues & Fixes

### Issue: "ModuleNotFoundError: No module named 'django'"
**Fix**: Make sure virtual environment is activated
```bash
# Windows
venv\Scripts\activate
# Mac/Linux
source venv/bin/activate
```

### Issue: "FATAL: password authentication failed"
**Fix**: Update `DB_PASSWORD` in `.env` file with your PostgreSQL password

### Issue: "Port 3000 already in use"
**Fix**: Kill the process or use a different port
```bash
# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:3000 | xargs kill -9
```

### Issue: Images not displaying
**Fix**:
1. Check if `media` folder exists in backend
2. Create it manually if needed:
```bash
mkdir backend/media
mkdir backend/media/packages
```

### Issue: "Failed to fetch" in frontend
**Fix**:
1. Check if backend is running on port 8000
2. Verify `NEXT_PUBLIC_API_URL` in `frontend/.env.local`
3. Check CORS settings in Django

## Next Steps

1. **Customize branding**: Update colors in `tailwind.config.js`
2. **Add more packages**: Through admin panel
3. **Set up CDN**: For production image delivery
4. **Configure email**: For future features
5. **Add payment gateway**: For direct bookings (V2)

## Getting Help

- Check `README.md` for detailed documentation
- Review error logs in terminal
- Check browser console for frontend errors
- Check Django admin for backend errors

## Production Deployment

For production deployment, see `DEPLOYMENT.md` (to be created) or contact the development team.

---

**Setup complete! 🎉**

You now have a fully functional travel coupon platform running locally.
