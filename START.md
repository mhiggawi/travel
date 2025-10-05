# 🚀 Quick Start - Testing the System

Follow these steps to get your system running:

## Step 1: Install Backend Dependencies (5 minutes)

Open **Command Prompt** or **PowerShell** and run:

```bash
cd C:\Users\Hijjawi\Desktop\traveling\backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

Wait for all packages to install...

## Step 2: Setup Database

### Option A: Use SQLite (Easiest - No PostgreSQL needed)

Edit `backend/travel_platform/settings.py` and replace the DATABASES section:

```python
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.sqlite3',
        'NAME': BASE_DIR / 'db.sqlite3',
    }
}
```

### Option B: Use PostgreSQL (Production-ready)

1. Install PostgreSQL from: https://www.postgresql.org/download/windows/
2. Create database:
   ```bash
   createdb travel_coupon_db
   ```
3. Update `backend/.env` file with your password

## Step 3: Initialize Database

```bash
# Make sure you're in backend folder and venv is activated
cd C:\Users\Hijjawi\Desktop\traveling\backend
venv\Scripts\activate

# Create database tables
python manage.py migrate

# Create admin user (you'll be asked for username, email, password)
python manage.py createsuperuser
```

**Example:**
- Username: `admin`
- Email: `admin@example.com`
- Password: `admin123` (use a strong password!)

## Step 4: Start Backend Server

```bash
# Still in backend folder with venv activated
python manage.py runserver
```

✅ You should see:
```
Starting development server at http://127.0.0.1:8000/
```

**Keep this terminal open!**

## Step 5: Install Frontend Dependencies (New Terminal)

Open a **NEW** Command Prompt/PowerShell:

```bash
cd C:\Users\Hijjawi\Desktop\traveling\frontend
npm install
```

This will take a few minutes...

## Step 6: Start Frontend Server

```bash
# In the same frontend terminal
npm run dev
```

✅ You should see:
```
▲ Next.js 14.x.x
- Local:        http://localhost:3000
```

**Keep this terminal open too!**

## 🎉 Now Test the System!

### 1. Open Admin Panel
- Go to: http://localhost:8000/admin
- Login with your superuser credentials
- You should see the admin dashboard

### 2. Add a Test Package

Click **"Packages"** → **"Add Package"** and fill in:

**Basic Information:**
- Name: `Amazing Paris Vacation`
- Destination: `Paris, France`
- Package Type: `Family`
- Description: `Explore the city of lights with your family`
- Duration Days: `5`

**Pricing:**
- Original Price: `3000`
- Discount Value: `500`

**Booking Details:**
- Booking URL: `https://www.booking.com`

**Status:**
- Publish Status: `Published`

Scroll down to **"Coupons"** section and add:
- Coupon Code: `PARIS500`
- Discount Type: `Fixed Amount`
- Discount Value: `500`
- Valid Until: (select a future date - at least 30 days from now)
- Is Active: ✓ (checked)

Click **"Save"**

### 3. Test the Frontend

Open your browser to: **http://localhost:3000**

You should see:
- ✅ Homepage with hero section
- ✅ Search bar
- ✅ Categories section
- ✅ Your package in "Featured Deals" section

### 4. Test Package Details

Click on your "Amazing Paris Vacation" package:
- ✅ You should see the full package page
- ✅ Price with discount
- ✅ "Get Coupon & Book Now" button

### 5. Test Coupon Modal

Click **"Get Coupon & Book Now"**:
- ✅ Modal should appear with coupon code `PARIS500`
- ✅ "Copied!" message should show
- ✅ 5-second countdown should start
- ✅ After 5 seconds, booking.com should open in new tab
- ✅ Check your clipboard - code should be copied!

### 6. Test Analytics

Go to: http://localhost:8000/admin/analytics/

You should see:
- ✅ Total Packages: 1
- ✅ Total Clicks: 1 (from your test)
- ✅ Your package in "Top Performing Packages"
- ✅ Recent click in "Recent Clicks" table

### 7. Test Search & Filters

Go to: http://localhost:3000/packages

Try:
- ✅ Search for "Paris"
- ✅ Filter by "Family" package type
- ✅ Sort by price
- ✅ Set price range

## 🎨 Optional: Add Images

To make it look better:

1. Go to admin: http://localhost:8000/admin
2. Click your package → Edit
3. Scroll to "Package Images"
4. Upload images (or use image URLs)
5. Mark one as "Main Image"
6. Save

Refresh frontend to see images!

## 📱 Test on Mobile

1. Find your computer's IP address:
   ```bash
   ipconfig
   # Look for IPv4 Address (e.g., 192.168.1.100)
   ```

2. Update Django settings in `backend/travel_platform/settings.py`:
   ```python
   ALLOWED_HOSTS = ['localhost', '127.0.0.1', '192.168.1.100']
   ```

3. Restart backend server

4. On your phone's browser, go to:
   - `http://192.168.1.100:3000` (frontend)

## ❌ Troubleshooting

### "Module not found" error
```bash
# Make sure virtual environment is activated
cd backend
venv\Scripts\activate
pip install -r requirements.txt
```

### "Port already in use"
```bash
# Backend (8000)
netstat -ano | findstr :8000
taskkill /PID <number> /F

# Frontend (3000)
netstat -ano | findstr :3000
taskkill /PID <number> /F
```

### "Failed to fetch" in frontend
- Make sure backend is running on port 8000
- Check `frontend/.env.local` has correct API URL

### No images showing
- Images need to be uploaded or use external URLs
- Make sure `media` folder exists in backend

## 🎯 Testing Checklist

- [ ] Backend running on port 8000
- [ ] Frontend running on port 3000
- [ ] Can login to admin panel
- [ ] Created at least 1 package with coupon
- [ ] Package shows on homepage
- [ ] Can click and view package details
- [ ] Coupon modal works and copies code
- [ ] Click is tracked in analytics
- [ ] Search works
- [ ] Filters work

## 🚀 You're Done!

System is now fully functional. Add more packages and test all features!

---

**Need Help?** Check the terminal output for error messages.
