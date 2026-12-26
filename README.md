# FreshMart — Online Vegetable Shopping Marketplace

FreshMart is a full-stack, responsive online vegetable marketplace built with **Python Django**, **MySQL**, **Bootstrap 5**, **HTML5/CSS3**, and **JavaScript**. Customers can browse fresh produce across 6 categories, purchase by `kg`, `grams`, or `pieces`, apply promo coupons, pay via **Cash on Delivery**, **UPI**, or **Online Payment Gateway** (backend HMAC-SHA256 signature verification), track live order statuses, and download **PDF invoices**. Administrators have a dedicated analytics dashboard with **Chart.js** charts, inventory alerts, order/payment management, and **PDF & Excel** sales report exports.

---

## Project Folder & Module Architecture

```
FreshMart/
├── freshmart/                  # Django project configuration & routing
│   ├── __init__.py             # PyMySQL MySQLdb compatibility initialization
│   ├── settings.py             # MySQL/SQLite config, security headers, auth, media
│   ├── urls.py                 # Root URL dispatcher
│   └── wsgi.py / asgi.py       # Production server entry points
├── accounts/                   # Users, CustomerProfiles, Addresses, RBAC
│   ├── models.py               # Custom User (role), CustomerProfile, Address
│   ├── forms.py                # Registration, Email/Username Login, Profile, Address
│   ├── decorators.py           # @admin_required permission guard
│   └── views.py / urls.py      # Auth, profile, address book, password management
├── store/                      # Catalog, Categories, Reviews, Coupons, Delivery Config
│   ├── models.py               # Category, Product, ProductImage, Review, Coupon, DeliverySetting
│   ├── validators.py           # Secure image upload validation (ext, size, Pillow verify)
│   ├── context_processors.py   # Global navbar categories, cart badge, delivery note
│   ├── views.py / urls.py      # Home, catalog search/filter/sort, product detail, offers
│   └── management/commands/seed_freshmart.py  # Seeds DB & generates Pillow produce PNGs
├── cart/                       # Persistent Shopping Cart
│   ├── models.py               # Cart, CartItem (kg, gram, piece support)
│   ├── utils.py                # Session-to-user cart merge & automatic totals calculator
│   └── views.py / urls.py      # AJAX/POST add, inc/dec qty, remove, coupon apply
├── orders/                     # Checkout, Orders, Payment Verification, PDF Invoices
│   ├── models.py               # Order, OrderItem, Payment (14 total project tables)
│   ├── forms.py                # CheckoutForm with delivery date & slot validation
│   ├── services.py             # Atomic stock locking, HMAC signature verification, ReportLab PDF
│   └── views.py / urls.py      # Checkout, payment gateway, verification, tracking, cancel
├── admin_panel/                # Custom FreshMart Admin Dashboard
│   ├── forms.py                # Product, Category, Coupon, DeliverySetting, Order forms
│   ├── reports.py              # ReportLab PDF & OpenPyXL Excel sales exporters
│   └── views.py / urls.py      # KPIs, Chart.js analytics, CRUD, order/payment/customer mgmt
├── templates/                  # Responsive Bootstrap 5 HTML5 templates
├── static/                     # Custom CSS3 (freshmart.css) & JS (freshmart.js)
├── schema.sql                  # MySQL 8.0 database & user initialization SQL
├── requirements.txt            # Python package dependencies
└── docs/                       # Installation, Testing, and Deployment Guides
```

---

## Quick Start (Local Development)

1. Activate virtual environment:
   ```powershell
   .\.venv\Scripts\Activate.ps1
   ```
2. Ensure migrations & seed data are applied:
   ```powershell
   python manage.py migrate
   python manage.py seed_freshmart
   ```
3. Run the development server:
   ```powershell
   python manage.py runserver
   ```
4. Open in browser:
   - Storefront: `http://127.0.0.1:8000/`
   - Admin Panel: `http://127.0.0.1:8000/admin-panel/`
   - Demo Admin: `admin` / `Admin@12345`
   - Demo Customer: `aarav` / `Fresh@12345`

---

## Guides
- [Installation Guide](docs/INSTALLATION_GUIDE.md)
- [Testing Guide](docs/TESTING_GUIDE.md)
- [Deployment Guide](docs/DEPLOYMENT_GUIDE.md)
