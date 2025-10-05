# 📋 Quick Reference Guide

## 🎯 What You Have

A **Professional Travel Coupon Platform** with:
- ✅ Modern frontend (Next.js)
- ✅ Powerful backend (Django)
- ✅ Enhanced admin dashboard
- ✅ Sample data (8 packages)
- ✅ Full CRUD operations
- ✅ Analytics tracking
- ✅ Responsive design

---

## 🔐 Access Information

### Frontend (Website)
**URL**: http://localhost:3000
**Purpose**: Customer-facing website where users browse and get coupons

### Backend Admin Panel
**URL**: http://localhost:8000/admin
**Username**: `admin`
**Password**: `admin123`
**Purpose**: Manage packages, coupons, view analytics

### Analytics Dashboard
**URL**: http://localhost:8000/admin/analytics/
**Purpose**: View statistics, charts, performance metrics

---

## 🎨 Admin Panel Features

### ✨ Dashboard (New!)
- **Location**: http://localhost:8000/admin/
- **Features**:
  - 📊 Live statistics cards
  - ⚡ Quick action buttons
  - 📰 Recent activity feed
  - 💡 Helpful tips
  - Modern, colorful design

### 📦 Manage Packages
- **Location**: Admin → Packages
- **Can do**:
  - ➕ Add new packages
  - ✏️ Edit existing packages
  - 🗑️ Delete packages
  - 👁️ View package details
  - 📸 Add/remove images inline
  - 🎟️ Add/remove coupons inline

### Bulk Actions:
- ✅ Publish selected packages
- 📝 Move to Draft
- 🗄️ Archive selected packages
- 📋 Duplicate packages
- ⏰ Extend expiration by 90 days

### 🎟️ Manage Coupons
- **Location**: Admin → Coupons
- **Can do**:
  - ➕ Create new coupons
  - ✏️ Edit coupon codes
  - 💰 Set discount amounts ($ or %)
  - 📅 Set validity periods
  - 🔢 Set usage limits
  - ✅/⏸️ Activate/deactivate
  - 📊 View usage statistics

### Bulk Actions:
- ✅ Activate selected coupons
- ⏸️ Deactivate selected coupons
- ⏰ Extend validity by 90 days
- 🔄 Reset usage counter

### 👆 View Tracking Logs
- **Location**: Admin → Tracking logs
- **See**:
  - Who clicked (IP address)
  - When they clicked
  - Which package/coupon
  - User location (if available)

---

## 💻 Languages & Technologies

### Backend:
- **Language**: Python 3.13
- **Framework**: Django 5.0.1
- **Purpose**: Server, database, API, admin panel

### Frontend:
- **Language**: JavaScript/TypeScript
- **Framework**: Next.js 14.2.33 (React)
- **Styling**: Tailwind CSS
- **Purpose**: User interface, website pages

### Database:
- **Current**: SQLite (file-based)
- **Production**: PostgreSQL (recommended)

---

## 🚀 How to Deploy (Quick Version)

### 🌟 EASIEST: Railway + Vercel (Recommended)

1. **Backend (Railway)**:
   - Sign up: https://railway.app/
   - Create project → Deploy from GitHub
   - Add PostgreSQL database
   - Add environment variables
   - Deploy! 🎉
   - **Cost**: $5-10/month (or free tier)

2. **Frontend (Vercel)**:
   - Sign up: https://vercel.com/
   - Import GitHub project
   - Set root directory to `frontend`
   - Add API URL environment variable
   - Deploy! 🎉
   - **Cost**: Free!

**Total Time**: ~30 minutes
**Total Cost**: ~$5-10/month

### 📝 Full Deployment Guide
See: `DEPLOYMENT_GUIDE.md`

---

## 📁 Important Files

### Configuration Files:
```
backend/travel_platform/settings.py    # Django settings
backend/requirements.txt               # Python dependencies
frontend/package.json                  # JavaScript dependencies
frontend/.env.local                    # Frontend environment variables
```

### Data Files:
```
backend/db.sqlite3                     # Database (development)
backend/load_sample_data.py            # Sample data script
```

### Admin Customization:
```
backend/packages/admin.py              # Admin panel config
backend/packages/templates/admin/      # Custom admin templates
backend/packages/static/admin/css/     # Custom CSS
```

---

## 🔧 Common Commands

### Start Development Servers:
```bash
# Backend
cd backend
python manage.py runserver

# Frontend (new terminal)
cd frontend
npm run dev
```

### Create New Admin User:
```bash
cd backend
python manage.py createsuperuser
```

### Add Sample Data:
```bash
cd backend
python load_sample_data.py
```

### Install Dependencies:
```bash
# Backend
cd backend
pip install -r requirements.txt

# Frontend
cd frontend
npm install
```

### Database Operations:
```bash
cd backend
python manage.py makemigrations  # Create migration files
python manage.py migrate         # Apply migrations
python manage.py dbshell         # Open database shell
```

---

## 🎓 Tutorial: Adding a New Package

1. **Login to Admin**: http://localhost:8000/admin
2. **Click "Packages"** → **"Add Package"**
3. **Fill in Basic Information**:
   - Name: "Amazing Dubai Trip"
   - Destination: "Dubai, UAE"
   - Package Type: Family
   - Description: "Explore Dubai with your family..."
   - Duration: 5 days

4. **Set Pricing**:
   - Original Price: 4000
   - Discount Value: 600
   - Final Price: (auto-calculated)

5. **Add Booking URL**:
   - URL: https://www.booking.com

6. **Add Image** (scroll down to "Package Images"):
   - Click "Add another Package Image"
   - Upload image OR enter image URL
   - Check "Is main" for primary image
   - Add alt text

7. **Add Coupon** (scroll down to "Coupons"):
   - Click "Add another Coupon"
   - Coupon Code: DUBAI600
   - Discount Type: Fixed Amount
   - Discount Value: 600
   - Valid From: (today)
   - Valid Until: (30 days from now)
   - Check "Is active"
   - Max Uses: 100

8. **Set Status**:
   - Publish Status: Published
   - Expires At: (90 days from now)

9. **Click "Save"** 🎉

---

## 📊 View Your Package

1. **On Frontend**: Go to http://localhost:3000
2. **Your package should appear** in the packages list
3. **Click on it** to view details
4. **Click "Get Coupon & Book Now"** to test the coupon modal

---

## 🐛 Troubleshooting

### Backend won't start:
```bash
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```

### Frontend won't start:
```bash
cd frontend
npm install
npm run dev
```

### Can't login to admin:
```bash
cd backend
python manage.py createsuperuser
# Follow prompts to create new user
```

### Database errors:
```bash
cd backend
python manage.py migrate
```

### Port already in use:
```bash
# Find and kill process on port 8000 (Windows)
netstat -ano | findstr :8000
taskkill /PID <number> /F

# Or use different port
python manage.py runserver 8001
```

---

## 📞 Need More Help?

- **Deployment Guide**: `DEPLOYMENT_GUIDE.md`
- **Technology Stack**: `TECHNOLOGY_STACK.md`
- **Setup Guide**: `SETUP_GUIDE.md`
- **Full README**: `README.md`

---

## ✅ Next Steps

1. ✅ **Customize Design**: Edit colors, logos, text
2. ✅ **Add Real Packages**: Replace sample data
3. ✅ **Add Real Images**: Upload professional photos
4. ✅ **Test Everything**: Click around, try all features
5. ✅ **Deploy**: Follow `DEPLOYMENT_GUIDE.md`
6. ✅ **Buy Domain**: Get a professional domain name
7. ✅ **Launch**: Share your platform with the world! 🚀

---

**You're ready to go! Happy selling! 🎉**
