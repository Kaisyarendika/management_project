# Sistem Role dan Permission - NexaPro

## Overview
Sistem role dan permission telah diperbaiki untuk memastikan keamanan dan kontrol akses yang tepat. Sekarang member tidak bisa mengakses fitur yang seharusnya hanya untuk admin.

## Struktur Role

### 1. Admin
- **Role**: `admin`
- **Permissions**: Semua permission
- **Akses**: Full system access
- **Fitur Khusus**: Role and Permission Management

### 2. Project Manager
- **Role**: `project_manager`
- **Permissions**:
  - `manage_projects` - Mengelola proyek
  - `manage_tasks` - Mengelola tugas
  - `view_projects` - Melihat proyek
  - `view_reports` - Melihat laporan
  - `export_data` - Export data
  - `manage_team` - Mengelola tim
  - `track_time` - Tracking waktu
  - `assign_tasks` - Menugaskan tugas
  - `comment_tasks` - Komentar tugas
  - `upload_files` - Upload file
  - `view_own_reports` - Melihat laporan sendiri
  - `view_time_tracking` - Melihat tracking waktu

### 3. Member
- **Role**: `member`
- **Permissions**:
  - `view_projects` - Melihat proyek
  - `manage_own_tasks` - Mengelola tugas sendiri
  - `comment_tasks` - Komentar tugas
  - `upload_files` - Upload file
  - `track_time` - Tracking waktu
  - `view_own_reports` - Melihat laporan sendiri

## Menu Access Control

### Menu yang Tersedia untuk Member:
- ✅ Dashboard
- ✅ Projects (view only)
- ✅ Tasks (own tasks only)
- ✅ Calendar
- ✅ Documents
- ✅ Time Tracker
- ✅ Notification

### Menu yang TIDAK Tersedia untuk Member:
- ❌ Team
- ❌ Reports
- ❌ KPI & OKR
- ❌ Integrations
- ❌ Activity Log
- ❌ Settings
- ❌ Role and Permission

### Menu yang Tersedia untuk Project Manager:
- ✅ Dashboard
- ✅ Projects
- ✅ Tasks
- ✅ Team
- ✅ Calendar
- ✅ Reports
- ✅ Documents
- ✅ Time Tracker
- ✅ KPI & OKR
- ✅ Activity Log
- ✅ Notification

### Menu yang Tersedia untuk Admin:
- ✅ Semua menu
- ✅ Role and Permission (khusus admin)

## Implementasi Teknis

### 1. Backend (Laravel)
- **Model**: `Permission`, `RolePermission`
- **Controller**: `UserController` dengan method `getUserPermissions()`
- **API Endpoint**: `GET /api/admin/user-permissions/{userId}`
- **Seeder**: `PermissionSeeder`, `RolePermissionSeeder`

### 2. Frontend (Next.js)
- **Component**: `ProtectedRoute` untuk melindungi halaman
- **Hook**: `useRoleAccess` untuk cek permission
- **Layout**: `DashboardLayout` dengan filtering menu berdasarkan permission

### 3. Database
- **Table**: `permissions` - menyimpan daftar permission
- **Table**: `role_permissions` - mapping role dengan permission
- **Table**: `users` - menyimpan role user

## Cara Kerja

### 1. Login
1. User login dengan email/password
2. Backend mengembalikan user data termasuk role
3. Frontend menyimpan user data di localStorage

### 2. Permission Check
1. Frontend fetch user permissions dari API
2. Permission disimpan di state component
3. Menu dan halaman difilter berdasarkan permission

### 3. Route Protection
1. `ProtectedRoute` component mengecek role dan permission
2. Jika tidak memenuhi syarat, tampilkan "Access Denied"
3. Jika memenuhi syarat, render halaman yang diminta

## Testing

### Test Case 1: Member Access
1. Login dengan akun member (jamal)
2. Pastikan menu berikut TIDAK muncul:
   - Team
   - Reports
   - KPI & OKR
   - Integrations
   - Activity Log
   - Settings
   - Role and Permission

### Test Case 2: Admin Access
1. Login dengan akun admin
2. Pastikan semua menu tersedia
3. Akses halaman Role and Permission
4. Pastikan bisa mengubah permission role

### Test Case 3: Direct URL Access
1. Login sebagai member
2. Coba akses langsung: `/dashboard/role-and-permission`
3. Pastikan muncul "Access Denied"

## API Endpoints

### Get User Permissions
```
GET /api/admin/user-permissions/{userId}
Response: {
  "success": true,
  "data": [
    {
      "id": 1,
      "name": "view_projects",
      "description": "View project details"
    }
  ]
}
```

### Get Role Permissions
```
GET /api/admin/role-permissions/{role}
Response: {
  "success": true,
  "data": [
    {
      "id": 1,
      "role": "member",
      "permission_id": 1,
      "allowed": true,
      "permission": {
        "id": 1,
        "name": "view_projects",
        "description": "View project details"
      }
    }
  ]
}
```

### Update Role Permissions
```
POST /api/admin/role-permissions/{role}
Body: {
  "permissions": [
    {
      "permission_id": 1,
      "allowed": true
    }
  ]
}
```

## Troubleshooting

### Masalah: Member masih bisa akses fitur admin
**Solusi**:
1. Clear browser cache
2. Restart development server
3. Pastikan seeder sudah dijalankan
4. Cek localStorage user data

### Masalah: Permission tidak ter-update
**Solusi**:
1. Refresh halaman
2. Logout dan login ulang
3. Cek API response di browser dev tools

### Masalah: Menu tidak muncul/hilang
**Solusi**:
1. Cek console error
2. Pastikan API endpoint berjalan
3. Cek network tab di browser dev tools

## Keamanan

### Frontend Security
- Permission check di client-side
- ProtectedRoute component
- Menu filtering berdasarkan permission

### Backend Security
- API endpoint protection
- Role-based access control
- Database-level permission storage

### Best Practices
- Always check permission di backend
- Frontend permission hanya untuk UX
- Regular security audit
- Log access attempts 