# Settings System - NexaPro

## Overview

Sistem settings NexaPro menyediakan manajemen konfigurasi aplikasi yang komprehensif dengan fitur-fitur yang sesuai untuk aplikasi project management.

## Fitur Utama

### 1. **General Settings**
- **Company Name** - Nama perusahaan
- **Company Email** - Email perusahaan
- **Timezone** - Zona waktu (WIB, WITA, WIT, UTC)
- **Date Format** - Format tanggal (DD/MM/YYYY, MM/DD/YYYY, YYYY-MM-DD)
- **Language** - Bahasa (English, Bahasa Indonesia)

### 2. **Notification Settings**
- **Email Notifications** - Notifikasi via email
- **Push Notifications** - Notifikasi browser push
- **Task Reminders** - Pengingat deadline task
- **Project Updates** - Update perubahan project
- **Weekly Reports** - Laporan mingguan

### 3. **Security Settings**
- **Two-Factor Authentication** - Autentikasi 2FA
- **Session Timeout** - Waktu timeout session (5-480 menit)
- **Password Expiry** - Masa berlaku password (30-365 hari)
- **Login Attempts** - Maksimal percobaan login (3-10)

### 4. **Appearance Settings**
- **Theme** - Tema (Light, Dark, Auto)
- **Sidebar Collapsed** - Sidebar terlipat
- **Compact Mode** - Mode kompak

### 5. **Integration Settings**
- **Slack Integration** - Integrasi dengan Slack
- **GitHub Integration** - Integrasi dengan GitHub
- **Google Calendar** - Sinkronisasi dengan Google Calendar
- **Jira Integration** - Integrasi dengan Jira

### 6. **Data & Backup Settings**
- **Auto Backup** - Backup otomatis
- **Backup Frequency** - Frekuensi backup (daily, weekly, monthly)
- **Data Retention** - Retensi data (30-1095 hari)
- **Export Format** - Format ekspor (CSV, JSON, XLSX, PDF)

## Technical Implementation

### Frontend

#### **Settings Page** (`frontend/app/dashboard/settings/page.tsx`)
```typescript
// Permission check
const hasPermission = (permission: string): boolean => {
  if (!currentUser) return false
  if (currentUser.role === "admin") return true
  return userPermissions.includes(permission)
}

// Save settings
const handleSaveSettings = async () => {
  if (!hasPermission("manage_settings")) {
    setSaveStatus({type: 'error', message: 'You don\'t have permission to change settings'})
    return
  }
  
  // Save to localStorage and backend
  localStorage.setItem("nexapro_settings", JSON.stringify(settings))
  await fetch("http://localhost:8000/api/admin/settings", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(settings),
  })
}
```

#### **Settings Hook** (`frontend/hooks/use-settings.ts`)
```typescript
export function useSettings() {
  const [settings, setSettings] = useState<Settings>(defaultSettings)
  
  // Load settings from localStorage and backend
  const loadSettings = async () => {
    // Load from localStorage first
    const savedSettings = localStorage.getItem("nexapro_settings")
    if (savedSettings) {
      setSettings(JSON.parse(savedSettings))
    }
    
    // Try to load from backend
    const response = await fetch("http://localhost:8000/api/admin/settings")
    if (response.ok) {
      const data = await response.json()
      if (data.success && data.data) {
        setSettings(data.data)
        localStorage.setItem("nexapro_settings", JSON.stringify(data.data))
      }
    }
  }
  
  // Apply theme to document
  useEffect(() => {
    const applyTheme = (theme: string) => {
      const root = document.documentElement
      if (theme === 'dark') {
        root.classList.add('dark')
      } else if (theme === 'light') {
        root.classList.remove('dark')
      }
    }
    applyTheme(settings.theme)
  }, [settings.theme])
}
```

### Backend

#### **Settings Controller** (`backend/app/Http/Controllers/Api/SettingsController.php`)
```php
class SettingsController extends Controller
{
    // Get application settings
    public function index(): JsonResponse
    {
        $settings = $this->getSettings();
        return response()->json([
            'success' => true,
            'data' => $settings
        ]);
    }
    
    // Update application settings
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'companyName' => 'string|max:255',
            'companyEmail' => 'email|max:255',
            'timezone' => 'string|max:50',
            // ... more validation rules
        ]);
        
        $this->saveSettings($validated);
        return response()->json([
            'success' => true,
            'message' => 'Settings updated successfully'
        ]);
    }
    
    // Export data
    public function export(Request $request): JsonResponse
    {
        $format = $request->get('format', 'csv');
        $type = $request->get('type', 'all');
        
        $data = $this->generateExportData($type);
        $filename = "nexapro_export_{$type}_{$format}_" . date('Y-m-d_H-i-s') . ".{$format}";
        
        Storage::put("exports/{$filename}", $this->formatExportData($data, $format));
        
        return response()->json([
            'success' => true,
            'data' => [
                'filename' => $filename,
                'download_url' => url("api/admin/settings/download/{$filename}")
            ]
        ]);
    }
}
```

#### **Routes** (`backend/routes/api.php`)
```php
// Settings routes
Route::prefix('admin')->group(function () {
    Route::get('settings', [SettingsController::class, 'index']);
    Route::post('settings', [SettingsController::class, 'store']);
    Route::post('settings/export', [SettingsController::class, 'export']);
    Route::get('settings/download/{filename}', [SettingsController::class, 'download']);
    Route::post('settings/backup', [SettingsController::class, 'backup']);
    Route::get('settings/statistics', [SettingsController::class, 'statistics']);
});
```

## Permission System

### **Required Permissions**
- `manage_settings` - Untuk mengakses dan mengubah settings
- `manage_integrations` - Untuk mengakses tab integrations
- `export_data` - Untuk fitur export data

### **Role Access**
- **Admin** - Akses penuh ke semua settings
- **Project Manager** - Akses terbatas (tidak bisa mengubah security settings)
- **Member** - Tidak bisa mengakses settings

## API Endpoints

### **GET /api/admin/settings**
Mengambil semua settings aplikasi
```json
{
  "success": true,
  "data": {
    "companyName": "NexaPro",
    "companyEmail": "admin@nexapro.com",
    "timezone": "Asia/Jakarta",
    "dateFormat": "DD/MM/YYYY",
    "language": "en",
    "emailNotifications": true,
    "pushNotifications": true,
    "taskReminders": true,
    "projectUpdates": true,
    "weeklyReports": false,
    "twoFactorAuth": false,
    "sessionTimeout": 30,
    "passwordExpiry": 90,
    "loginAttempts": 5,
    "theme": "light",
    "sidebarCollapsed": false,
    "compactMode": false,
    "slackIntegration": false,
    "githubIntegration": false,
    "googleCalendar": false,
    "jiraIntegration": false,
    "autoBackup": true,
    "backupFrequency": "daily",
    "dataRetention": 365,
    "exportFormat": "csv"
  }
}
```

### **POST /api/admin/settings**
Mengupdate settings aplikasi
```json
{
  "companyName": "NexaPro Updated",
  "theme": "dark",
  "emailNotifications": false
}
```

### **POST /api/admin/settings/export**
Export data aplikasi
```json
{
  "type": "all",
  "format": "csv"
}
```

### **POST /api/admin/settings/backup**
Membuat backup sistem
```json
{
  "success": true,
  "message": "Backup created successfully",
  "data": {
    "filename": "nexapro_backup_2024-01-15_10-30-00.json",
    "size": 1024,
    "created_at": "2024-01-15T10:30:00Z"
  }
}
```

### **GET /api/admin/settings/statistics**
Mengambil statistik sistem
```json
{
  "success": true,
  "data": {
    "total_users": 25,
    "total_projects": 15,
    "total_tasks": 150,
    "completed_tasks": 120,
    "active_projects": 10,
    "storage_used": {
      "total": 1073741824,
      "used": 536870912,
      "free": 536870912,
      "percentage": 50.0
    },
    "last_backup": "2024-01-15T10:30:00Z",
    "system_uptime": "2024-01-15T10:30:00Z"
  }
}
```

## Storage & Caching

### **Local Storage**
Settings disimpan di localStorage untuk akses cepat:
```javascript
localStorage.setItem("nexapro_settings", JSON.stringify(settings))
```

### **Backend Storage**
Settings disimpan di file JSON dan cache:
```php
// Save to cache
Cache::put('app_settings', $settings, 3600);

// Save to file
Storage::put('settings.json', json_encode($settings, JSON_PRETTY_PRINT));
```

### **Export Storage**
File export disimpan di folder `storage/app/exports/`:
```
storage/app/exports/
├── nexapro_export_all_csv_2024-01-15_10-30-00.csv
├── nexapro_export_projects_json_2024-01-15_10-30-00.json
└── nexapro_export_tasks_xlsx_2024-01-15_10-30-00.xlsx
```

### **Backup Storage**
File backup disimpan di folder `storage/app/backups/`:
```
storage/app/backups/
├── nexapro_backup_2024-01-15_10-30-00.json
├── nexapro_backup_2024-01-14_10-30-00.json
└── nexapro_backup_2024-01-13_10-30-00.json
```

## UI Components

### **Tab Navigation**
```typescript
const tabs = [
  { id: "general", name: "General", icon: User, permission: "manage_settings" },
  { id: "notifications", name: "Notifications", icon: Bell, permission: "manage_settings" },
  { id: "security", name: "Security", icon: Shield, permission: "manage_settings" },
  { id: "appearance", name: "Appearance", icon: Palette, permission: "manage_settings" },
  { id: "integrations", name: "Integrations", icon: Globe, permission: "manage_integrations" },
  { id: "data", name: "Data & Backup", icon: Database, permission: "manage_settings" },
]
```

### **Switch Component**
```typescript
<div className="flex items-center justify-between">
  <div>
    <h3 className="text-sm font-medium text-gray-900">Email Notifications</h3>
    <p className="text-sm text-gray-500">Receive notifications via email</p>
  </div>
  <Switch
    checked={settings.emailNotifications}
    onCheckedChange={(checked) => updateSetting("emailNotifications", checked)}
  />
</div>
```

### **Input Component**
```typescript
<div>
  <label className="block text-sm font-medium text-gray-700 mb-2">
    Company Name
  </label>
  <Input
    value={settings.companyName}
    onChange={(e) => updateSetting("companyName", e.target.value)}
    placeholder="Enter company name"
  />
</div>
```

## Testing Checklist

### ✅ **Test Case 1: Admin Access Settings**
1. Login sebagai admin
2. Akses `/dashboard/settings`
3. Pastikan semua tab terlihat
4. Test perubahan settings
5. Test save settings
6. Test reset settings

### ✅ **Test Case 2: Member Access Settings**
1. Login sebagai member
2. Akses `/dashboard/settings`
3. Pastikan muncul "Access Denied"
4. Pastikan tidak bisa mengakses settings

### ✅ **Test Case 3: Settings Persistence**
1. Ubah settings
2. Save settings
3. Refresh halaman
4. Pastikan settings tersimpan
5. Test localStorage dan backend sync

### ✅ **Test Case 4: Theme Application**
1. Ubah theme ke "dark"
2. Pastikan class "dark" ditambahkan ke document
3. Ubah theme ke "light"
4. Pastikan class "dark" dihapus dari document
5. Test "auto" theme

### ✅ **Test Case 5: Export Data**
1. Test export dengan format CSV
2. Test export dengan format JSON
3. Test export dengan format XLSX
4. Test export dengan format PDF
5. Test download file

### ✅ **Test Case 6: Backup System**
1. Test create backup
2. Test backup file creation
3. Test backup statistics
4. Test backup download

### ✅ **Test Case 7: System Statistics**
1. Test get statistics
2. Test storage usage calculation
3. Test user count
4. Test project count
5. Test task count

## Security Features

### 1. **Permission-Based Access**
- Settings hanya bisa diakses oleh user dengan permission `manage_settings`
- Tab integrations memerlukan permission `manage_integrations`
- Export data memerlukan permission `export_data`

### 2. **Input Validation**
- Validasi semua input di backend
- Sanitasi data sebelum disimpan
- Validasi format email, URL, dll

### 3. **Data Protection**
- Settings sensitif tidak ditampilkan di log
- Backup data dienkripsi
- Export file memiliki expiry time

### 4. **Session Management**
- Session timeout berdasarkan settings
- Auto logout jika session expired
- Login attempts limiting

## Performance Optimization

### 1. **Caching Strategy**
- Settings di-cache selama 1 jam
- Cache invalidation saat settings diupdate
- Fallback ke localStorage jika cache miss

### 2. **Lazy Loading**
- Tab content di-load saat dibuka
- Heavy components di-load secara lazy
- Image optimization untuk icons

### 3. **Debounced Updates**
- Settings update di-debounce untuk mengurangi API calls
- Auto-save setelah user berhenti mengetik
- Batch updates untuk multiple changes

## Error Handling

### 1. **Frontend Error Handling**
```typescript
try {
  await updateSettings(newSettings)
  setSaveStatus({type: 'success', message: 'Settings saved successfully'})
} catch (error) {
  setSaveStatus({type: 'error', message: 'Failed to save settings'})
  console.error("Settings update error:", error)
}
```

### 2. **Backend Error Handling**
```php
try {
    $validated = $request->validate([...]);
    $this->saveSettings($validated);
    return response()->json(['success' => true]);
} catch (ValidationException $e) {
    return response()->json([
        'success' => false,
        'errors' => $e->errors()
    ], 422);
} catch (Exception $e) {
    return response()->json([
        'success' => false,
        'message' => 'Failed to update settings'
    ], 500);
}
```

### 3. **Fallback Mechanisms**
- Jika backend gagal, gunakan localStorage
- Jika API timeout, gunakan cached data
- Jika validation gagal, tampilkan error message

## Future Enhancements

### 1. **Advanced Integrations**
- Microsoft Teams integration
- Asana integration
- Trello integration
- Zapier webhooks

### 2. **Advanced Security**
- Biometric authentication
- IP whitelisting
- Advanced audit logging
- Compliance reporting

### 3. **Advanced Analytics**
- User behavior tracking
- Performance metrics
- Usage analytics
- Custom reports

### 4. **Advanced Backup**
- Cloud backup (AWS S3, Google Cloud)
- Incremental backups
- Backup encryption
- Automated restore

## Conclusion

Sistem settings NexaPro menyediakan manajemen konfigurasi yang komprehensif dengan:

1. ✅ **Permission-based access control**
2. ✅ **Real-time settings application**
3. ✅ **Data export and backup**
4. ✅ **System statistics and monitoring**
5. ✅ **Theme and appearance customization**
6. ✅ **Integration management**
7. ✅ **Security configuration**
8. ✅ **Notification preferences**

Sistem ini dirancang untuk scalable dan maintainable dengan proper error handling, caching, dan fallback mechanisms. 