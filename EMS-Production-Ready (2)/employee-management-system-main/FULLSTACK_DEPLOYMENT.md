# Full-Stack Single-Platform Deployment Guide
## Deploy Backend + Frontend + Database Together

This guide covers platforms where you can deploy **everything** (Spring Boot API + HTML/JS frontend + MySQL database) from a single GitHub repository with one click.

---

## Platform Comparison (Single-Click Full Stack)

| Platform | Free Tier | Database Included | Java Support | Best For | Difficulty |
|----------|-----------|-------------------|--------------|----------|------------|
| **Railway** ⭐ | ✅ Yes | ✅ MySQL/PostgreSQL | ✅ Yes | Beginners, fast setup | ⭐ Easy |
| **Render** ⭐ | ✅ Yes | ✅ PostgreSQL (MySQL via Blueprint) | ✅ Yes | Production apps, Blueprints | ⭐ Easy |
| **Koyeb** | ✅ Yes | ✅ PostgreSQL | ✅ Yes | Docker-based apps | ⭐⭐ Medium |
| **DigitalOcean App Platform** | ✅ Yes (starter) | ✅ Managed MySQL | ✅ Yes | Scalable apps | ⭐⭐ Medium |
| **Fly.io** | ✅ Yes (credit) | ✅ Via Supabase/Neon | ✅ Yes | Global edge deployment | ⭐⭐⭐ Harder |
| **Heroku** | ❌ No | ✅ Add-on (paid) | ✅ Yes | Enterprise (paid only) | ⭐⭐ Medium |

---

## 🏆 TOP RECOMMENDATION: RAILWAY

**Why Railway?**
- ✅ Everything in one project (backend + frontend + database)
- ✅ Native Java runtime support
- ✅ Managed MySQL database (free tier)
- ✅ Automatic builds from GitHub pushes
- ✅ No complex Dockerfiles needed
- ✅ Easy environment variable management
- ✅ Great for beginners

### Step 1: Push to GitHub (if not done already)

```bash
cd employee-management-system-main
git init
git add .
git commit -m "EMS fullstack deployment"
git branch -M main
git remote add origin https://github.com/aniopyadav7379-cloud/employee-management-system.git
git push -u origin main
```

### Step 2: Deploy on Railway (One-Click)

| Step | Action | Details |
|------|--------|---------|
| 1 | Go to [railway.app](https://railway.app) | Sign up with GitHub |
| 2 | Click **New Project** | Start fresh |
| 3 | Click **Deploy from GitHub repo** | Select `aniopyadav7379-cloud/employee-management-system` |
| 4 | Railway detects `railway.yml` | Auto-configures services |
| 5 | Add **MySQL database** | Click **New** → **Database** → **MySQL** |
| 6 | Set environment variables | See table below |
| 7 | Deploy | Click **Deploy** — everything starts together |

### Environment Variables for Railway

Click on your **ems-backend** service → **Variables** → Add:

| Variable | Value | How to Get |
|----------|-------|------------|
| `DB_URL` | `jdbc:mysql://${MYSQLHOST}:${MYSQLPORT}/${MYSQLDATABASE}` | Railway auto-generates |
| `DB_USERNAME` | `${MYSQLUSER}` | Railway auto-generates |
| `DB_PASSWORD` | `${MYSQLPASSWORD}` | Railway auto-generates |
| `JWT_SECRET` | `your-base64-secret` | Run `openssl rand -base64 32` locally |
| `PORT` | `8080` | Fixed |

### Railway Auto-Generated Variables

Railway automatically creates these when you add a MySQL database:
- `MYSQLHOST` — database hostname
- `MYSQLPORT` — database port (usually 3306)
- `MYSQLDATABASE` — database name
- `MYSQLUSER` — database username
- `MYSQLPASSWORD` — database password

### Step 3: Access Your App

After deployment, Railway gives you:
- **Backend API:** `https://ems-backend.railway.app`
- **Frontend:** `https://ems-frontend.railway.app`

Both deployed from the same repository!

---

## 🥈 OPTION 2: RENDER (Blueprint Deploy)

**Why Render?**
- ✅ Everything in one Blueprint file (`render.yaml`)
- ✅ Free tier for web services + PostgreSQL
- ✅ Automatic deployment from GitHub
- ✅ Blueprint already included in this repo

### Step 1: Deploy via Blueprint

| Step | Action |
|------|--------|
| 1 | Go to [render.com](https://render.com) → Sign up with GitHub |
| 2 | Click **New +** → **Blueprint** |
| 3 | Connect your GitHub repo |
| 4 | Render reads `render.yaml` → shows 3 services: backend, frontend, database |
| 5 | Click **Apply** |

### Render Environment Variables

Render auto-generates database variables. You only need to add:

| Variable | Value |
|----------|-------|
| `JWT_SECRET` | Run `openssl rand -base64 32` |

### ⚠️ Render Notes
- Render's free PostgreSQL may need schema adaptation (MySQL → PostgreSQL)
- For MySQL, you may need external database (PlanetScale, Railway, etc.)
- Consider using **Railway** for database + Render for frontend/backend

---

## 🥉 OPTION 3: KOYEB

**Why Koyeb?**
- ✅ Free tier (no credit card)
- ✅ Docker-based deployment
- ✅ Automatic scaling
- ✅ Global edge network

### Step 1: Deploy on Koyeb

| Step | Action |
|------|--------|
| 1 | Go to [koyeb.com](https://koyeb.com) → Sign up with GitHub |
| 2 | Click **Create App** → **GitHub** |
| 3 | Select `aniopyadav7379-cloud/employee-management-system` |
| 4 | Koyeb reads `koyeb.yaml` → auto-configures |
| 5 | Add MySQL database from Koyeb dashboard |
| 6 | Set environment variables |
| 7 | Deploy |

---

## OPTION 4: DIGITALOCEAN APP PLATFORM

**Why DigitalOcean?**
- ✅ $200 free credit for 60 days
- ✅ Managed MySQL database
- ✅ App Platform spec file included
- ✅ Good for production scaling

### Step 1: Deploy via App Spec

| Step | Action |
|------|--------|
| 1 | Go to [cloud.digitalocean.com](https://cloud.digitalocean.com) → Sign up |
| 2 | Click **Create** → **Apps** → **GitHub** |
| 3 | Select your repo |
| 4 | DigitalOcean reads `do-app-spec.yaml` |
| 5 | Add managed MySQL database |
| 6 | Deploy |

---

## 🔐 Environment Variables (All Platforms)

You need to set these variables in your platform's dashboard:

```env
# Database (auto-generated by platform)
DB_URL=jdbc:mysql://host:port/database
DB_USERNAME=user
DB_PASSWORD=password

# JWT (YOU must generate this)
JWT_SECRET=your-base64-encoded-256-bit-secret

# Server port (platform-specific)
PORT=8080  # or 10000 for Render
```

**Generate JWT Secret:**
```bash
openssl rand -base64 32
```

---

## 🚀 Quick Start: Railway (Recommended)

This is the fastest path to a live full-stack app:

### 1. GitHub (5 minutes)
```bash
cd employee-management-system-main
git init && git add . && git commit -m "EMS deployment"
git branch -M main
git remote add origin https://github.com/aniopyadav7379-cloud/employee-management-system.git
git push -u origin main
```

### 2. Railway (5 minutes)
1. Go to [railway.app](https://railway.app)
2. **New Project** → **Deploy from GitHub**
3. Select your repo
4. Add **MySQL Database** (New → Database → MySQL)
5. Set `JWT_SECRET` variable (generate with `openssl rand -base64 32`)
6. Click **Deploy**

### 3. Done! 🎉

Your app is live at:
- Frontend: `https://ems-frontend.railway.app`
- Backend API: `https://ems-backend.railway.app`

---

## 📊 Database Setup Notes

### MySQL Schema

Railway/Render create the database but NOT the tables. You need to run the schema once.

**Option A: Railway CLI (recommended)**
```bash
# Install Railway CLI: npm install -g @railway/cli
# Login: railway login
# Connect to database: railway connect mysql
# Then run:
source schema.sql
source employee_data.sql
source department_data.sql
source leave_data.sql
```

**Option B: MySQL Workbench / DBeaver**
1. Get connection details from Railway dashboard
2. Connect with your MySQL client
3. Run `database/schema.sql` and `database/*_data.sql`

**Option C: Adminer (web-based DB tool)**
Railway provides a web console to run SQL directly.

---

## 🔄 Auto-Deploy on Git Push

All platforms auto-deploy when you push to GitHub:

```bash
# Make any change
git add .
git commit -m "Update frontend"
git push origin main
# Platform automatically rebuilds and deploys!
```

---

## 🛠️ Troubleshooting

### "Cannot connect to database"
- Check DB_URL format: `jdbc:mysql://host:port/database` (must include `jdbc:`)
- Verify database service is running (green status in Railway/Render dashboard)
- Check if schema has been run (tables exist)

### "JWT token invalid"
- JWT_SECRET must be a valid base64 string
- Generate: `openssl rand -base64 32`
- Must be at least 32 characters

### "CORS errors"
- Update `CorsConfig.java` with your Railway URL
- Add `https://your-app.railway.app` to allowed origins

### "Frontend shows 401"
- Check `BASE_URL` in `frontend/js/api.js` matches your backend URL
- Must be exact (no trailing slash)

---

## 💰 Free Tier Limits

| Platform | Backend | Database | Frontend | Monthly Limits |
|----------|---------|----------|----------|----------------|
| **Railway** | $5 free credit | 1GB MySQL | Included | 500 hours |
| **Render** | Free tier | 1GB PostgreSQL | Free tier | Never sleeps |
| **Koyeb** | $5 free credit | Neon PostgreSQL | Included | 100GB egress |
| **DigitalOcean** | $200 credit | Included | Included | 60 days |

**Note:** Railway's free tier may sleep inactive apps. Upgrade to Starter ($5/month) for always-on.

---

## 📁 Deployment Configs Included

This repo includes pre-configured files for each platform:

| File | Platform | Type |
|------|----------|------|
| `railway.yml` | Railway | Full-stack spec |
| `railway.toml` | Railway | Alternative config |
| `render.yaml` | Render | Blueprint |
| `do-app-spec.yaml` | DigitalOcean | App Platform spec |
| `koyeb.yaml` | Koyeb | Service config |
| `fly.toml` | Fly.io | App config |
| `vercel.json` | Vercel | Static site config |
| `Dockerfile` | Any Docker | Java build |
| `.env.example` | All | Environment template |

---

## ✅ My Recommendation

### For Fastest Deployment (5 minutes): **Railway**
- One project, everything together
- MySQL included
- Java runtime detected automatically
- No Docker needed

### For Always-Free (no sleep): **Render**
- Web services never sleep
- Blueprint deploys everything
- Good for production demos

### For Learning/Experimenting: **Koyeb**
- Docker-based
- Good learning experience
- Global edge network

**Start with Railway → if you need always-on, upgrade to Render or paid Railway.**

---

## 🔗 Useful Links

- Railway: [railway.app](https://railway.app)
- Render: [render.com](https://render.com)
- Koyeb: [koyeb.com](https://koyeb.com)
- DigitalOcean: [cloud.digitalocean.com](https://cloud.digitalocean.com)
- Fly.io: [fly.io](https://fly.io)

---

**Ready to deploy?** Go to [railway.app](https://railway.app) now and deploy your full-stack app in 5 minutes!
