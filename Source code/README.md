# 🌱 Green Groves - Green Agriculture Content Management System

## 📋 Overview

Green Groves is a Content Management System (CMS) and website for green agriculture.

### Tech Stack:
- **Frontend**: React + TypeScript + Vite + Material-UI + Tailwind CSS
- **Backend**: Laravel 11 + PHP 8.2
- **Database**: MySQL 8.0
- **Deployment**: Docker + Docker Compose
- **Production**: [https://greengroves.blog](https://greengroves.blog)

---

## ⚡ QUICKEST WAY TO RUN (Recommended)

### System Requirements:
- ✅ Docker Desktop installed and running
- ✅ Ports: 3000, 8000, 8084, 3306 available

### Run Project:

#### **🪟 For Windows Users:**

##### **STEP 1: Open folder `Auto Run Windows`**

##### **STEP 2: Double-click file `start.bat`**

**That's it!** First run will automatically build images (2-3 minutes).

This will automatically:
- ✅ Start MySQL database
- ✅ Import `green_groves.sql` file (includes data + admin account)
- ✅ Build and run Laravel Backend
- ✅ Build and run React Frontend
- ✅ Start phpMyAdmin
- ✅ Open browser automatically

##### **STEP 3: Wait 30 seconds - 1 minute**

First run will take 2-3 minutes to download and build.

##### **To Stop: Double-click file `stop.bat` in the same folder**

---

#### **🍎 For macOS/Linux Users:**

##### **STEP 1: Open folder `Auto Run MacOS-Linux`**

##### **STEP 2 (One-time setup): Grant execute permission**

Open Terminal and run:
```bash
cd "Auto Run MacOS-Linux"
chmod +x start.command stop.command start.sh stop.sh
```

##### **STEP 3: Double-click file `start.command`**

**That's it!** Terminal will open and automatically:
- ✅ Start MySQL database
- ✅ Import `green_groves.sql` file (includes data + admin account)
- ✅ Build and run Laravel Backend
- ✅ Build and run React Frontend
- ✅ Start phpMyAdmin
- ✅ Open browser automatically

> **⚠️ First time:** If macOS shows security warning, right-click → Open → Open (confirm)

##### **STEP 4: Wait 30 seconds - 1 minute**

First run will take 2-3 minutes to download and build.

##### **To Stop: Double-click file `stop.command` in the same folder**

##### **Alternative: Run via Terminal**
```bash
cd "Auto Run MacOS-Linux"
./start.sh    # Start
./stop.sh     # Stop
```

---

### Access Application:

| Service | URL |
|---------|-----|
| 🌐 **Website (Local)** | http://localhost:3000 |
| 🌐 **Website (Production)** | [https://greengroves.blog](https://greengroves.blog) |
| 🔧 **Backend API (Local)** | http://localhost:8000/api |
| 💾 **phpMyAdmin (Local)** | http://localhost:8084 |

### Login as Admin (/login):

```
Email:    admin@greengroves.com
Password: admin123456
```

> **⏱️ Performance Note:** Initial page load may take 3-5 seconds with Docker (volume mounting overhead). This is normal for local development. Production deployment at [https://greengroves.blog](https://greengroves.blog) will be 2-3x faster as files are directly in containers.

---

## 📂 Detailed Project Structure

```
C2410L-GROUP2-GREENGROVES/
│
├── 📁 Database/
│   └── 📄 green_groves.sql         ← Database dump (auto import)
│
└── 📁 Source code/
   │
   ├── 📁 Auto Run Windows/        ← 🪟 Scripts for Windows
   │   ├── 📄 start.bat            ← Double-click to start
   │   └── 📄 stop.bat             ← Double-click to stop
   │
   ├── 📁 Auto Run MacOS-Linux/    ← 🍎 Scripts for macOS/Linux
   │   ├── 📄 check-requirements.bat
   │   ├── 📄 start.command        ← Double-click to start (macOS)
   │   ├── 📄 stop.command         ← Double-click to stop (macOS)
   │   ├── 📄 start.sh             ← Terminal: ./start.sh
   │   └── 📄 stop.sh              ← Terminal: ./stop.sh
   │
   ├── 📄 docker-compose.yml       ← Docker configuration (DB, Backend, Frontend)
   ├── 📄 README.md                ← This file
    │
    ├── 📁 backend/                 ← Laravel Backend API
    │   ├── 📁 app/
    │   │   ├── 📁 Http/
    │   │   │   ├── 📁 Controllers/     ← API Controllers
    │   │   │   │   ├── AuthController.php         ← Authentication
    │   │   │   │   ├── ArticleController.php      ← Manage articles
    │   │   │   │   ├── ProductController.php      ← Manage products
    │   │   │   │   ├── VideoController.php        ← Manage videos
    │   │   │   │   ├── CategoryController.php     ← Manage categories
    │   │   │   │   ├── TagController.php          ← Manage tags
    │   │   │   │   ├── UserController.php         ← Manage users
    │   │   │   │   ├── ContactController.php      ← Contact messages
    │   │   │   │   ├── ActivityLogController.php  ← Activity logs
    │   │   │   │   └── ...                        ← Other controllers
    │   │   │   ├── 📁 Resources/       ← API Resources (data transformation)
    │   │   │   │   ├── ArticleResource.php
    │   │   │   │   ├── ProductResource.php
    │   │   │   │   ├── VideoResource.php
    │   │   │   │   └── UserResource.php
    │   │   │   └── 📁 Middleware/      ← Custom middleware
    │   │   │       ├── AdminMiddleware.php        ← Check admin permission
    │   │   │       └── LogActivity.php            ← Log activities
    │   │   ├── 📁 Models/              ← Eloquent Models
    │   │   │   ├── User.php
    │   │   │   ├── Article.php
    │   │   │   ├── Product.php
    │   │   │   ├── Video.php
    │   │   │   ├── Category.php
    │   │   │   ├── Tag.php
    │   │   │   ├── ContactMessage.php
    │   │   │   ├── ActivityLog.php
    │   │   │   └── ...
    │   │   └── 📁 Services/            ← Business Logic
    │   │       └── CloudinaryService.php  ← Upload images/videos to Cloudinary
    │   ├── 📁 config/                  ← Config files
    │   │   ├── cors.php                ← CORS config (opened *)
    │   │   ├── database.php            ← Database config
    │   │   ├── cloudinary.php          ← Cloudinary config
    │   │   └── ...
    │   ├── 📁 database/
    │   │   ├── 📁 migrations/          ← Database migrations (43 files)
    │   │   └── 📁 seeders/             ← Database seeders (sample data)
    │   ├── 📁 routes/
    │   │   └── api.php                 ← All API routes
    │   ├── 📁 docker/                  ← Docker configs
    │   │   ├── nginx.conf              ← Nginx config for container
    │   │   └── supervisord.conf        ← Supervisor config
    │   ├── 📄 Dockerfile               ← Backend Docker image
    │   ├── 📄 .env                     ← Backend environment (localhost)
    │   ├── 📄 composer.json            ← PHP dependencies
    │   └── 📄 artisan                  ← Laravel CLI
    │
    ├── 📁 frontend/                    ← React Frontend SPA
    │   ├── 📁 src/
    │   │   ├── 📁 components/          ← Reusable Components
    │   │   │   ├── 📁 admin/           ← Admin components
    │   │   │   │   ├── Sidebar.tsx                ← Admin sidebar
    │   │   │   │   ├── Navbar.tsx                 ← Admin navbar
    │   │   │   │   ├── ArticleForm.tsx            ← Article create/edit form
    │   │   │   │   ├── ProductForm.tsx            ← Product create/edit form
    │   │   │   │   ├── VideoForm.tsx              ← Video create/edit form
    │   │   │   │   ├── CategoryManager.tsx        ← Manage categories
    │   │   │   │   ├── TagManager.tsx             ← Manage tags
    │   │   │   │   ├── UserManager.tsx            ← Manage users
    │   │   │   │   └── ...
    │   │   │   ├── 📁 layout/          ← Layout components
    │   │   │   │   ├── Header.tsx                 ← Public header
    │   │   │   │   ├── Footer.tsx                 ← Public footer
    │   │   │   │   └── AdminLayout.tsx            ← Admin layout wrapper
    │   │   │   ├── 📁 common/          ← Common components
    │   │   │   │   ├── Toast.tsx                  ← Toast notifications
    │   │   │   │   ├── Loading.tsx                ← Loading spinner
    │   │   │   │   ├── Modal.tsx                  ← Modal dialog
    │   │   │   │   ├── StatusBadge.tsx            ← Status badge
    │   │   │   │   ├── RoleBadge.tsx              ← Role badge
    │   │   │   │   └── ConfirmDialog.tsx          ← Confirmation dialog
    │   │   │   └── ...
    │   │   ├── 📁 pages/               ← Page Components
    │   │   │   ├── 📁 admin/           ← Admin pages
    │   │   │   │   ├── Dashboard.tsx              ← Dashboard with statistics
    │   │   │   │   ├── ArticlesList.tsx           ← Articles list
    │   │   │   │   ├── ProductsList.tsx           ← Products list
    │   │   │   │   ├── VideosList.tsx             ← Videos list
    │   │   │   │   ├── CategoriesList.tsx         ← Categories list
    │   │   │   │   ├── TagsList.tsx               ← Tags list
    │   │   │   │   ├── UsersList.tsx              ← Users list
    │   │   │   │   ├── ContactMessages.tsx        ← Contact messages
    │   │   │   │   ├── ActivityLogs.tsx           ← Activity history
    │   │   │   │   ├── Settings.tsx               ← System settings
    │   │   │   │   └── Profile.tsx                ← User profile
    │   │   │   ├── 📁 public/          ← Public pages
    │   │   │   │   ├── Home.tsx                   ← Homepage
    │   │   │   │   ├── About.tsx                  ← About page
    │   │   │   │   ├── Articles.tsx               ← Articles list
    │   │   │   │   ├── ArticleDetail.tsx          ← Article detail
    │   │   │   │   ├── Products.tsx               ← Products list
    │   │   │   │   ├── ProductDetail.tsx          ← Product detail
    │   │   │   │   ├── Videos.tsx                 ← Videos list
    │   │   │   │   ├── VideoDetail.tsx            ← Video detail
    │   │   │   │   └── Contact.tsx                ← Contact page
    │   │   │   └── Login.tsx           ← Login page
    │   │   ├── 📁 services/            ← API Services
    │   │   │   ├── api.ts              ← Axios instance config
    │   │   │   ├── authService.ts      ← Authentication API calls
    │   │   │   ├── articleService.ts   ← Articles API calls
    │   │   │   └── ...                 ← Other services
    │   │   ├── 📁 contexts/            ← React Contexts
    │   │   │   ├── AuthContext.tsx     ← Auth state management
    │   │   │   ├── ThemeContext.tsx    ← Dark/Light mode
    │   │   │   └── ToastContext.tsx    ← Toast notifications
    │   │   ├── 📁 hooks/               ← Custom Hooks
    │   │   │   ├── useAuth.ts          ← Auth hook
    │   │   │   ├── useToast.ts         ← Toast hook
    │   │   │   ├── useDebounce.ts      ← Debounce hook
    │   │   │   └── ...
    │   │   ├── 📁 utils/               ← Utility Functions
    │   │   │   ├── validation.ts       ← Form validation helpers
    │   │   │   ├── formatters.ts       ← Date, currency formatters
    │   │   │   ├── constants.ts        ← App constants
    │   │   │   └── ...
    │   │   ├── 📁 types/               ← TypeScript Types
    │   │   │   ├── index.ts            ← Common types
    │   │   │   └── api.ts              ← API response types
    │   │   ├── 📁 styles/              ← Global Styles
    │   │   │   └── *.css               ← CSS files
    │   │   ├── 📁 theme/               ← MUI Theme
    │   │   │   └── index.ts            ← Theme config
    │   │   ├── 📄 App.tsx              ← Main App component
    │   │   ├── 📄 main.tsx             ← Entry point
    │   │   └── 📄 vite-env.d.ts        ← Vite types
    │   ├── 📁 public/                  ← Static files
    │   │   ├── favicon.ico
    │   │   ├── logo.svg
    │   │   └── ...
    │   ├── 📁 docker/                  ← Docker configs
    │   │   └── nginx.conf              ← Nginx config for SPA
    │   ├── 📄 Dockerfile               ← Frontend Docker image
    │   ├── 📄 .env                     ← Frontend environment (localhost)
    │   ├── 📄 package.json             ← NPM dependencies
    │   ├── 📄 vite.config.ts           ← Vite config
    │   ├── 📄 tsconfig.json            ← TypeScript config
    │   └── 📄 tailwind.config.js       ← Tailwind CSS config
    │
    └── 📁 .git/                        ← Git repository

```

---

## 🗄️ Database Structure

**Database:** `green_groves` (MySQL 8.0)

### Main Tables:

| Table | Description | Number of columns |
|-------|-------------|-------------------|
| `users` | Users (Admin/User) | 10 |
| `articles` | Agriculture articles | 15 |
| `products` | Agriculture products | 18 |
| `videos` | Tutorial videos | 12 |
| `categories` | Categories (for articles, products, videos) | 8 |
| `tags` | Tags/labels | 6 |
| `contact_messages` | Messages from contact form | 9 |
| `activity_logs` | Admin activity history | 10 |
| `hero_sections` | Homepage hero section content | 8 |
| `staff_members` | Team members | 10 |
| `essentials` | Essential section content | 8 |
| `visitor_stats` | Visit statistics | 7 |
| `user_interactions` | Views, likes on content | 8 |
| `campaign_settings` | Campaign settings | 6 |
| `contact_settings` | Contact information | 10 |
| `map_settings` | Google Maps settings | 6 |
| `security_settings` | Security settings | 5 |
| `maintenance_settings` | Maintenance mode | 4 |

---

## 🔧 Manual Setup (Without Docker)

<details>
<summary>👉 Click to view manual setup guide</summary>

### Requirements:
- PHP 8.2+
- Composer
- Node.js 18+
- MySQL 8.0+
- XAMPP/Laragon

### Backend:

```bash
# 1. Install dependencies
cd backend
composer install

# 2. Create database
mysql -u root -e "CREATE DATABASE green_groves"

# 3. Import SQL
mysql -u root green_groves < ../green_groves.sql

# 4. Generate key
php artisan key:generate

# 5. Run server
php artisan serve
# → http://localhost:8000
```

### Frontend:

```bash
# 1. Install dependencies
cd frontend
npm install

# 2. Run dev server
npm run dev
# → http://localhost:5173

# 3. Build production
npm run build
```

</details>

---

## 🎯 Features

### ✅ Admin Panel
- Dashboard with real-time statistics
- CRUD: Articles, Products, Videos
- Manage Categories & Tags
- Manage Users (Admin/User roles)
- View & respond to Contact Messages
- Activity Logs (track admin actions)
- Settings (Hero, Contact Info, Maps, Security, Maintenance)
- Profile management
- Dark/Light mode

### ✅ Public Website
- Dynamic homepage with Hero section
- Articles list with pagination & filter
- Products list with search & sort
- Videos list with categories
- Detailed content pages with related items
- Contact form with validation
- Responsive design (Mobile/Tablet/Desktop)
- SEO friendly

### ✅ Technical Features
- RESTful API with Laravel
- JWT Authentication
- **Image/Video upload to Cloudinary** (configured with account ddjyzgflp)
- CORS configuration (opened `*` for localhost)
- Input validation & sanitization
- Error handling & logging
- TypeScript for type safety
- Material-UI components
- Tailwind CSS utility classes
- React Router v6
- Axios interceptors
- Toast notifications

---

## 🔄 Useful Commands

### Docker Commands:

```bash
# View logs
docker-compose logs -f

# View logs per service
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f mysql

# Restart services
docker-compose restart

# Rebuild (when code changes)
docker-compose build --no-cache
docker-compose up -d

# Reset database (re-import SQL)
docker-compose down -v
docker-compose up -d
```

### Laravel Commands (Backend):

```bash
# Clear cache
php artisan cache:clear
php artisan config:clear
php artisan route:clear

# View routes
php artisan route:list

# Create new migration
php artisan make:migration create_something_table

# Run migrations
php artisan migrate
```

### React Commands (Frontend):

```bash
# Dev mode
npm run dev

# Build production
npm run build

# Preview production build
npm run preview

# Lint code
npm run lint
```

---

## 🐛 Troubleshooting

### Problem: Docker not running
**Solution:** Open Docker Desktop and wait until it starts (icon must be green)

### Problem: Port already in use
**Solution:** 

**Windows:**
```bash
# Check which port is in use
netstat -ano | findstr ":3000 :8000 :3306 :8084"
```

**macOS/Linux:**
```bash
# Check which port is in use
lsof -i :3000 -i :8000 -i :3306 -i :8084
```

**Fix:** Change port in `docker-compose.yml`
```yaml
# Example: "3000:80" → "3001:80"
```

### Problem: Permission denied on macOS
**Solution:** 
```bash
# Navigate to the folder first
cd "Auto Run MacOS-Linux"

# Grant execute permission
chmod +x start.command stop.command start.sh stop.sh
```

### Problem: macOS security warning
**Solution:** 
1. Right-click (or Ctrl + Click) on the file
2. Select "Open"
3. Click "Open" in the confirmation dialog
4. Future runs won't show this warning

### Problem: Container won't start
**Solution:**
```bash
# View logs to debug
docker-compose logs -f

# Rebuild if needed
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

### Problem: Database import failed
**Solution:**
```bash
# Reset and re-import
docker-compose down -v
docker-compose up -d
```

### Problem: Frontend can't connect to Backend
**Solution:**
- Check Backend is running: http://localhost:8000/api
- Check CORS config in `backend/config/cors.php`
- Check Frontend `.env` has correct `VITE_API_BASE_URL`

### Problem: Slow load time (3-5 seconds)
**Solution:** This is **NORMAL** with Docker volume mounting. Docker on Windows has filesystem overhead due to WSL2 layer. Production deployment at [https://greengroves.blog](https://greengroves.blog) will be 2-3x faster. For local development, 3-5s initial load is acceptable.

---

## 📝 Environment Variables

### Backend (.env):
```env
APP_URL=http://localhost:8000
DB_CONNECTION=mysql
DB_HOST=127.0.0.1  # or "mysql" in Docker
DB_PORT=3306
DB_DATABASE=green_groves
DB_USERNAME=root
DB_PASSWORD=

# Cloudinary (Image/Video upload)
CLOUDINARY_CLOUD_NAME=ddjyzgflp
CLOUDINARY_API_KEY=632544255248968
CLOUDINARY_API_SECRET=2y4xMzffC3geA3Tr6cgO6xhBeZw
```

### Frontend (.env):
```env
VITE_API_BASE_URL=http://localhost:8000/api
VITE_APP_NAME="Green Groves"
VITE_APP_URL=http://localhost:3000
```

---

## 👨‍💻 Authors

**Group 2 - C2410L**

---

## 📝 License

This project is for educational purposes only.

---

## 🆘 Support

If you encounter any issues, please create an issue or contact the team.

---

**🎉 Just open the appropriate folder for your OS and double-click the start file!**

- 🪟 **Windows:** `Auto Run Windows` → `start.bat`
- 🍎 **macOS/Linux:** `Auto Run MacOS-Linux` → `start.command` (or `start.sh`)
