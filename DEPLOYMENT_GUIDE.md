# 🚀 Deployment Guide - Travel Coupon Platform

## Table of Contents
1. [Technology Stack](#technology-stack)
2. [Deployment Options](#deployment-options)
3. [Deploy to Production](#deploy-to-production)
4. [Domain & SSL Setup](#domain--ssl-setup)
5. [Maintenance](#maintenance)

---

## 📚 Technology Stack

### Backend
- **Language**: Python 3.13
- **Framework**: Django 5.0.1
- **Database**: SQLite (development) / PostgreSQL (production recommended)
- **API**: Django REST Framework
- **Image Processing**: Pillow
- **CORS**: django-cors-headers

### Frontend
- **Framework**: Next.js 14.2.33 (React-based)
- **Language**: TypeScript/JavaScript
- **Styling**: Tailwind CSS
- **HTTP Client**: Axios
- **UI Components**: Custom React components

### Admin Panel
- **Built-in Django Admin** (Enhanced with custom templates)
- **Custom Dashboard** with analytics
- **Responsive Design**

---

## 🌐 Deployment Options

### Option 1: Vercel (Frontend) + Railway/Render (Backend) ⭐ **EASIEST**

**Best for**: Beginners, quick deployment, automatic scaling

#### Step 1: Deploy Backend to Railway

1. **Create account**: https://railway.app/
2. **Create New Project** → "Deploy from GitHub"
3. **Connect your repository** (or upload files)
4. **Add PostgreSQL database**:
   - Click "New" → "Database" → "PostgreSQL"
   - Railway will auto-configure connection
5. **Configure environment variables**:
   ```
   DJANGO_SECRET_KEY=your-secret-key-here
   DEBUG=False
   ALLOWED_HOSTS=*.railway.app,yourdomain.com
   DATABASE_URL=postgresql://... (auto-configured by Railway)
   ```
6. **Add `Procfile`** in backend folder:
   ```
   web: python manage.py migrate && gunicorn travel_platform.wsgi
   ```
7. **Add `runtime.txt`**:
   ```
   python-3.13
   ```
8. **Install gunicorn** - add to `requirements.txt`:
   ```
   gunicorn==21.2.0
   ```
9. **Deploy** - Railway will automatically deploy

**Your backend URL**: `https://your-app.railway.app`

#### Step 2: Deploy Frontend to Vercel

1. **Create account**: https://vercel.com/
2. **Import your project** from GitHub
3. **Configure**:
   - Framework Preset: Next.js
   - Root Directory: `frontend`
4. **Environment Variables**:
   ```
   NEXT_PUBLIC_API_URL=https://your-app.railway.app
   ```
5. **Deploy** - Vercel handles everything automatically

**Your frontend URL**: `https://your-app.vercel.app`

---

### Option 2: Heroku (Full Stack) 💰 **PAID**

**Best for**: All-in-one solution, easy management

1. **Create Heroku account**: https://heroku.com/
2. **Install Heroku CLI**
3. **Deploy Backend**:
   ```bash
   cd backend
   heroku create your-app-name
   heroku addons:create heroku-postgresql:mini
   git push heroku main
   heroku run python manage.py migrate
   heroku run python manage.py createsuperuser
   ```

4. **Deploy Frontend**:
   ```bash
   cd frontend
   heroku create your-frontend-name
   # Add buildpack
   heroku buildpacks:set heroku/nodejs
   git push heroku main
   ```

**Cost**: ~$7-16/month

---

### Option 3: DigitalOcean/AWS/VPS 🔧 **ADVANCED**

**Best for**: Full control, custom configuration

#### Requirements:
- Ubuntu 22.04 server
- Domain name
- SSH access

#### Steps:

1. **Setup Server**:
   ```bash
   # Update system
   sudo apt update && sudo apt upgrade -y

   # Install dependencies
   sudo apt install python3-pip python3-venv nginx postgresql -y
   sudo apt install nodejs npm -y
   ```

2. **Setup PostgreSQL**:
   ```bash
   sudo -u postgres psql
   CREATE DATABASE travel_coupon_db;
   CREATE USER traveluser WITH PASSWORD 'yourpassword';
   GRANT ALL PRIVILEGES ON DATABASE travel_coupon_db TO traveluser;
   \q
   ```

3. **Deploy Backend**:
   ```bash
   cd /var/www
   git clone your-repo-url
   cd traveling/backend
   python3 -m venv venv
   source venv/bin/activate
   pip install -r requirements.txt
   pip install gunicorn

   # Configure settings
   nano travel_platform/settings.py
   # Update ALLOWED_HOSTS, DATABASE settings

   python manage.py migrate
   python manage.py collectstatic
   python manage.py createsuperuser
   ```

4. **Setup Gunicorn**:
   ```bash
   sudo nano /etc/systemd/system/gunicorn.service
   ```
   ```ini
   [Unit]
   Description=Gunicorn daemon for Django
   After=network.target

   [Service]
   User=www-data
   Group=www-data
   WorkingDirectory=/var/www/traveling/backend
   ExecStart=/var/www/traveling/backend/venv/bin/gunicorn \
       --workers 3 \
       --bind 0.0.0.0:8000 \
       travel_platform.wsgi:application

   [Install]
   WantedBy=multi-user.target
   ```
   ```bash
   sudo systemctl start gunicorn
   sudo systemctl enable gunicorn
   ```

5. **Deploy Frontend**:
   ```bash
   cd /var/www/traveling/frontend
   npm install
   npm run build

   # Start with PM2
   sudo npm install -g pm2
   pm2 start npm --name "travel-frontend" -- start
   pm2 startup
   pm2 save
   ```

6. **Setup Nginx**:
   ```bash
   sudo nano /etc/nginx/sites-available/travel
   ```
   ```nginx
   server {
       listen 80;
       server_name yourdomain.com;

       # Frontend
       location / {
           proxy_pass http://localhost:3000;
           proxy_http_version 1.1;
           proxy_set_header Upgrade $http_upgrade;
           proxy_set_header Connection 'upgrade';
           proxy_set_header Host $host;
           proxy_cache_bypass $http_upgrade;
       }

       # Backend API
       location /api/ {
           proxy_pass http://localhost:8000;
           proxy_set_header Host $host;
           proxy_set_header X-Real-IP $remote_addr;
       }

       # Admin
       location /admin/ {
           proxy_pass http://localhost:8000;
           proxy_set_header Host $host;
           proxy_set_header X-Real-IP $remote_addr;
       }

       # Static files
       location /static/ {
           alias /var/www/traveling/backend/staticfiles/;
       }

       location /media/ {
           alias /var/www/traveling/backend/media/;
       }
   }
   ```
   ```bash
   sudo ln -s /etc/nginx/sites-available/travel /etc/nginx/sites-enabled/
   sudo nginx -t
   sudo systemctl restart nginx
   ```

7. **Setup SSL (Free with Let's Encrypt)**:
   ```bash
   sudo apt install certbot python3-certbot-nginx -y
   sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com
   ```

**Cost**: $5-12/month (DigitalOcean Droplet)

---

## 🔐 Domain & SSL Setup

### 1. Buy Domain
- **Namecheap**: https://namecheap.com (~$10/year)
- **GoDaddy**: https://godaddy.com
- **Google Domains**: https://domains.google

### 2. Point Domain to Your Server

#### For Railway/Vercel:
1. Go to your domain registrar's DNS settings
2. Add CNAME record:
   - **Name**: `@` or `www`
   - **Value**: `your-app.railway.app` (or Vercel URL)
   - **TTL**: Automatic

#### For VPS:
1. Add A record:
   - **Name**: `@`
   - **Value**: `Your Server IP (e.g., 142.93.128.45)`
   - **TTL**: Automatic
2. Add A record for www:
   - **Name**: `www`
   - **Value**: `Your Server IP`

### 3. SSL Certificate
- **Railway/Vercel**: Automatic SSL (included)
- **VPS**: Use Let's Encrypt (see Step 7 in Option 3)

---

## 📝 Pre-Deployment Checklist

### Backend (`backend/travel_platform/settings.py`):

```python
# Production settings
DEBUG = False
ALLOWED_HOSTS = ['yourdomain.com', 'www.yourdomain.com', 'your-app.railway.app']

# Security
SECRET_KEY = os.environ.get('DJANGO_SECRET_KEY')
SECURE_SSL_REDIRECT = True
SESSION_COOKIE_SECURE = True
CSRF_COOKIE_SECURE = True

# Database (use PostgreSQL in production)
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': os.environ.get('DB_NAME'),
        'USER': os.environ.get('DB_USER'),
        'PASSWORD': os.environ.get('DB_PASSWORD'),
        'HOST': os.environ.get('DB_HOST'),
        'PORT': '5432',
    }
}

# Static files
STATIC_ROOT = os.path.join(BASE_DIR, 'staticfiles')
```

### Frontend (`frontend/.env.local` or `.env.production`):

```
NEXT_PUBLIC_API_URL=https://yourdomain.com/api
```

---

## 🔄 Maintenance & Updates

### Update Application:

```bash
# Backend
cd backend
source venv/bin/activate
git pull
pip install -r requirements.txt
python manage.py migrate
python manage.py collectstatic --noinput
sudo systemctl restart gunicorn

# Frontend
cd frontend
git pull
npm install
npm run build
pm2 restart travel-frontend
```

### Backup Database:

```bash
# PostgreSQL
pg_dump -U username dbname > backup.sql

# Restore
psql -U username dbname < backup.sql
```

---

## 💰 Estimated Costs

| Option | Monthly Cost | Difficulty | Best For |
|--------|-------------|------------|----------|
| Railway + Vercel | $5-10 (or free tier) | ⭐ Easy | Beginners |
| Heroku | $16+ | ⭐⭐ Medium | Quick setup |
| DigitalOcean VPS | $6-12 | ⭐⭐⭐ Advanced | Full control |
| AWS | $10-20+ | ⭐⭐⭐⭐ Expert | Enterprise |

---

## 🆘 Troubleshooting

### Backend not starting:
```bash
# Check logs
railway logs  # Railway
heroku logs --tail  # Heroku
sudo journalctl -u gunicorn  # VPS
```

### Database connection errors:
- Check DATABASE_URL environment variable
- Ensure PostgreSQL is running
- Verify credentials

### CORS errors:
```python
# backend/travel_platform/settings.py
CORS_ALLOWED_ORIGINS = [
    "https://yourdomain.com",
    "https://www.yourdomain.com",
]
```

### Static files not loading:
```bash
python manage.py collectstatic --noinput
```

---

## 📞 Need Help?

- **Railway Docs**: https://docs.railway.app/
- **Vercel Docs**: https://vercel.com/docs
- **Django Deployment**: https://docs.djangoproject.com/en/5.0/howto/deployment/
- **Next.js Deployment**: https://nextjs.org/docs/deployment

---

**Your platform is now ready for production! 🎉**
